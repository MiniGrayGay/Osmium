#include "VideoStreamLimits.h"
#include <cassert>

int main()
{
    osmium::video::LanPath lan;
    assert(!lan.Remote(0) && !lan.LargePackets(0));
    lan.Observe(0, 0, 0);
    lan.Observe(0, 2, 0);
    assert(!lan.LargePackets(0));
    lan.Observe(0, 4, 0);
    lan.Observe(0, 3, 0);
    assert(lan.LargePackets(0));
    for (int i = 0; i < 5; ++i) lan.Observe(0, 60, 30);
    lan.Observe(0, 5, 0);
    for (int i = 0; i < 15; ++i) lan.Observe(0, 12, 0);
    assert(!lan.Remote(0) && lan.LargePackets(0));
    for (int i = 0; i < 8; ++i) lan.Observe(0, 60, 30);
    assert(lan.Remote(0) && !lan.LargePackets(0));

    // Moving to a VPN: nothing carries over, not even a sample measured before the move.
    assert(!lan.LargePackets(1));
    lan.Observe(1, 60, 126);
    assert(!lan.LargePackets(1));
    for (int i = 0; i < 3; ++i) lan.Observe(1, 42, 0);
    lan.Observe(1, 0, 0);
    assert(!lan.Remote(1));
    lan.Observe(1, 42, 0);
    assert(lan.Remote(1) && !lan.LargePackets(1));
    assert(!lan.Remote(2));

    lan.Observe(1, 4, 0);
    assert(lan.Remote(1) && !lan.LargePackets(1));
    lan.Observe(1, 42, 0);
    lan.Observe(1, 3, 126);
    assert(lan.Remote(1) && !lan.LargePackets(1));
    for (int i = 0; i < 3; ++i) lan.Observe(1, 4, 0);
    assert(!lan.Remote(1) && lan.LargePackets(1));

    // A tunnel nearby answers as fast and shows by what it drops.
    lan.Observe(1, 3, 126);
    assert(!lan.Remote(1) && !lan.LargePackets(1));
    for (int i = 0; i < 8; ++i) lan.Observe(1, 0, 100);
    assert(lan.Remote(1) && !lan.LargePackets(1));
    for (int i = 0; i < 11; ++i) lan.Observe(1, 2, 0);
    assert(lan.Remote(1) && !lan.LargePackets(1));
    lan.Observe(1, 2, 0);
    assert(!lan.Remote(1) && !lan.LargePackets(1));
    for (int i = 0; i < 3; ++i) lan.Observe(2, 2, 0);
    assert(!lan.LargePackets(2));
    lan.Observe(2, 2, 0);
    assert(lan.LargePackets(2) && !lan.Remote(2) && !lan.LargePackets(1));
}
