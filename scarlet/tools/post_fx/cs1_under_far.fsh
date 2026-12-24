// Before rlk:cs1_under: the field behind her, melted, in a small picture of its own (cs1_close_far with a shorter reach: the lens is a block from her
// face, and the main pass enlarges the picture 2.2 times).
const float SHARP = 1.5, FAR = 6.0;         // sharp up to here (blocks), the full blur from there on (as in cs1_under)
const float RADIUS = 0.0095;                // the largest disc, of the picture's height
const int N = 16;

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
        float f = smoothstep(0.0, 0.5, coc(uv) / max(c0, 0.4));     // the near figure does not bleed into the field
        c += s * f; w += f;
    }
    fragColor = vec4(c / w, 1.0);
}
