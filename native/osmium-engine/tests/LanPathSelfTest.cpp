#include "VideoStreamLimits.h"
#include <cassert>

int main()
{
    // A LAN proves itself with the first quick reply; Wi-Fi may slow down afterwards.
    osmium::video::LanPath lan;
    assert(!lan.Remote() && !lan.LargePackets());
    lan.Observe(1, 2, 0);
    for (int i = 0; i < 10; ++i) lan.Observe(1, 60, 30);
    assert(!lan.Remote() && lan.LargePackets());

    // A tunnel nearby answers as fast and shows by what it drops.
    lan.Observe(1, 3, 126);
    lan.Observe(1, 2, 0);
    assert(!lan.Remote() && !lan.LargePackets());

    // One across the internet never answers quickly.
    for (int i = 0; i < 3; ++i) lan.Observe(2, 42, 0);
    assert(!lan.Remote());
    lan.Observe(2, 0, 0);
    assert(!lan.Remote());
    lan.Observe(2, 42, 0);
    assert(lan.Remote() && !lan.LargePackets());

    // Wi-Fi that only started slowly turns out to be local after all.
    lan.Observe(2, 4, 0);
    assert(!lan.Remote() && lan.LargePackets());
}
