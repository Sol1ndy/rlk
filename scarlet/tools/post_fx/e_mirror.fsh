// The water of 일심정토 as a mirror (scene e, 「당연히 에이가 …」): whoever stands near the lens is seen upside down in it, with the face. And the picture is drawn larger round its lower half until T0, and goes back to all of it by T1:
// so the one in the water has the picture for herself, and then the lens rises along the one above.
// How the lens stands comes out of the depth of the water: over a plane the depth is a straight line from row to row (1 / distance = A + B * row). With the height of the lens over the water (H0 until T0, H1 from T1 on: the shot's own
// way, scene_e.py) this gives its pitch and the angle of view, whatever the player has set.
#ifndef H0
#define H0 1.25
#endif
#ifndef H1
#define H1 1.25
#endif
#ifndef T0
#define T0 100.0
#endif
#ifndef T1
#define T1 160.0
#endif
#ifndef DIST
#define DIST 3.9
#endif
#define LOW 0.37                  // so high in the picture the eyes of the one in the water are (the subtitle lies under them) ...
#define TOP_ 0.42                 // ... and at its upper edge this height, in blocks, of the one above
#define FAR_OFF 7.0
float near_(vec2 uv) { return 20.0 * textureLod(DepthSampler, uv, 0.0).r; }                    // 1 / distance
void main() {
    float t = rlk_t(), rise = smoothstep(0.0, 1.0, clamp((t - T0) / (T1 - T0), 0.0, 1.0));
    float a = near_(vec2(0.03, 0.01)), b = near_(vec2(0.03, 0.16)), B = (b - a) / 0.30, A = a + 0.98 * B;
    float high = mix(H0, H1, rise), si = A * high, co = sqrt(max(1.0 - si * si, 0.0)), T = -B * high / co;      // T: the tangent of half the angle of view
    // which part of the picture is drawn: its lower edge and its height, in heights of the picture
    float down = asin(clamp(si, 0.0, 0.9)), eyes = -tan(atan((H0 + 1.56) / DIST) - down) / T, top = -tan(atan((H0 - TOP_) / DIST) - down) / T;
    float tall_ = clamp((top - eyes) / (1.0 - LOW), 0.7, 2.0) * mix(1.14, 1.0, clamp(t / T0, 0.0, 1.0)), low = clamp(top - tall_, -1.0, 1.0 - tall_);
    if (!(B < 0.0 && T > 0.2 && T < 4.0)) { tall_ = 2.0; low = -1.0; }
    tall_ = min(mix(tall_, 2.0, rise), 2.0); low = mix(low, -1.0, rise);
    vec2 uv = vec2(0.5 + (texCoord.x - 0.5) * tall_ * 0.5, 0.5 + 0.5 * (low + texCoord.y * tall_));
    vec3 c = texture(InSampler, uv).rgb;
    float s = uv.y * 2.0 - 1.0, here = near_(uv);
    float on = 1.0 - smoothstep(0.012, 0.03, abs(here / max(A + B * s, 1.0e-4) - 1.0));                            // this pixel is the water
    if (on > 0.0 && here > 1.0 / FAR_OFF && B < 0.0 && T > 0.2 && T < 4.0) {
        vec2 wide = vec2(T * OutSize.x / OutSize.y, T);
        vec3 up = vec3(0.0, co, si), P = vec3((uv * 2.0 - 1.0) * wide, -1.0) / here, d = normalize(P);
        // the waves: long and slow, finer ones on them; they lie on the ground, seen from this place
        vec2 g = vec2(P.x, dot(P, vec3(0.0, -si, co))) * vec2(1.0, 1.0), w = t * vec2(0.021, 0.013);
        vec2 slope = vec2(rlk_noise(g * 2.3 + w) - rlk_noise(g * 2.3 + w.yx + 7.3), rlk_noise(g * vec2(1.7, 3.1) - w.yx + 3.1) - rlk_noise(g * vec2(1.7, 3.1) + w + 11.7)) * 0.020
                   + vec2(rlk_noise(g * 9.0 + 3.0 * w) - 0.5, rlk_noise(g * 8.0 - 3.0 * w + 5.0) - 0.5) * 0.011;
        vec3 n = normalize(up + vec3(slope.x, 0.0, 0.0) + slope.y * vec3(0.0, -si, co)), r = reflect(d, n);
        float at = 0.02 + 0.06 * rlk_hash(gl_FragCoord.xy), hit = -1.0, step_ = 0.075, was = 0.0;
        for (int i = 0; i < 50; i++) {
            vec3 q = P + r * at;
            if (q.z > -0.15) break;
            vec2 p = q.xy / (-q.z * wide) * 0.5 + 0.5;
            if (p.x < 0.0 || p.x > 1.0 || p.y > 1.0) break;
            float z = near_(p), behind = -q.z - 1.0 / max(z, 1.0e-4);
            if (behind > 0.0 && behind < (was <= 0.0 && was > -0.25 ? 0.40 : 0.10) && abs(z / max(A + B * (p.y * 2.0 - 1.0), 1.0e-4) - 1.0) > 0.02) { hit = at; break; }
            was = behind; at += step_;                                                                                // far behind a thin thing counts only where the ray was just before it: no combs under the sleeves
        }
        if (hit > 0.0) {
            float lo = hit - step_, hi = hit;
            vec2 p = uv;
            for (int i = 0; i < 5; i++) {
                float m = 0.5 * (lo + hi);
                vec3 q = P + r * m;
                p = q.xy / (-q.z * wide) * 0.5 + 0.5;
                if (-q.z > 1.0 / max(near_(p), 1.0e-4)) hi = m; else lo = m;
            }
            vec3 q = P + r * hi;
            p = q.xy / (-q.z * wide) * 0.5 + 0.5;
            vec3 seen = texture(InSampler, p).rgb;
            float tall = dot(q, up) + high;                                                                          // how high over the water the place is that is seen
            // small things alone in the air (a petal, a ring on the water) would be smeared: only what goes on above or below is mirrored
            float z0 = 1.0 / max(near_(p), 1.0e-4), z1 = 1.0 / max(near_(p + vec2(0.0, 0.012)), 1.0e-4), z2 = 1.0 / max(near_(p - vec2(0.0, 0.012)), 1.0e-4);
            float body = step(min(abs(z1 - z0), abs(z2 - z0)), 0.30);
            float much = on * body * (0.88 - 0.05 * tall) * smoothstep(0.0, 0.04, 1.0 - p.y) * (1.0 - smoothstep(4.5, FAR_OFF, 1.0 / here)) * (1.0 - smoothstep(0.02, 0.12, c.r - c.g));      // the pink petals on the water lie over the image
            c = mix(c, seen * vec3(0.72, 0.90, 1.00) + vec3(0.00, 0.035, 0.05), much);
        }
    }
    fragColor = vec4(c, 1.0);
}
