// The lens of the scenes, first pass: the picture in a third of its size, each spot the mean of what is out of focus in it; alpha = how far out of focus.
void main() {
    vec4 s = vec4(0.0);
    float n = 1e-4;
    vec2 px = 0.25 / OutSize;
    for (int i = 0; i < 4; i++) {
        vec2 uv = texCoord + px * vec2(i % 2 == 0 ? -1.0 : 1.0, i < 2 ? -1.0 : 1.0);
        float c = coc(uv), w = c + 1e-4;
        s += vec4(texture(InSampler, uv).rgb * w, c);
        n += w;
    }
    fragColor = vec4(s.rgb / n, s.a * 0.25);
}
