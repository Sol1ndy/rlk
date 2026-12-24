// The outline as light: a bright line on the edge of the body, a glow of its colour outside, a thin rim inside. (The game's own one darkens its colour
// towards the outside: a black line round every body.)
void main() {
    vec4 b = texture(SoftSampler, texCoord);
    if (b.a < 0.012) { fragColor = vec4(0.0); return; }
    float q = (b.a - 0.44) / 0.15, line = exp(-q * q);
    float outside = 0.95 * pow(clamp(b.a * 2.0, 0.0, 1.0), 1.15), inside = 0.80 * (1.0 - smoothstep(0.50, 0.80, b.a));
    fragColor = vec4(mix(b.rgb / b.a, vec3(1.0), 0.34 * line), mix(outside, inside, texture(InSampler, texCoord).a));
}
