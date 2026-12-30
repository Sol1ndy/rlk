// 「the time」 (c 442 .. 577): the sky goes on without her, faster and faster: the stars draw threads round the middle of the vortex, the vortex turns, days pass over it as a breath of light, and
// the water, seen that long, lies still as glass. She herself, and everything near, is left as it is.
//@use c5_water_
float gone, days;
float turned(float t) { float u = max(t - 6.0, 0.0); return 0.00016 * u + 1.75 * pow(u / 129.0, 2.4); }      // radians in t ticks
vec3 c5_sky(vec3 d, bool mirrored) {
    float veil, t = GameTime * OP_DAY, th = turned(gone);
    vec3 c = op_air(SheetSampler, ivec2(0), d, t + th * 820.0, veil);
    float pale = 0.5 - 0.5 * cos(days), y = abs(d.y);
    c += pale * (vec3(0.055, 0.105, 0.150) * exp(-y * 2.2) + vec3(0.110, 0.070, 0.085) * exp(-y * 7.0)) * (1.0 - veil);
    float len = th - turned(max(gone - 34.0, 0.0));
    c += c5_stars(d, th, len, c5_px * (mirrored ? 1.8 : 1.0)) * (1.0 - veil) * (1.0 - 0.45 * pale) * smoothstep(0.02, 0.24, d.y) * (mirrored ? 0.8 : 1.25);
    return c;
}
void main() {
    gone = rlk_t();
    vec3 eye = EYE;
    c5_see(eye.y);
    days = 6.2831853 * (0.20 * smoothstep(20.0, 70.0, gone) + 3.6 * pow(clamp((gone - 34.0) / 101.0, 0.0, 1.0), 2.1));
    vec3 c = texture(InSampler, texCoord).rgb;
    if (!c5_thing(texCoord, eye.y)) {
        vec3 d = normalize(c5_way(c5_at(texCoord)));
        vec2 men[3] = vec2[3](-eye.xz, vec2(999.0), vec2(999.0));
        c = d.y > 0.0 ? c5_sky(d, false) : c5_water(d, eye, GameTime * OP_DAY, 1.0 - 0.8 * smoothstep(30.0, 100.0, gone), 0.0, men, 1.0);
        c += (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0;
    }
    fragColor = vec4(c, 1.0);
}
