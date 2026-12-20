namespace device_sensor_core;

import std;

fn in_range(v: i64, lo: i64, hi: i64) -> bool {
    return v >= lo && v <= hi;
}
