// ... second half: upright
void main() {
    vec3 s = vec3(0.0); float w = 0.0;
    for (int i = -12; i <= 12; i++) { float x = float(i) / 12.0, k = exp(-2.8 * x * x) + 1.6 * exp(-22.0 * x * x); vec3 c = texture(HalfSampler, texCoord + vec2(0.0, x * 0.115)).rgb; s += c * c * k; w += k; }
    fragColor = vec4(sqrt(s / w), 1.0);
}
