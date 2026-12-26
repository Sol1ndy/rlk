// The eyelids, first pass: the picture in half of its size.
void main() {
    vec2 px = 0.5 / OutSize; vec3 s = vec3(0.0);
    for (int i = 0; i < 4; i++) s += texture(InSampler, texCoord + px * vec2(i % 2 == 0 ? -0.5 : 0.5, i < 2 ? -0.5 : 0.5)).rgb;
    fragColor = vec4(s * 0.25, 1.0);
}
