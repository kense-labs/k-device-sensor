namespace device_sensor;

import std;
import .internal.device_sensor_core;

struct Sensor {
    attached:   bool = true,
    calibrated: bool = true,
    min_val:    i64  = -40,
    max_val:    i64  = 125,
    seq:        i64  = 0,
}

struct Reading {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
    seq:   i64  = 0,
}

inline fn sensor_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "sensor detached or uncalibrated"; }
    return "sensor reading outside physical measurement range";
}

inline fn sample_sensor(s: Sensor&, raw_val: i64) -> Reading {
    if !s.attached || !s.calibrated {
        return Reading { ok: false, rc: 1, .. };
    }
    if !device_sensor_core::in_range(raw_val, s.min_val, s.max_val) {
        return Reading { ok: false, rc: 2, .. };
    }
    s.seq += 1;
    return Reading { ok: true, rc: 0, value: raw_val, seq: s.seq };
}
