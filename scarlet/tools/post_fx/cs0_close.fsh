// The close shots of the entrance scene: as cs0, but she herself is near: only what is nearer than 0.4 blocks blurs, and all that lies more than 2.6 away
void main() {
    vec3 c = texture(NightSampler, texCoord).rgb;
    vec4 glow = texture(GlowSampler, texCoord);
    float d = texture(DepthSampler, texCoord).r;
    c = mix(c, texture(SoftSampler, texCoord).rgb, smoothstep(0.05 / 2.6, 0.05 / 4.2, d));
    // moonlight on the figure before the lens: its dark sides come up, its white cloth stays as it is
    c = mix(c, pow(c, vec3(0.66, 0.64, 0.64)), smoothstep(0.05 / 3.0, 0.05 / 1.9, d) * (1.0 - smoothstep(0.05 / 0.42, 0.05 / 0.30, d)));
    // things right before the lens are out of focus (and run over what stands behind them)
    if (glow.a > 0.004) {
        vec3 s = vec3(0.0);
        float own = 0.0, sum = 0.0001;
        float turn = rlk_hash(floor(texCoord * OutSize)) * 1.2;
        for (int i = 0; i < 14; i++) {
            float a = float(i) * 2.39996 + turn, r = sqrt((float(i) + 0.5) / 14.0);
            vec2 uv = texCoord + vec2(cos(a), sin(a) * OutSize.x / OutSize.y) * r * 0.0085;
            float w = smoothstep(0.05 / 0.42, 0.05 / 0.30, texture(DepthSampler, uv).r);
            s += texture(NightSampler, uv).rgb * w;
            sum += w;
        }
        c = mix(c, s / sum, clamp(sum / 14.0 * 1.25, 0.0, 1.0));
    }
    c = rlk_screen(c, glow.rgb * (0.90 - 0.55 * rlk_luma(c)));
    vec2 q = (texCoord - 0.5) * vec2(1.0, 0.92);
    c *= 1.0 - 0.42 * smoothstep(0.32, 0.74, length(q));
    fragColor = vec4(c + (rlk_hash(texCoord * OutSize) - 0.5) / 255.0, 1.0);
}
