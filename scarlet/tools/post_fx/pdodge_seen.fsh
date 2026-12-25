// Her body in the picture, small and soft (red), and when it was last seen at this place: (age of the effect + 8) / 40 (green; 0 = never). Only near her middle:
// the blade and her hands go so far from one frame to the next that what they leave would be a row of blades
void main() {
    if (rlk_t() > 15.0) { fragColor = vec4(0.0); return; }              // no haze any more
    vec2 e = 0.25 / OutSize;
    float m = 0.0;
    for (int i = 0; i < 4; i++) {
        vec2 uv = texCoord + e * vec2(i < 2 ? 1.0 : -1.0, i % 2 == 0 ? 1.0 : -1.0);
        m += 0.25 * rlk_her(texture(InSampler, uv).a, texture(DepthSampler, uv).r);
    }
    float old = texelFetch(OldSampler, ivec2(gl_FragCoord.xy), 0).g, t = rlk_t();
    if (old * 40.0 - 8.0 > t + 0.6) old = 0.0;                          // of the effect before this one
    vec4 at = texelFetch(AtSampler, ivec2(0, 0), 0);
    float far = length((texCoord - at.xy) * vec2(InSize.x / InSize.y, 1.0)) / clamp(at.w - at.z, 0.30, 0.80);
    fragColor = vec4(m, m > 0.4 && far < 0.55 ? (t + 8.0) / 40.0 : old, 0.0, 1.0);
}
