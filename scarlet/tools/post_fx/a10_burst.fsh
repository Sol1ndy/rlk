// The golden plunge strikes beside the player: the picture is flung outwards from the spot, sharp in the middle, bright grains drawn to lines; the ground round it
// takes a pink light that turns mauve, for the first three ticks so bright that the reeds stand white. Gone at tick 8.
const vec2 C = vec2(0.5, 0.35);          // the spot in the picture of the follow camera
const float LEN = 0.085;
const int N = 16;

float depthAt(vec2 uv) { return 0.05 / max(texture(DepthSampler, uv).r, 1.0e-4); }

void main() {
    float t = rlk_t();
    if (t >= 8.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    float asp = OutSize.y / OutSize.x;
    vec2 d = (texCoord - C) * vec2(1.0, asp), q = vec2(1.0, 1.0 / asp);
    float r = max(length(d), 1.0e-4);
    vec2 n = d / r;
    float far = smoothstep(0.10, 0.50, r), blow = exp(-0.42 * t) * smoothstep(0.0, 0.35, t + 0.2) * (1.0 - smoothstep(5.0, 7.5, t));
    float m = LEN * blow * far, s = 0.0040 * blow * far;
    float j = rlk_hash(gl_FragCoord.xy);
    vec2 uv = texCoord + vec2(0.0, 0.011 * cos(t * 3.0) * exp(-0.55 * t));
    vec3 sum = vec3(0.0), top = vec3(0.0);
    for (int i = 0; i < N; i++) {
        vec2 p = uv + n * q * m * ((float(i) + j) / float(N) - 0.75);
        vec3 c = vec3(texture(InSampler, clamp(p + n * q * s, 0.001, 0.999)).r, texture(InSampler, clamp(p, 0.001, 0.999)).g, texture(InSampler, clamp(p - n * q * s, 0.001, 0.999)).b);
        sum += c; top = max(top, c);
    }
    vec3 col = mix(sum / float(N), top, 0.45 * blow * far);
    float z = depthAt(uv);
    vec3 p = vec3((uv - C) * vec2(2.0 / asp, 2.0) * min(z, 40.0), z - 5.0);
    vec3 b = vec3(p.x, p.y + 0.25, z - 3.7) / vec3(0.85, 1.5, 0.60);       // the avatar, 3.7 blocks before the camera: he keeps his colours
    float who = exp(-dot(b, b)), lamp = exp(-dot(p, p) / 20.0) * exp(-0.36 * t) * (1.0 - smoothstep(5.0, 8.0, t)) * (1.0 - 0.7 * who), y = rlk_luma(col);
    vec3 tone = mix(vec3(1.26, 0.88, 1.12), vec3(0.98, 0.66, 0.92), smoothstep(1.0, 6.0, t));
    col = mix(col, y * tone, clamp(lamp * 1.2, 0.0, 0.75));
    col += (y * vec3(0.72, 0.36, 0.60) + vec3(0.065, 0.018, 0.050)) * lamp;
    // the blow: three ticks in which the field round it is overexposed (the red one turns to pink as well) and white is white
    float hit = 1.0 - smoothstep(1.8, 4.4, t), far2 = exp(-dot(p, p) / 90.0) * (1.0 - who);
    vec3 ex = mix(col, vec3(max(col.r, max(col.g, col.b))), 0.45);
    col = mix(col, vec3(1.0, 0.92, 0.99) * (1.0 - exp(-pow(3.2 * ex, vec3(1.35)))), 0.80 * hit * far2);
    float cap = mix(0.82, 0.93, hit);
    fragColor = vec4(min(col, cap) + (1.0 - cap) * (1.0 - exp(-max(col - cap, 0.0) / 0.25)), 1.0);
}
