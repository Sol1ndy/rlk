// The lens of the scenes: what stands behind the one in focus is out of focus, in every shot by the same law (coc, tools/post_fx/lens.py).
void main() {
    fragColor = vec4(mix(texture(InSampler, texCoord).rgb, texture(FarSampler, texCoord).rgb, smoothstep(0.02, 0.35, coc(texCoord))), 1.0);
}
