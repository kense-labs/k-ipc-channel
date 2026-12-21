namespace ipc_channel;

import std;
import .internal.ipc_channel_core;

struct ChannelMux {
    child_alive:  bool = true,
    max_channels: i64  = 3,
    open_count:   i64  = 0,
    next_cid:     i64  = 1,
}

struct ChannelHandle {
    ok:         bool = false,
    rc:         i64  = 0,
    channel_id: i64  = 0,
    direction:  i64  = 0,
}

inline fn channel_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid channel direction"; }
    return "child process exited or channel limit reached";
}

inline fn open_channel(m: ChannelMux&, direction: i64) -> ChannelHandle {
    if !ipc_channel_core::dir_valid(direction) {
        return ChannelHandle { ok: false, rc: 1, .. };
    }
    if !m.child_alive || m.open_count >= m.max_channels {
        return ChannelHandle { ok: false, rc: 2, .. };
    }
    let cid = m.next_cid;
    m.next_cid += 1;
    m.open_count += 1;
    return ChannelHandle { ok: true, rc: 0, channel_id: cid, direction: direction };
}
