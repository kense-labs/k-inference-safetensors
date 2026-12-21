namespace inference_safetensors_core;

import std;

inline fn aligned_ok(off: i64, align: i64) -> bool {
    return (off % align) == 0;
}
