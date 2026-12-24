// The golden burst, seen from beside the spot it strikes: for two ticks its light lies white on the whole field (not on the sky; the avatar before it keeps his
// colours), for three the ground round the spot is flooded with pink light and the picture is dragged round it; the colours part, blue outwards and red inwards,
// while the rings thin out (ticks 2-9); magenta in the corners until tick 10, gone at 12.
const vec2 C = vec2(0.5, 0.33);          // the spot in the picture of the follow camera
const vec3 MAG = vec3(0.530, 0.094, 0.388);
const float LEN = 0.075, SPLIT = 0.0052;
const int N = 14;

float depthAt(vec2 uv) { return 0.05 / max(texture(DepthSampler, uv).r, 1.0e-4); }

void main() {
    float t = rlk_t();
    if (t >= 12.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    float asp = OutSize.y / OutSize.x;
    vec2 d = (texCoord - C) * vec2(1.0, asp);
    float r = max(length(d), 1.0e-4);
    vec2 n = d / r, way = normalize(vec2(-n.y, n.x) + 0.45 * n);          // round the spot and a little outwards
    float far = smoothstep(0.13, 0.52, r);
    float blow = exp(-0.55 * t) * smoothstep(0.0, 0.35, t + 0.2);
    float m = LEN * blow * far;
    float s = SPLIT * far * (1.0 - 0.45 * smoothstep(2.5, 4.5, t)) * (1.0 - smoothstep(6.0, 9.5, t)) * mix(0.55, 1.0, smoothstep(0.5, 2.5, t));
    float j = rlk_hash(gl_FragCoord.xy);
    vec2 uv = texCoord + vec2(0.0, 0.006 * cos(t * 3.1) * exp(-0.5 * t)), q = vec2(1.0, 1.0 / asp);
    vec3 sum = vec3(0.0), top = vec3(0.0);
    for (int i = 0; i < N; i++) {
        vec2 p = uv + way * q * m * ((float(i) + j) / float(N) - 0.5);
        vec3 c = vec3(texture(InSampler, clamp(p + n * q * s, 0.001, 0.999)).r, texture(InSampler, clamp(p, 0.001, 0.999)).g, texture(InSampler, clamp(p - n * q * s, 0.001, 0.999)).b);
        sum += c; top = max(top, c);
    }
    vec3 col = mix(sum / float(N), top, 0.35 * blow * far);
    // the light the spot throws on what lies round it: a lamp on the ground, 4.6 blocks before the camera
    float z = depthAt(uv);
    vec3 p = vec3((uv - C) * vec2(2.0 / asp, 2.0) * min(z, 40.0), z - 4.6);
    float glow = exp(-0.42 * t) * (1.0 - smoothstep(5.0, 8.0, t));
    vec3 b = vec3(p.x, p.y + 0.25, z - 3.7) / vec3(0.85, 1.5, 0.60);       // the avatar, 3.7 blocks before the camera: he keeps his colours
    float who = exp(-dot(b, b)), lamp = exp(-dot(p, p) / 26.0) * glow * (1.0 - 0.7 * who);
    float y = rlk_luma(col);
    float own = smoothstep(0.66, 0.94, max(col.r, max(col.g, col.b)));      // what shines by itself (the rings) keeps its colours
    col = mix(col, y * vec3(1.30, 0.86, 1.18), clamp(lamp * 1.3, 0.0, 0.8) * (1.0 - own));
    col += (y * vec3(0.85, 0.42, 0.72) + vec3(0.075, 0.022, 0.060)) * lamp * (1.0 - 0.8 * own);
    col *= 1.0 - 0.22 * glow * (1.0 - exp(-dot(p, p) / 60.0));              // the rest of the night steps back
    // the blow: two ticks in which the field is overexposed (the red one turns to pink as well) and white is white
    float hit = 1.0 - smoothstep(1.3, 3.2, t), far2 = exp(-dot(p, p) / 260.0) * (1.0 - who);
    vec3 ex = mix(col, vec3(max(col.r, max(col.g, col.b))), 0.45);
    col = mix(col, vec3(1.0, 0.91, 0.98) * (1.0 - exp(-pow(3.6 * ex, vec3(1.3)))), 0.85 * hit * far2);
    // magenta: only in the corners, thick and thin
    vec2 e = 1.0 - abs(texCoord - 0.5) * 2.0;
    float rag = rlk_noise(texCoord * vec2(5.0, 3.0) + 7.3) * 0.65 + rlk_noise(texCoord * vec2(17.0, 9.0)) * 0.35;
    float f = (1.0 - smoothstep(0.06, 0.92, e.x * 1.55 + e.y * 0.95 + 0.34 * (rag - 0.5))) * smoothstep(0.6, 2.4, t) * (1.0 - smoothstep(9.6, 11.6, t));
    col = col * (1.0 - 0.86 * f) + MAG * f * (0.72 + 0.75 * rlk_luma(col));
    float cap = mix(0.82, 0.93, hit);
    fragColor = vec4(min(col, cap) + (1.0 - cap) * (1.0 - exp(-max(col - cap, 0.0) / 0.25)), 1.0);
}
