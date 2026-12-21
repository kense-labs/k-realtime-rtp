namespace realtime_rtp;
import std;
import .internal.realtime_rtp_core;

struct RtpPacket {
    ok:             bool = false,
    rc:             i64  = 0,
    payload_type:   i64  = 0,
    marker:         bool = false,
    seq:            i64  = 0,
    timestamp:      u64  = 0,
    ssrc:           u64  = 0,
    payload_offset: i64  = 0,
    payload_len:    i64  = 0,
}

inline fn rtp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "rtp_packet_too_short"; }
    if rc == 2 { return "unsupported_rtp_version"; }
    if rc == 3 { return "invalid_csrc_or_extension_bounds"; }
    if rc == 4 { return "invalid_rtp_padding"; }
    return "unknown_rtp_error";
}

fn unpack_packet(raw: const u8[:]) -> RtpPacket {
    if raw.len < 12 {
        return RtpPacket { ok: false, rc: 1, .. };
    }
    let b0 = raw[0] as i64;
    let ver = (b0 >> 6) & 3;
    if ver != 2 {
        return RtpPacket { ok: false, rc: 2, .. };
    }
    let pad_flag = (b0 & 32) != 0;
    let ext_flag = (b0 & 16) != 0;
    let cc = b0 & 15;
    var off: i64 = 12 + cc * 4;
    if off > raw.len {
        return RtpPacket { ok: false, rc: 3, .. };
    }
    if ext_flag {
        if off + 4 > raw.len {
            return RtpPacket { ok: false, rc: 3, .. };
        }
        let ext_words = realtime_rtp_core::u16_be(raw, off + 2);
        off += 4 + ext_words * 4;
        if off > raw.len {
            return RtpPacket { ok: false, rc: 3, .. };
        }
    }
    var end = raw.len;
    if pad_flag {
        if end <= off {
            return RtpPacket { ok: false, rc: 4, .. };
        }
        let pad_len = raw[end - 1] as i64;
        if pad_len <= 0 || end - pad_len < off {
            return RtpPacket { ok: false, rc: 4, .. };
        }
        end -= pad_len;
    }
    let b1 = raw[1] as i64;
    return RtpPacket {
        ok:             true,
        rc:             0,
        payload_type:   b1 & 127,
        marker:         (b1 & 128) != 0,
        seq:            realtime_rtp_core::u16_be(raw, 2),
        timestamp:      realtime_rtp_core::u32_be(raw, 4),
        ssrc:           realtime_rtp_core::u32_be(raw, 8),
        payload_offset: off,
        payload_len:    end - off,
    };
}
