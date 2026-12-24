// ... spread out, and the spots before the lens widened by the blur they will get
void main() {
    vec4 s = texture(Glow1Sampler, texCoord);
    float near = s.a;
    for (int i = 0; i < 16; i++) {
        float a = float(i) * 2.39996, r = sqrt((float(i) + 0.5) / 16.0);
        vec4 c = texture(Glow1Sampler, texCoord + vec2(cos(a), sin(a) * OutSize.x / OutSize.y) * r * 0.024);
        s.rgb += c.rgb;
        near = max(near, c.a * step(r, 0.62));
    }
    fragColor = vec4(s.rgb / 17.0, near);
}
