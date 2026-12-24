// The colours of CS1 up to the brim: a cooler field, a darker rim (the lens lies under it: lens.py).
const float NEAR = 4.6, FAR = 17.0;         // blocks: the figures' own colours up to here, the field's from there on

void main() {
    float c0 = smoothstep(NEAR, FAR, 0.05 / max(texture(DepthSampler, texCoord).r, 1e-5));
    vec3 c = texture(InSampler, texCoord).rgb;
    vec2 q = (texCoord - 0.5) * vec2(1.0, 0.82);
    c = mix(c, c * vec3(0.80, 0.86, 1.06), 0.55 * c0);
    c *= 1.0 - 0.42 * smoothstep(0.24, 0.62, length(q));
    fragColor = vec4(c, 1.0);
}
