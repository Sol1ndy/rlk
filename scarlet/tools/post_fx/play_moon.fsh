// The night of the entrance scene (cs0.fsh) as it is played in: the same colours, the spilling light, the darker corners; nothing blurs right before the lens.
#ifndef HOW
#define HOW 1.0                      // how much of it lies on the picture
#endif
void main() {
    vec3 c = texture(NightSampler, texCoord).rgb;
    c = rlk_screen(c, texture(GlowSampler, texCoord).rgb * (0.90 - 0.55 * rlk_luma(c)));
    c *= 1.0 - 0.42 * smoothstep(0.32, 0.74, length((texCoord - 0.5) * vec2(1.0, 0.92)));
    c += (rlk_hash(texCoord * OutSize) - 0.5) / 255.0;
    fragColor = vec4(mix(texture(InSampler, texCoord).rgb, c, HOW), 1.0);
}
