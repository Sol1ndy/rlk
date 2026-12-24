// ... second half: upright. From 20 ticks on it is the picture of the last frame before that: the field turns red behind the petal, and nothing of it shows.
const float T0 = 46.0, HOLD = 20.0;

void main() {
    float t = rlk_t(), bl = smoothstep(-33.5, -26.5, min(t, T0) - T0) * 0.085, w = 0.0, j = rlk_hash(floor(gl_FragCoord.xy) + 7.0) - 0.5; vec3 c = vec3(0.0);
    if (t > HOLD) { fragColor = texture(OldSampler, texCoord); return; }
    for (int i = -12; i <= 12; i++) { float x = (float(i) + j) / 12.0, k = exp(-2.2 * x * x); c += k * texture(HalfSampler, vec2(texCoord.x, clamp(texCoord.y + x * bl, 0.002, 0.998))).rgb; w += k; }
    fragColor = vec4(c / w, 1.0);
}
