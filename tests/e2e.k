import std;
import inference_safetensors from "..";

fn main() {
    let s = [0, 16];
    let e = [16, 48];
    let r = inference_safetensors::load_weights(s[..], e[..], 48);
    assert(r.ok && r.tensor_count == 2 && r.used_bytes == 48);

    let bad = inference_safetensors::load_weights(s[..], e[..], 44);
    assert(!bad.ok && bad.rc == 3);
    assert(inference_safetensors::safetensors_diagnostic(bad.rc) == "tensor offsets overlap or exceed payload");

    let b1 = inference_safetensors::load_weights(s[..], e[..], 2);
    assert(!b1.ok && b1.rc == 1);
    let s_un = [2, 16];
    let b2 = inference_safetensors::load_weights(s_un[..], e[..], 48);
    assert(!b2.ok && b2.rc == 2);
    let s_ov = [0, 12];
    let b3 = inference_safetensors::load_weights(s_ov[..], e[..], 48);
    assert(!b3.ok && b3.rc == 3);
    assert(inference_safetensors::safetensors_diagnostic(0) == "ok");
    assert(inference_safetensors::safetensors_diagnostic(1) == "invalid header or payload size");
    assert(inference_safetensors::safetensors_diagnostic(2) == "tensor offset unaligned or inverted");
    print("E2E OK");
}
