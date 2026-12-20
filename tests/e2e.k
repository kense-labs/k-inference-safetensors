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
    print("E2E OK");
}
