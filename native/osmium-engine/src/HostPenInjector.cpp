#include "HostPenInjector.h"
#include "HostSystemAgent.h"

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstring>
#include <utility>

namespace osmium
{
    namespace
    {
        // Windows drops a pen it has not heard about for a while.
        constexpr uint64_t kRefreshMs = 50;
        constexpr uint64_t kClientTimeoutMs = 1500;
        constexpr uint64_t kSeqResetMs = 1000;
        constexpr size_t kMaxQueuedSamples = 512;
        constexpr int kPointerFeedbackDefault = 1;
        constexpr int kPointerFeedbackNone = 3;

        constexpr POINTER_FLAGS kHover = POINTER_FLAG_UPDATE | POINTER_FLAG_INRANGE;
        constexpr POINTER_FLAGS kDown = POINTER_FLAG_DOWN | POINTER_FLAG_INRANGE | POINTER_FLAG_INCONTACT;
        constexpr POINTER_FLAGS kMove = POINTER_FLAG_UPDATE | POINTER_FLAG_INRANGE | POINTER_FLAG_INCONTACT;
        constexpr POINTER_FLAGS kUp = POINTER_FLAG_UP | POINTER_FLAG_INRANGE;
        constexpr POINTER_FLAGS kLeave = POINTER_FLAG_UPDATE;
        constexpr POINTER_FLAGS kCancel = POINTER_FLAG_UP | POINTER_FLAG_CANCELED;

        struct PenApi
        {
            HANDLE(WINAPI* create)(POINTER_INPUT_TYPE, ULONG, int) = nullptr;
            BOOL(WINAPI* inject)(HANDLE, const POINTER_TYPE_INFO*, UINT32) = nullptr;
            void(WINAPI* destroy)(HANDLE) = nullptr;
            DPI_AWARENESS_CONTEXT(WINAPI* setThreadDpi)(DPI_AWARENESS_CONTEXT) = nullptr;
        };

        const PenApi& Api()
        {
            static const PenApi api = []()
            {
                PenApi a;
                HMODULE user32 = GetModuleHandleW(L"user32.dll");
                if (!user32) user32 = LoadLibraryW(L"user32.dll");
                if (!user32) return a;
                const auto resolve = [user32](auto& target, const char* name)
                {
                    target = reinterpret_cast<std::decay_t<decltype(target)>>(
                        reinterpret_cast<void*>(GetProcAddress(user32, name)));
                };
                resolve(a.create, "CreateSyntheticPointerDevice");
                resolve(a.inject, "InjectSyntheticPointerInput");
                resolve(a.destroy, "DestroySyntheticPointerDevice");
                resolve(a.setThreadDpi, "SetThreadDpiAwarenessContext");
                return a;
            }();
            return api;
        }
    }

    HostPenInjector::~HostPenInjector()
    {
        {
            std::lock_guard<std::mutex> lock(m_Mutex);
            m_Stop = true;
        }
        m_Cv.notify_one();
        if (m_Thread.joinable()) m_Thread.join();
    }

    bool HostPenInjector::IsSupported()
    {
        return Api().create && Api().inject && Api().destroy;
    }

    void HostPenInjector::SetTargetDisplayRect(RECT rect)
    {
        std::lock_guard<std::mutex> lock(m_Mutex);
        m_DisplayRect = rect;
    }

    void HostPenInjector::SetSuppressFeedback(bool suppress)
    {
        std::lock_guard<std::mutex> lock(m_Mutex);
        if (m_SuppressFeedback == suppress) return;
        m_SuppressFeedback = suppress;
        m_Cv.notify_one();
    }

