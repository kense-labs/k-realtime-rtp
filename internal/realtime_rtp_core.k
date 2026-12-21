namespace realtime_rtp_core;
import std;

inline fn u16_be(b: const u8[:], off: i64) -> i64 {
    return ((b[off] as i64) << 8) | (b[off + 1] as i64);
}

inline fn u32_be(b: const u8[:], off: i64) -> u64 {
    return ((b[off] as u64) << 24) | ((b[off + 1] as u64) << 16) | ((b[off + 2] as u64) << 8) | (b[off + 3] as u64);
}
