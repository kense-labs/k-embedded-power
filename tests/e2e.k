import std;
import embedded_power from "..";

fn main() {
    let deep = embedded_power::select_mode(2000, false);
    assert(deep.ok && deep.mode == 3);
    let clamped = embedded_power::select_mode(2000, true);
    assert(clamped.ok && clamped.mode == 1);

    let bad = embedded_power::select_mode(-1, false);
    assert(!bad.ok && bad.rc == 1);
    assert(embedded_power::power_diagnostic(bad.rc) == "negative wake-latency budget");
    assert(embedded_power::select_mode(200, false).mode == 2);
    assert(embedded_power::select_mode(20, false).mode == 1);
    assert(embedded_power::select_mode(5, false).mode == 0);
    print("E2E OK");
}