    void HostPenInjector::Submit(const uint8_t* data, size_t len)
    {
        if (!proto::IsValidPenPacket(data, len)) return;
        proto::InputPenPayload packet{};
        std::memcpy(&packet, data, std::min(len, sizeof(packet)));

        std::lock_guard<std::mutex> lock(m_Mutex);
        const uint64_t nowMs = NowMillis();
        const bool fresh = m_LastClientMs == 0 || nowMs - m_LastClientMs > kSeqResetMs;
        if (!fresh && static_cast<int16_t>(packet.seq - m_LastSeq) <= 0) return;
        m_LastSeq = packet.seq;
        m_LastClientMs = nowMs;
        for (uint8_t i = 0; i < packet.count; ++i)
        {
            if (!std::isfinite(packet.samples[i].x) || !std::isfinite(packet.samples[i].y)) continue;
            if (m_Queue.size() >= kMaxQueuedSamples) m_Queue.pop_front();
            m_Queue.push_back({packet.samples[i], packet.stroke});
        }
        if (!m_Thread.joinable()) m_Thread = std::thread(&HostPenInjector::Run, this);
        m_Cv.notify_one();
    }

    void HostPenInjector::ReleaseAll()
    {
        std::lock_guard<std::mutex> lock(m_Mutex);
        if (!m_Thread.joinable()) return;
        m_Queue.clear();
        m_ReleaseRequested = true;
        m_LastClientMs = 0;
        m_Cv.notify_one();
    }

    void HostPenInjector::Run()
    {
        if (Api().setThreadDpi) Api().setThreadDpi(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);

        std::unique_lock<std::mutex> lock(m_Mutex);
        while (!m_Stop)
        {
            const auto ready = [&]()
            {
                return m_Stop || m_ReleaseRequested || !m_Queue.empty() ||
                    m_SuppressFeedback != m_ActiveSuppressFeedback;
            };
            if (m_InRange) m_Cv.wait_for(lock, std::chrono::milliseconds(kRefreshMs), ready);
            else m_Cv.wait(lock, ready);
            if (m_Stop) break;

            std::deque<QueuedSample> samples;
            samples.swap(m_Queue);
            const bool release = std::exchange(m_ReleaseRequested, false);
            const bool suppress = m_SuppressFeedback;
            const uint64_t clientMs = m_LastClientMs;
            m_Rect = m_DisplayRect;
            lock.unlock();

            if (release || suppress != m_ActiveSuppressFeedback)
            {
                Cancel();
                DestroyDevice();
                m_ActiveSuppressFeedback = suppress;
            }
            for (const auto& queued : samples) Apply(queued.sample, queued.stroke);
            if (m_InRange)
            {
                const uint64_t nowMs = NowMillis();
                if (nowMs - clientMs > kClientTimeoutMs)
                {
                    OSM_LOG_WARN("Host pen: no sample from client for %llu ms, lifting", nowMs - clientMs);
                    Cancel();
                }
                else if (nowMs - m_LastInjectMs >= kRefreshMs)
                {
                    Inject(m_Last, m_InContact ? kMove : kHover);
                }
            }
            lock.lock();
        }
        lock.unlock();

        Cancel();
        DestroyDevice();
        if (m_Desk) CloseDesktop(m_Desk);
        m_Desk = nullptr;
    }

    void HostPenInjector::Apply(proto::InputPenSample sample, uint8_t stroke)
    {
        auto phase = static_cast<proto::PenPhase>(sample.phase);
        if (stroke != m_Stroke && m_InContact) Lift(m_Last);
        m_Stroke = stroke;
        if (phase == proto::PenPhase::Cancel)
        {
            Cancel();
            return;
        }
        // Moves travel unreliably and can overtake the press they belong to.
        if (phase == proto::PenPhase::Move && !m_InContact) phase = proto::PenPhase::Down;
        if (phase == proto::PenPhase::Down)
        {
            if (m_InContact) Cancel();
            if (!m_InRange) m_InRange = Inject(sample, kHover);
            m_InContact = m_InRange && Inject(sample, kDown);
            return;
        }
        if (phase == proto::PenPhase::Move)
        {
            Inject(sample, kMove);
            return;
        }
        if (m_InContact) Lift(phase == proto::PenPhase::Up ? sample : m_Last);
        if (phase == proto::PenPhase::Hover)
        {
            m_InRange = Inject(sample, kHover);
        }
        else if (m_InRange)
        {
            Inject(m_Last, kLeave);
            m_InRange = false;
        }
    }

