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
    print("E2E OK");
}
