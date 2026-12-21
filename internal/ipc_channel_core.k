namespace ipc_channel_core;

import std;

// dir: 1=in, 2=out, 3=duplex
inline fn dir_valid(d: i64) -> bool {
    return d >= 1 && d <= 3;
}
