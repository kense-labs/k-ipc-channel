import std;
import ipc_channel from "..";

fn main() {
    var m = ipc_channel::ChannelMux { max_channels: 2, .. };
    let c1 = ipc_channel::open_channel(m, 3);
    assert(c1.ok && c1.channel_id == 1 && m.open_count == 1);

    m.child_alive = false;
    let dead = ipc_channel::open_channel(m, 3);
    assert(!dead.ok && dead.rc == 2);
    assert(ipc_channel::channel_diagnostic(dead.rc) == "child process exited or channel limit reached");
    let e1 = ipc_channel::open_channel(m, 99);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
