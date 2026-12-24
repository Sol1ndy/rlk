// ... second half: upright
void main() {
    float s = 0.0, w = 0.0;
    for (int i = -12; i <= 12; i++) { float x = float(i) / 12.0, k = exp(-7.0 * x * x); s += texture(HalfSampler, texCoord + vec2(0.0, x * 0.085)).b * k; w += k; }
    fragColor = vec4(0.0, 0.0, s / w, 1.0);
}
