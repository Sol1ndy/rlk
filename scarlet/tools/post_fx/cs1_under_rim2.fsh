// ... and up and down (see cs1_under_rim)
const float SIGMA = 0.018;
const int N = 7;

void main() {
    float s = 0.0, w = 0.0;
    for (int i = -N; i <= N; i++) {
        float q = float(i) / float(N) * 2.1, g = exp(-0.5 * q * q);
        s += g * texture(Rim1Sampler, clamp(texCoord + vec2(0.0, SIGMA * q), 0.002, 0.998)).r;
        w += g;
    }
    fragColor = vec4(vec3(s / w), 1.0);
}
