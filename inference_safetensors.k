namespace inference_safetensors;

import std;
import .internal.inference_safetensors_core;

struct SafeTensorsView {
    ok:           bool = false,
    rc:           i64  = 0,
    tensor_count: i64  = 0,
    used_bytes:   i64  = 0,
}

inline fn safetensors_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid header or payload size"; }
    if rc == 2 { return "tensor offset unaligned or inverted"; }
    return "tensor offsets overlap or exceed payload";
}

// Validates ordered tensor byte intervals [starts[i], ends[i]) with 4-byte float32 alignment
inline fn load_weights(starts: const i64[:], ends: const i64[:], payload_bytes: i64) -> SafeTensorsView {
    let n = starts.len;
    if n < 1 || ends.len != n || payload_bytes < 4 {
        return SafeTensorsView { ok: false, rc: 1, .. };
    }
    var prev_end: i64 = 0;
    var used:     i64 = 0;
    for i in 0..n {
        if starts[i] < 0 || ends[i] <= starts[i] || !inference_safetensors_core::aligned_ok(starts[i], 4) || !inference_safetensors_core::aligned_ok(ends[i], 4) {
            return SafeTensorsView { ok: false, rc: 2, .. };
        }
        if starts[i] < prev_end {
            return SafeTensorsView { ok: false, rc: 3, .. };
        }
        if ends[i] > payload_bytes {
            return SafeTensorsView { ok: false, rc: 3, .. };
        }
        prev_end = ends[i];
        used += ends[i] - starts[i];
    }
    return SafeTensorsView { ok: true, rc: 0, tensor_count: n, used_bytes: used };
}