    void HostPenInjector::Lift(proto::InputPenSample sample)
    {
        sample.pressure = 0;
        Inject(sample, kUp);
        m_InContact = false;
    }

    void HostPenInjector::Cancel()
    {
        if (m_InContact) Inject(m_Last, kCancel);
        else if (m_InRange) Inject(m_Last, kLeave);
        m_InContact = m_InRange = false;
    }

    bool HostPenInjector::EnsureDevice()
    {
        if (m_Device) return true;
        m_Device = Api().create(PT_PEN, 1, m_ActiveSuppressFeedback ? kPointerFeedbackNone : kPointerFeedbackDefault);
        if (m_Device) OSM_LOG_INFO("Host pen input active");
        return m_Device != nullptr;
    }

    void HostPenInjector::DestroyDevice()
    {
        if (m_Device) Api().destroy(m_Device);
        m_Device = nullptr;
    }

    bool HostPenInjector::Inject(const proto::InputPenSample& sample, POINTER_FLAGS flags)
    {
        HostSystemAgent::SyncThreadDesktopToInput(&m_Desk);
        if (HostSystemAgent::IsInputDesktopSecure()) return false;

        const double width = std::max(1L, m_Rect.right - m_Rect.left) - 1;
        const double height = std::max(1L, m_Rect.bottom - m_Rect.top) - 1;
        POINTER_TYPE_INFO info{};
        info.type = PT_PEN;
        auto& pen = info.penInfo;
        pen.pointerInfo.pointerType = PT_PEN;
        pen.pointerInfo.pointerFlags = flags;
        pen.pointerInfo.ptPixelLocation = {
            m_Rect.left - GetSystemMetrics(SM_XVIRTUALSCREEN) +
                std::lround(std::clamp(static_cast<double>(sample.x), 0.0, 1.0) * width),
            m_Rect.top - GetSystemMetrics(SM_YVIRTUALSCREEN) +
                std::lround(std::clamp(static_cast<double>(sample.y), 0.0, 1.0) * height)};
        pen.penMask = PEN_MASK_PRESSURE | PEN_MASK_TILT_X | PEN_MASK_TILT_Y | PEN_MASK_ROTATION;
        pen.pressure = (flags & POINTER_FLAG_INCONTACT) ? std::min(sample.pressure, proto::kMaxPenPressure) : 0;
        pen.tiltX = std::clamp<int>(sample.tiltX, -90, 90);
        pen.tiltY = std::clamp<int>(sample.tiltY, -90, 90);
        pen.rotation = sample.rotation % 360;
        if (sample.flags & proto::kPenFlagEraser)
            pen.penFlags |= PEN_FLAG_INVERTED | ((flags & POINTER_FLAG_INCONTACT) ? PEN_FLAG_ERASER : 0);
        if (sample.flags & proto::kPenFlagBarrel) pen.penFlags |= PEN_FLAG_BARREL;

        m_Last = sample;
        m_LastInjectMs = NowMillis();
        for (int attempt = 0; attempt < 3; ++attempt)
        {
            if (!EnsureDevice()) break;
            if (Api().inject(m_Device, &info, 1))
            {
                m_LoggedFail = false;
                return true;
            }
            if (GetLastError() != ERROR_NOT_READY) break;
            Sleep(1);
        }
        if (!m_LoggedFail)
        {
            m_LoggedFail = true;
            OSM_LOG_WARN("Host pen injection failed (err=%lu, flags=0x%x)", GetLastError(), flags);
        }
        return false;
    }
}
