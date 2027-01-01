#pragma once

#include "OsmiumCommon.h"
#include "OsmiumProtocol.h"
#include <condition_variable>
#include <deque>
#include <mutex>
#include <thread>

namespace osmium
{
    /// Plays the controller's pen as a Windows pen, with pressure and tilt.
    class HostPenInjector
    {
    public:
        HostPenInjector() = default;
        ~HostPenInjector();

        HostPenInjector(const HostPenInjector&) = delete;
        HostPenInjector& operator=(const HostPenInjector&) = delete;

        static bool IsSupported();

        void SetTargetDisplayRect(RECT rect);
        void SetSuppressFeedback(bool suppress);
        void Submit(const uint8_t* data, size_t len);
        void ReleaseAll();

    private:
        void Run();
        void Apply(proto::InputPenSample sample, uint8_t stroke);
        void Lift(proto::InputPenSample sample);
        void Cancel();
        bool EnsureDevice();
        void DestroyDevice();
        bool Inject(const proto::InputPenSample& sample, POINTER_FLAGS flags);

        std::thread m_Thread;
        std::mutex m_Mutex;
        std::condition_variable m_Cv;
        struct QueuedSample
        {
            proto::InputPenSample sample;
            uint8_t stroke;
        };
        std::deque<QueuedSample> m_Queue;
        bool m_Stop = false;
        bool m_ReleaseRequested = false;
        bool m_SuppressFeedback = false;
        RECT m_DisplayRect{0, 0, 1920, 1080};
        uint16_t m_LastSeq = 0;
        uint64_t m_LastClientMs = 0;

        // Worker thread only.
        RECT m_Rect{0, 0, 1920, 1080};
        HANDLE m_Device = nullptr;
        HDESK m_Desk = nullptr;
        bool m_ActiveSuppressFeedback = false;
        bool m_InRange = false;
        bool m_InContact = false;
        uint8_t m_Stroke = 0;
        bool m_LoggedFail = false;
        proto::InputPenSample m_Last{};
        uint64_t m_LastInjectMs = 0;
    };
}
