// A perfect parry: while the world stands still (ticks 0-5) the picture rushes away from the point of contact - sharp in the middle, long streaks at
// the edges - and the clash throws orange light on what stands near it; from tick 5 on it lets go and is gone at 8.
const vec2 C = vec2(0.5, 0.53);          // where the blades meet in the picture of the follow camera
const float LEN = 0.034;                 // length of the streaks half a picture away, in picture widths
const int N = 18;

float depthAt(vec2 uv) { return 0.05 / max(texture(DepthSampler, uv).r, 1.0e-4); }

// 1 on a card of light (the star, the bar, the sparks, the lightning): it faces the camera, so the depth beside it is the very same, up and down and left and right
float cardAt(vec2 uv) {
    float e = max(1.0 / OutSize.y, 1.0 / 720.0), a = texture(DepthSampler, uv).r;
    vec2 x = vec2(e * OutSize.y / OutSize.x, 0.0), y = vec2(0.0, e);
    float h = min(abs(texture(DepthSampler, uv + x).r - a), abs(texture(DepthSampler, uv - x).r - a));
    float v = min(abs(texture(DepthSampler, uv + y).r - a), abs(texture(DepthSampler, uv - y).r - a));
    return a > 1.0e-3 ? 1.0 - smoothstep(1.2e-5, 4.0e-5, max(h, v) / a) : 0.0;
}

void main() {
    float t = rlk_t();
    float k = 1.0 - smoothstep(4.6, 8.0, t);
    if (k <= 0.0) { fragColor = vec4(texture(InSampler, texCoord).rgb, 1.0); return; }
    float asp = OutSize.y / OutSize.x;
    vec2 d = texCoord - C;
    float r = max(length(d * vec2(1.0, asp)), 1.0e-4);
    float jolt = 0.0085 * cos(t * 2.9) * exp(-t * 0.42);
    vec2 uv = C + d / (1.0 + 0.026 * k * (1.0 - exp(-t * 2.5) * 0.5)) + vec2(0.0, jolt);
    float m = LEN * k * clamp((r - 0.11) / 0.39, 0.0, 1.35);
    float j = rlk_hash(gl_FragCoord.xy);
    vec3 sum = vec3(0.0), top = vec3(0.0);
    for (int i = 0; i < N; i++) {
        vec3 c = texture(InSampler, clamp(uv + d / r * m * ((float(i) + j) / float(N) - 0.62), 0.001, 0.999)).rgb;
        sum += c; top = max(top, c);
    }
    vec3 col = mix(sum / float(N), top, 0.22 * smoothstep(0.16, 0.5, r));       // bright grains draw lines of light

    // the light of the clash: a lamp a little beyond the body the camera follows. That body is seen from its dark side, what is bright already (the
    // star, her white coat) gets little more: nothing burns out
    float z0 = clamp(min(depthAt(vec2(0.5, 0.46)), min(depthAt(vec2(0.485, 0.40)), depthAt(vec2(0.515, 0.36)))), 2.0, 7.0) + 0.8;
    float z = depthAt(uv);
    vec3 p = vec3((uv.x - C.x) * 2.0 / asp, (uv.y - C.y + 0.09) * 2.0, 0.0) * min(z, 40.0);
    p.z = (z - z0) * (z > z0 ? 0.55 : 1.0);
    float lamp = (exp(-dot(p, p) / 8.5) + 0.40 * exp(-dot(p, p) / 30.0)) * mix(0.3, 1.0, smoothstep(0.0, 0.27, uv.y));
    float y = rlk_luma(col);
    float body = (1.0 - smoothstep(0.11, 0.20, abs(uv.x - 0.5))) * smoothstep(0.13, 0.20, uv.y);
    lamp *= mix(1.0, mix(0.16, 1.0, smoothstep(-1.1, 0.4, z - z0)), body) * (1.0 - 0.45 * smoothstep(0.55, 0.95, y)) * k * (0.86 + 0.14 * cos(t * 4.1)) * exp(-0.07 * t)
        * (1.0 - 0.72 * smoothstep(4.0, 5.8, t)) ;                              // low when the lightning comes: its own glow is enough
    // a card of light keeps its own colour; only its faint rim before the lit ground is lit with the ground
    lamp *= 1.0 - 0.85 * cardAt(uv) * mix(smoothstep(0.58, 0.84, y), 1.0, smoothstep(0.38, 0.52, uv.y));
    col = mix(col, (0.30 * col + 0.70 * y) * vec3(1.42, 0.90, 0.46), clamp(lamp * 1.15, 0.0, 0.85));     // cold silver turns to amber
    col += (y * vec3(1.02, 0.44, 0.10) + vec3(0.085, 0.034, 0.005)) * lamp;
    vec3 over = max(col - 0.80, 0.0);                                           // a soft shoulder keeps the drawing in the bright reeds
    col = min(col, 0.80) + 0.20 * (1.0 - exp(-over / 0.30));
    fragColor = vec4(col, 1.0);
}
