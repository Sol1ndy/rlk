// The light that spills over (a small picture): what is brighter than the night's middle tones; alpha = how much of this spot is right before the lens.
void main() {
    vec3 s = vec3(0.0);
    float near = 0.0, sum = 0.0;
    for (int i = 0; i < 12; i++) {
        float a = float(i) * 2.39996 + 0.7, r = sqrt((float(i) + 0.5) / 12.0);
        vec2 uv = texCoord + vec2(cos(a), sin(a) * OutSize.x / OutSize.y) * r * 0.011;
        vec3 c = texture(NightSampler, uv).rgb;
        float w = smoothstep(0.62, 0.94, rlk_luma(c));
        s += c * w;
        sum += 1.0;
        near += step(0.05 / 1.45, texture(DepthSampler, uv).r);
    }
    fragColor = vec4(s / sum, near / sum);
}
