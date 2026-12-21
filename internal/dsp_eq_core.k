namespace dsp_eq_core;

import std;

inline fn gain_factor_milli(gain_db: i64) -> i64 {
    if gain_db == 0 { return 1000; }
    if gain_db > 0 { return 1000 + gain_db * 120; }
    let g = 1000 + gain_db * 35;
    return if g < 100 { 100 } else { g };
}
