// The picture tears for ten ticks, as on a bad line: seven pictures that stand still for a moment each, no flow between them. Most of it stays whole; two or three bands, no two of
// one height, hang beside their place with ragged lines, and a few thin strips come from elsewhere. From 4.5 to 6.5 it hangs: the picture of that moment, pushed aside and grey.
// From 10 on it is as it is.
const float STEP[7] = float[](0.0, 1.0, 2.5, 4.5, 6.5, 7.5, 8.75), MUCH[7] = float[](1.0, 0.8, 0.45, 0.30, 1.0, 0.45, 0.6);
const float SEED[7] = float[](63.0, 48.0, 66.0, 19.0, 54.0, 42.0, 59.0);        // chosen for where the bands fall: a tenth to a third of the picture, never twice in one place

// the band of the uneven grid s that the height y lies in (n of them)
float band(float y, float n, float s) { float i = floor(y * n); return y * n - i < 0.9 * rlk_hash(vec2(i, s)) ? i - 1.0 : i; }

void main() {
    float t = rlk_t();
    if (t >= 10.0) { fragColor = vec4(texelFetch(InSampler, ivec2(gl_FragCoord.xy), 0).rgb, 1.0); return; }
    int k = 0; for (int i = 1; i < 7; i++) if (t >= STEP[i]) k = i;
    float s = SEED[k], row = floor(texCoord.y * 150.0), b = band(texCoord.y, 9.0, s), way = rlk_hash(vec2(b, s + 5.0)) - 0.5;
    float on = step(1.0 - 0.32 * MUCH[k], rlk_hash(vec2(b * 7.0, s + 31.0))), rag = rlk_hash(vec2(row, s)) - 0.5;
    vec2 uv = texCoord; float dx = on * (sign(way) * 0.030 + way * 0.17 + 0.045 * rag * step(0.60, rlk_hash(vec2(row, s + 9.0))));
    // thin strips from elsewhere: some lines high, not across the whole picture
    float c = band(texCoord.y, 46.0, s + 70.0), at = rlk_hash(vec2(c, s + 1.0)) * 1.3 - 0.3, wide = 0.12 + 0.45 * rlk_hash(vec2(c, s + 2.0));
    float strip = step(1.0 - 0.13 * MUCH[k], rlk_hash(vec2(c * 3.0, s + 3.0))) * step(at, uv.x) * step(uv.x, at + wide);
    uv += strip * vec2(0.24 * (rlk_hash(vec2(c, s + 4.0)) - 0.5), 0.12 * (rlk_hash(vec2(c, s + 6.0)) - 0.5)); on = max(on, strip);
    if (k == 3) { uv.y += 0.016; dx += 0.024; }
    uv = fract(uv + vec2(dx, 0.0)); vec2 e = vec2(0.0028 * on, 0.0); vec3 col;
    if (k == 3) col = vec3(texture(HeldSampler, uv + e).r, texture(HeldSampler, uv).g, texture(HeldSampler, uv - e).b);
    else col = vec3(texture(InSampler, uv + e).r, texture(InSampler, uv).g, texture(InSampler, uv - e).b);
    // what is torn loses half of its colour and crackles: short dashes, in clusters, not in every line. The whole picture jumps a little in brightness
    float l = rlk_luma(col), x = floor(texCoord.x * 260.0 + rag * 40.0), crackle = on * step(0.45, rlk_hash(vec2(row, s + 17.0))) * smoothstep(0.35, 0.70, rlk_noise(vec2(texCoord.x * 5.0 + s, row * 0.31)));
    col = mix(col, vec3(l), k == 3 ? 0.65 : 0.45 * on) * (k == 3 ? 0.80 : k == 1 ? 0.88 : 1.0);
    col += (rlk_hash(vec2(x, row + s * 7.0)) - 0.45) * (0.50 * crackle + (k == 3 ? 0.05 : 0.0)) * (0.30 + l);
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
