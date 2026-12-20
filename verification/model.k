import std;
import dsp_eq from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let freqs: i64[3] = [0, 1000, 24000];
    let dbs:   i64[2] = [6, 30];
    for fi in 0..3 {
        for di in 0..2 {
            let f = freqs[fi];
            let db = dbs[di];
            var b = dsp_eq::EqBand { sample_rate: 48000, center_hz: f, q_milli: 1000, gain_db: db };
            let res = dsp_eq::adjust_band(b);
            let exp = (f > 0 && f * 2 < 48000) && (db <= 24);
            let post = if exp {
                res.rc == 0 && res.gain_milli > 0
            } else {
                res.rc > 0 && res.gain_milli == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
