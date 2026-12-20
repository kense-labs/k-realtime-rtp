import std;
import realtime_rtp from "..";

fn main() {
    // 01: valid RTP v2 packet with marker=1, PT=96, seq=0x0102, 4-byte payload
    let pkt = "\x80\xe0\x01\x02\0\0\x03\xe8\x11\x22\x33\x44ABCD";
    let r1 = realtime_rtp::unpack_packet(pkt);
    assert(r1.ok && r1.payload_type == 96 && r1.marker && r1.seq == 258 && r1.timestamp == 1000 && r1.payload_len == 4);

    // 02: diagnostics for short packet, version != 2, invalid padding
    let e1 = realtime_rtp::unpack_packet("\x80\0\0");
    assert(!e1.ok && e1.rc == 1 && realtime_rtp::rtp_diagnostic(e1.rc) == "rtp_packet_too_short");
    let e2 = realtime_rtp::unpack_packet("\x40\x60\0\x01\0\0\0\x01\0\0\0\x01");
    assert(!e2.ok && e2.rc == 2 && realtime_rtp::rtp_diagnostic(e2.rc) == "unsupported_rtp_version");
    let e3 = realtime_rtp::unpack_packet("\xa0\x60\0\x01\0\0\0\x01\0\0\0\x01\x05");
    assert(!e3.ok && e3.rc == 4 && realtime_rtp::rtp_diagnostic(e3.rc) == "invalid_rtp_padding");

    // 03: valid padded packet strips 2 padding bytes
    let padded = "\xa0\x60\0\x03\0\0\0\x01\0\0\0\x01HI\0\x02";
    let r2 = realtime_rtp::unpack_packet(padded);
    assert(r2.ok && r2.payload_len == 2 && padded[r2.payload_offset..r2.payload_offset + 2] == "HI");
    print("E2E OK");
}
