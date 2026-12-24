// The light his blade spills into the air (last_ink), a small picture, first half: across.
//@use last_lit
void main() {
    float s = 0.0, w = 0.0;
    if (rlk_t() < 1.0) { fragColor = vec4(0.0); return; }
    for (int i = -12; i <= 12; i++) {
        float x = float(i) / 12.0, k = exp(-7.0 * x * x);
        for (int j = 0; j < 2; j++) { s += blue(texture(InSampler, texCoord + vec2(x * 0.085 * InSize.y / InSize.x, (float(j) - 0.5) / 360.0)).rgb) * k; w += k; }
    }
    fragColor = vec4(0.0, 0.0, s / w, 1.0);
}
