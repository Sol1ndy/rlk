// The picture behind the petal, out of focus (cs1_petal), first half: across. u = ticks before the cut (see cs1_petal.fsh). The places are shaken a little:
// even steps over the pixels of the blocks would weave a pattern.
const float T0 = 46.0;

void main() {
    float bl = smoothstep(-33.5, -26.5, min(rlk_t(), T0) - T0) * 0.085 * InSize.y / InSize.x, w = 0.0, j = rlk_hash(floor(gl_FragCoord.xy)) - 0.5; vec3 c = vec3(0.0);
    for (int i = -24; i <= 24; i++) { float x = (float(i) + j) / 24.0, k = exp(-2.2 * x * x); c += k * min(texture(InSampler, vec2(clamp(texCoord.x + x * bl, 0.002, 0.998), texCoord.y)).rgb, 0.92); w += k; }
    fragColor = vec4(c / w, 1.0);
}
