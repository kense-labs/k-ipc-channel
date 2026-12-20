import std;
import ipc_channel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for alive in 0..2 {
        for cur in 0..4 {
            for dir in 0..5 {
                var m = ipc_channel::ChannelMux { child_alive: alive == 1, max_channels: 3, open_count: cur, next_cid: 1 };
                let exp = dir >= 1 && dir <= 3 && alive == 1 && cur < 3;
                let r = ipc_channel::open_channel(m, dir);
                let post = if exp { r.rc == 0 && r.channel_id == 1 && m.open_count == cur + 1 } else { r.rc > 0 && m.open_count == cur };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
