// 「and you」 (c 847 .. 934): the first quiet picture. A little warmth lies in what is light, as before a sunrise, most of it low over the water; nothing else is changed
void main() {
    vec3 c = texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb;
    float l = rlk_luma(c), z = 0.05 / max(texelFetch(DepthSampler, ivec2(gl_FragCoord.xy), 0).r, 1.0e-6), far = smoothstep(20.0, 60.0, z);
    c *= mix(vec3(1.035, 1.0, 0.945), vec3(1.075, 0.985, 0.955), smoothstep(0.30, 0.75, l));
    c = mix(c, vec3(l) * vec3(1.30, 0.99, 0.86), far * 0.34 * smoothstep(0.42, 0.78, l));
    fragColor = vec4(c, 1.0);
}
