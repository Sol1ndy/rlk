// The eyelids, second pass: eyes that cannot focus yet. Every spot opens into a disc that shrinks as they wake.
void main() {
    float r0 = 0.013 * dim(rlk_t()); vec3 s = vec3(0.0); vec2 k = vec2(InSize.y / InSize.x, 1.0) * r0;
    for (int i = 0; i < 28; i++) { float a = float(i) * 2.3999632; s += texture(SmallSampler, texCoord + k * sqrt((float(i) + 0.5) / 28.0) * vec2(cos(a), sin(a))).rgb; }
    fragColor = vec4(s / 28.0, 1.0);
}
