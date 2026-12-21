namespace embedded_power;

import std;
import .internal.embedded_power_core;

struct PowerChoice {
    ok:   bool = false,
    rc:   i64  = 0,
    mode: i64  = 0,
}

inline fn power_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative wake-latency budget";
}

inline fn select_mode(wake_budget_us: i64, dma_active: bool) -> PowerChoice {
    if wake_budget_us < 0 {
        return PowerChoice { ok: false, rc: 1, mode: 0 };
    }
    var mode = embedded_power_core::deepest_by_latency(wake_budget_us);
    if dma_active && mode > 1 { mode = 1; }
    return PowerChoice { ok: true, rc: 0, mode: mode };
}
