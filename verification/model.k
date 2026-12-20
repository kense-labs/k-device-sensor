import std;
import device_sensor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vals = [-50, -40, 25, 125, 130];
    for att in 0..2 {
        for cal in 0..2 {
            for vi in 0..5 {
                let v = vals[vi];
                var s = device_sensor::Sensor { attached: att == 1, calibrated: cal == 1, .. };
                let exp = att == 1 && cal == 1 && v >= -40 && v <= 125;
                let r = device_sensor::sample_sensor(s, v);
                let post = if exp { r.rc == 0 && r.value == v && s.seq == 1 } else { r.rc > 0 && s.seq == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
