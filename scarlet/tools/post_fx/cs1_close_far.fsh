// Before rlk:cs1_close: the field behind the near figure, melted, in a small picture of its own; the lights in it open into discs.
const float SHARP = 4.6, FAR = 17.0;        // sharp up to here (blocks), the full blur from there on (as in cs1_close)
const float RADIUS = 0.0125;                // the largest disc, of the picture's height
const int N = 14;

float coc(vec2 uv) { return smoothstep(SHARP, FAR, 0.05 / max(texture(DepthSampler, uv).r, 1e-5)); }

void main() {
    float c0 = coc(texCoord), w = c0 > 0.02 ? 1.0 : 0.01;
    vec3 c = texture(InSampler, texCoord).rgb * w;
    vec2 k = vec2(InSize.y / InSize.x, 1.0) * RADIUS * max(c0, 0.5);
    float a = 6.2831853 * fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))));
    for (int i = 0; i < N; i++) {
        a += 2.3999632;
        vec2 uv = texCoord + k * sqrt((float(i) + 0.5) / float(N)) * vec2(cos(a), sin(a));
        vec3 s = texture(InSampler, uv).rgb;
        float y = rlk_luma(s), f = smoothstep(0.0, 0.5, coc(uv) / max(c0, 0.4)) * (1.0 + 5.0 * y * y * y);     // the near figure does not bleed into the field
        c += s * f; w += f;
    }
    fragColor = vec4(c / w, 1.0);
}
