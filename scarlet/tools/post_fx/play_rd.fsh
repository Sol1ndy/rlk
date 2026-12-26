// The colours of 일심정토, in play and in its scenes: nearly the picture itself. Its blue-green stays; only what is dark leans to a deep blue, and the corners are quieter.
void main() {
    vec3 c = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb; float l = rlk_luma(c);
    c = mix(c, vec3(l) * vec3(0.55, 0.78, 1.50) + vec3(0.004, 0.006, 0.016), 0.15 * (1.0 - smoothstep(0.02, 0.42, l)));
    c *= 1.0 - 0.30 * smoothstep(0.34, 0.76, length((texCoord - 0.5) * vec2(1.0, 0.92)));
    fragColor = vec4(c + (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0, 1.0);
}
