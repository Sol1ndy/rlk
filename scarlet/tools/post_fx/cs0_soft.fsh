// What lies behind the figure, out of focus (a smaller picture): round spots of light, the figure itself left out so that it does not smear into them
void main() {
    vec3 s = vec3(0.0);
    float sum = 0.0;
    for (int i = 0; i < 26; i++) {
        float a = float(i) * 2.39996 + 0.3, r = sqrt((float(i) + 0.5) / 26.0);
        vec2 uv = texCoord + vec2(cos(a), sin(a) * OutSize.x / OutSize.y) * r * 0.0125;
        vec3 c = texture(NightSampler, uv).rgb;
        float w = (0.35 + 5.0 * pow(rlk_luma(c), 3.0)) * (0.002 + smoothstep(0.05 / 2.6, 0.05 / 4.5, texture(DepthSampler, uv).r));
        s += c * w;
        sum += w;
    }
    fragColor = vec4(s / sum, 1.0);
}
