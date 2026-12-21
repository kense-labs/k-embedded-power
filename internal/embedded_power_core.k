namespace embedded_power_core;

import std;

// 0=Active(0us), 1=Sleep(10us), 2=Stop(100us), 3=Standby(1000us)
inline fn deepest_by_latency(budget_us: i64) -> i64 {
    if budget_us >= 1000 { return 3; }
    if budget_us >= 100 { return 2; }
    if budget_us >= 10 { return 1; }
    return 0;
}
