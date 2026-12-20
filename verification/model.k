import std;
import realtime_rtp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ver in 4 {
        for pm in 3 {
            var p: u8[>..] = [];
            let pbit = if pm > 0 { 32 } else { 0 };
            p.push(((ver << 6) | pbit) as u8);
            p.push(96);
            p.push(0); p.push(7);
            p.push(0); p.push(0); p.push(0); p.push(10);
            p.push(0); p.push(0); p.push(0); p.push(1);
            p.append("AB");
            if pm == 1 { p.push(0); p.push(2); }      // valid 2-byte pad
            else if pm == 2 { p.push(9); }            // invalid pad > payload
            let r = realtime_rtp::unpack_packet(p[..]);
            let exp = ver == 2 && pm != 2;
            let post = if exp {
                r.rc == 0 && r.seq == 7 && r.payload_type == 96 && r.payload_len == 2
            } else {
                r.rc != 0 && r.payload_len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
