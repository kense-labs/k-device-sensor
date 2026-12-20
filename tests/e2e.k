import std;
import device_sensor from "..";

fn main() {
    var s = device_sensor::Sensor { .. };
    let r = device_sensor::sample_sensor(s, 25);
    assert(r.ok && r.value == 25 && r.seq == 1);

    s.calibrated = false;
    let unc = device_sensor::sample_sensor(s, 25);
    assert(!unc.ok && unc.rc == 1);
    assert(device_sensor::sensor_diagnostic(unc.rc) == "sensor detached or uncalibrated");
    assert(device_sensor::sensor_diagnostic(99) == "sensor reading outside physical measurement range");
    s.calibrated = true;
    let e2 = device_sensor::sample_sensor(s, 999);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
