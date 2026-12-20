import std;
import inference_safetensors from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let payloads = [12, 16, 20];
    let s1s = [4, 8, 12];
    for pi in 0..3 {
        let pb = payloads[pi];
        for si in 0..3 {
            let s1 = s1s[si];
            let starts = [0, s1];
            let ends = [8, s1 + 8];
            let res = inference_safetensors::load_weights(starts[..], ends[..], pb);
            let expected = s1 >= 8 && (s1 + 8) <= pb;
            let post = if expected {
                res.rc == 0 && res.tensor_count == 2 && res.used_bytes == 16
            } else {
                res.rc == 3
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
