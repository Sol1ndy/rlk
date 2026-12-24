// The one cut (`last` 97 .. 103): a white tick in which the two are only just seen, then, held still up to the cut of the picture, a printed ink picture: what is near is black, all
// the rest one flat crimson; only his blade of light and the crescent of the cut are white. Reads: at most 15.
#define NEAR 6.5             // blocks: what is nearer is ink
const vec3 INK = vec3(0.012, 0.0, 0.010), RED = vec3(0.755, 0.050, 0.150);
//@use last_lit

float dist(vec2 p) { return 0.05 / max(texture(DepthSampler, p).r, 1e-5); }
// a card of his light: blue-white, or wholly white; close to one (g, from the blurred picture) its pale heart and its softer half count too
float lit(vec3 c, float g) {
    float w = min(c.r, min(c.g, c.b));
    return max(max(blue(c), smoothstep(0.965, 0.985, w)), g * max(smoothstep(0.03, 0.09, c.b - c.r) * smoothstep(0.50, 0.62, c.b), smoothstep(0.78, 0.88, w) * step(c.r, c.b + 0.01)));
}

void main() {
    float t = rlk_t(), px = OutSize.y / 1080.0, z = dist(texCoord), r = length((texCoord - 0.5) * vec2(OutSize.x / OutSize.y, 1.0));
    vec2 one = 1.0 / OutSize;
    vec3 c = texture(InSampler, texCoord).rgb;
    float by = smoothstep(0.02, 0.10, texture(GlowSampler, texCoord).b), n = step(z, NEAR) * 2.0, w = lit(c, by) * 2.0;
    for (int i = 0; i < 4; i++) n += step(dist(texCoord + one * vec2(i < 2 ? float(i * 2 - 1) : 0.0, i < 2 ? 0.0 : float(i * 2 - 5))), NEAR);
    for (int i = 0; i < 8; i++) { float a = (float(i) + 0.5) * 0.7854; w += lit(texture(InSampler, texCoord + one * vec2(cos(a), sin(a)) * 3.2 * px).rgb, by); }
    n = smoothstep(0.15, 0.85, n / 6.0); w /= 10.0;
    vec3 far = RED * (1.0 - 0.10 * smoothstep(0.55, 1.05, r)), near = INK;
    float cold = smoothstep(0.0, 0.14, w) * 0.6;
    if (t < 1.0) {           // the white tick: the two only just seen
        far = vec3(1.0); cold = 0.0;
        near = mix(vec3(1.0), mix(vec3(0.70, 0.71, 0.93), vec3(0.90, 0.91, 1.0), rlk_luma(c)), smoothstep(0.6, 1.6, z) * (1.0 - smoothstep(4.2, NEAR, z)));
    }
    fragColor = vec4(mix(mix(mix(far, near, n), vec3(0.42, 0.52, 0.95), cold), vec3(1.0), smoothstep(0.16, 0.30, w)), 1.0);
}
