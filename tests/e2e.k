import std;
import dsp_eq from "..";

fn main() {
    var b = dsp_eq::EqBand { sample_rate: 48000, center_hz: 1000, q_milli: 1000, gain_db: 0 };
    let r = dsp_eq::adjust_band(b);
    assert(r.ok && r.bandwidth_hz == 1000 && r.gain_milli == 1000);

    var nyq = dsp_eq::EqBand { sample_rate: 48000, center_hz: 24000, q_milli: 1000, gain_db: 3 };
    let e = dsp_eq::adjust_band(nyq);
    assert(!e.ok && e.rc == 2);
    assert(dsp_eq::eq_diagnostic(e.rc) == "center_freq_violates_nyquist");
    assert(dsp_eq::eq_diagnostic(0) == "ok");
    assert(dsp_eq::eq_diagnostic(1) == "invalid_sample_rate");
    assert(dsp_eq::eq_diagnostic(2) == "center_freq_violates_nyquist");
    assert(dsp_eq::eq_diagnostic(3) == "invalid_q_or_gain");
    assert(dsp_eq::eq_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_eq::EqBand { sample_rate: 7999, center_hz: 1000, q_milli: 1000, gain_db: 0 };
    let cov_r_1 = dsp_eq::adjust_band(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = dsp_eq::EqBand { sample_rate: 48000, center_hz: 1000, q_milli: 0, gain_db: 0 };
    let cov_r_2 = dsp_eq::adjust_band(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_pos = dsp_eq::EqBand { sample_rate: 48000, center_hz: 1000, q_milli: 1000, gain_db: 6 };
    let cov_rp = dsp_eq::adjust_band(cov_pos);
    assert(cov_rp.ok && cov_rp.gain_milli == 1720);
    var cov_neg = dsp_eq::EqBand { sample_rate: 48000, center_hz: 1000, q_milli: 1000, gain_db: -6 };
    let cov_rn = dsp_eq::adjust_band(cov_neg);
    assert(cov_rn.ok && cov_rn.gain_milli == 790);
    print("E2E OK");
}
