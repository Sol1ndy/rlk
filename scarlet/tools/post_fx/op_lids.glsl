// What the three passes of op_lids share. t = ticks since the effect was put on.
// how far the eyes are open, 0 shut .. 1.05 the lids are out of the picture: a first try that gets stuck, sinks back; the second one gives way once and goes to the end
float opened(float t) {
    float o = 0.28 * (0.52 * smoothstep(10.0, 16.0, t) + 0.48 * smoothstep(17.5, 24.0, t));
    o -= 0.255 * pow(clamp((t - 24.0) / 7.0, 0.0, 1.0), 1.7);
    float u = clamp((t - 42.0) / 30.0, 0.0, 1.0), k = (t - 51.5) / 3.2;
    return o + 1.025 * (1.0 - pow(1.0 - u, 2.2)) - 0.17 * exp(-k * k) * step(42.0, t);
}
// how far the eyes are from seeing clearly: 1 .. 0 at tick 95
float dim(float t) { return 1.0 - smoothstep(42.0, 95.0, t); }
