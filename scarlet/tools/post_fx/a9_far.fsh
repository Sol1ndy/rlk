// The golden burst has struck a spot the player has left: only the magenta corners of a9_burst.fsh, weaker. Gone at tick 12.
const vec3 MAG = vec3(0.530, 0.094, 0.388);

void main() {
    float t = rlk_t();
    vec3 col = texture(InSampler, texCoord).rgb;
    vec2 e = 1.0 - abs(texCoord - 0.5) * 2.0;
    float rag = rlk_noise(texCoord * vec2(5.0, 3.0) + 7.3) * 0.65 + rlk_noise(texCoord * vec2(17.0, 9.0)) * 0.35;
    float f = 0.75 * (1.0 - smoothstep(0.06, 0.92, e.x * 1.55 + e.y * 0.95 + 0.34 * (rag - 0.5))) * smoothstep(0.0, 1.0, t + 0.3) * (1.0 - smoothstep(9.6, 11.6, t));
    fragColor = vec4(col * (1.0 - 0.86 * f) + MAG * f * (0.72 + 0.75 * rlk_luma(col)), 1.0);
}
