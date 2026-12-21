namespace dsp_eq;

import std;
import .internal.dsp_eq_core;

struct EqBand {
    sample_rate: i64 = 48000,
    center_hz:   i64 = 1000,
    q_milli:     i64 = 707,
    gain_db:     i64 = 6,
}

struct EqBandResult {
    ok:           bool = false,
    rc:           i64  = 0,
    bandwidth_hz: i64  = 0,
    gain_milli:   i64  = 0,
}

inline fn eq_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_sample_rate"; }
    if rc == 2 { return "center_freq_violates_nyquist"; }
    if rc == 3 { return "invalid_q_or_gain"; }
    return "unknown_error";
}

inline fn adjust_band(req: EqBand&) -> EqBandResult {
    if req.sample_rate < 8000 || req.sample_rate > 192000 {
        return EqBandResult { ok: false, rc: 1, .. };
    }
    if req.center_hz <= 0 || req.center_hz * 2 >= req.sample_rate {
        return EqBandResult { ok: false, rc: 2, .. };
    }
    if req.q_milli <= 0 || req.q_milli > 20000 || req.gain_db < -24 || req.gain_db > 24 {
        return EqBandResult { ok: false, rc: 3, .. };
    }
    return EqBandResult {
        ok:           true,
        rc:           0,
        bandwidth_hz: (req.center_hz * 1000) / req.q_milli,
        gain_milli:   dsp_eq_core::gain_factor_milli(req.gain_db),
    };
}
