// The lens of the near shots of CS1: whoever stands close is sharp, the field behind melts away (cs1_close_far); a cooler field, a darker rim.
const float SHARP = 4.6, FAR = 17.0;        // blocks

void main() {
    float c0 = smoothstep(SHARP, FAR, 0.05 / max(texture(DepthSampler, texCoord).r, 1e-5));
    vec3 c = mix(texture(InSampler, texCoord).rgb, texture(FarSampler, texCoord).rgb, smoothstep(0.02, 0.35, c0));
    vec2 q = (texCoord - 0.5) * vec2(1.0, 0.82);
    c = mix(c, c * vec3(0.80, 0.86, 1.06), 0.55 * c0);
    c *= 1.0 - 0.42 * smoothstep(0.24, 0.62, length(q));
    fragColor = vec4(c, 1.0);
}
