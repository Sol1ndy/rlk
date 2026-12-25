// Before rlk:cs1_under: where the brim of her hat is in the enlarged picture (1 = brim), spread sideways; cs1_under_rim2 spreads it up and down. The middle
// between the two is a smooth line along the brim's edge, whose own picture ends in steps.
// The brim is a flat disc close to the lens: 0.05 / z grows evenly down the picture, from 0.9 to 1.5 times its value near the top; the sleeve before
// her mouth (tick 535-580) has the same colour in places and lies farther away. The spread is wider to the sides: the edge lies almost level.
const float ZOOM = 2.2, SIGMA = 0.048;      // of the picture's height
const int N = 12;

vec2 lens(vec2 p) { return 0.5 + (p - 0.5) / ZOOM; }

float brim(vec2 p, float ref) {
    vec3 c = texture(InSampler, lens(p)).rgb;
    float y = 1.0 - p.y;
    return smoothstep(0.008, 0.026, c.b - c.r) * smoothstep(0.54, 0.66, rlk_luma(c)) * step(ref * (0.74 + 0.85 * y), texture(DepthSampler, lens(p)).r)
         * (1.0 - smoothstep(0.54, 0.60, y));
}

void main() {
    float ref = max(texture(DepthSampler, lens(vec2(0.40, 0.92))).r, texture(DepthSampler, lens(vec2(0.62, 0.92))).r), s = 0.0, w = 0.0;
    float dx = 2.1 * SIGMA / float(N) * OutSize.y / OutSize.x;
    for (int i = -N; i <= N; i++) {
        float q = float(i) / float(N) * 2.1, g = exp(-0.5 * q * q);
        s += g * brim(clamp(texCoord + vec2(dx * float(i), 0.0), 0.002, 0.998), max(ref, 0.03));
        w += g;
    }
    fragColor = vec4(vec3(s / w), 1.0);
}
