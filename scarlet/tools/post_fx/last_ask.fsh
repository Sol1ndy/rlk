// The question (`last` 80 .. 84): for four ticks the picture is paper. What is near is ink, all the rest flat white, and one magenta line goes from her hand
// through the two of them and out of the picture. Whether she has hit him the picture does not say: his body hides where the line ends. Reads: at most 14.
#define NEAR 6.5             // blocks: what is nearer is ink
const vec3 INK = vec3(0.012, 0.0, 0.010), PAPER = vec3(0.930, 0.915, 0.940), LINE = vec3(0.878, 0.047, 0.478);

float dist(vec2 p) { return 0.05 / max(texture(DepthSampler, p).r, 1e-5); }
// the line: the only magenta thing within 3.5 blocks
float line(vec2 p) {
    vec3 c = texture(InSampler, p).rgb;
    return step(dist(p), 3.5) * smoothstep(0.30, 0.40, c.r - c.g) * smoothstep(0.28, 0.38, c.b) * smoothstep(0.52, 0.62, c.r) * (1.0 - smoothstep(0.34, 0.44, c.g));
}

void main() {
    vec2 one = 1.0 / OutSize; float px = OutSize.y / 1080.0, r = length((texCoord - 0.5) * vec2(OutSize.x / OutSize.y, 1.0));
    float n = step(dist(texCoord), NEAR) * 2.0, w = line(texCoord) * 2.0;
    for (int i = 0; i < 4; i++) {
        vec2 d = vec2(i < 2 ? float(i * 2 - 1) : 0.0, i < 2 ? 0.0 : float(i * 2 - 5));
        n += step(dist(texCoord + one * d), NEAR); w += line(texCoord + one * d * 1.4 * px);
    }
    n = smoothstep(0.15, 0.85, n / 6.0); w = smoothstep(0.10, 0.55, w / 6.0);
    fragColor = vec4(mix(mix(PAPER * (1.0 - 0.06 * smoothstep(0.55, 1.05, r)), INK, n), LINE, w), 1.0);
}
