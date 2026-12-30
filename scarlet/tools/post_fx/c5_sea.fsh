// 「the strength」 (c 577 .. 722): the sea gets up against the sky and the lights go out, from the horizon upwards; then only the lightning shows the three. At the end of the line one stroke, and the place is as it was
#define C5_LIFE
//@use c5_water_
//@use c5_sea_
float c5_life(vec3 d, vec2 k) { return gone > BACK ? 1.0 : 1.0 - smoothstep(-2.0, 2.0, gone - 26.0 - 50.0 * smoothstep(0.0, 0.85, d.y) - 14.0 * k.x); }
vec3 c5_sky(vec3 d, bool mirrored) {
    float veil, t = GameTime * OP_DAY;
    vec3 c = op_air(SheetSampler, ivec2(0), d, t, veil);
    c = mix(c * vec3(0.11, 0.10, 0.19), c, light);
    c += vec3(0.16, 0.13, 0.30) * flash * exp(-3.0 * abs(d.y)) * (0.4 + 0.6 * op_tile(SheetSampler, ivec2(512, 0), 256, vec2(d.z, d.y) * 1.3 + 0.3).r);
    return c + c5_stars(d, 0.0, 0.0, c5_px * (mirrored ? 1.8 : 1.0)) * (1.0 - veil) * smoothstep(0.02, 0.24, d.y) * (mirrored ? 0.8 : 1.25);
}
void main() {
    c5_begin();
    vec3 eye = EYE, c = texture(InSampler, texCoord).rgb;
    c5_see(eye.y);
    float rise = up;
    vec3 d = normalize(c5_way(c5_at(texCoord)));
    if (c5_thing(texCoord, eye.y)) {
        // a figure: dark blue, with the lightning on it; light itself stays light
        float m = max(c.r, max(c.g, c.b)), own = clamp(smoothstep(0.88, 0.98, min(c.r, c.b)) + smoothstep(0.30, 0.45, c.b - c.g) * smoothstep(0.75, 0.95, c.b), 0.0, 1.0);
        own *= step(0.12, eye.y + c5_way(c5_at(texCoord)).y * c5_far(texCoord));      // (foam on the water is no light)
        vec3 n = mix(c * vec3(0.38, 0.37, 0.62) + vec3(0.004, 0.004, 0.014), c, light);
        n += c * vec3(0.95, 0.90, 1.35) * flash * 0.9;
        c = mix(n, c, own);
    } else {
        vec2 men[3] = vec2[3](-eye.xz, MAN - eye.xz, HER - eye.xz);
        vec3 s;
        if (d.y > 0.0) s = c5_sky(d, false);
        else {
            s = c5_water(d, eye, GameTime * OP_DAY, 1.0 + 1.6 * rise, 0.0, men, 1.0);
            s = mix(s * vec3(0.13, 0.13, 0.24), s, light) + vec3(0.20, 0.17, 0.36) * flash * (0.25 + 0.75 * exp(-0.09 * distance(eye.xz + d.xz * eye.y / -d.y, flash_at)));
        }
        vec4 w = texture(DeepSampler, texCoord);
        float way = d.y < 0.0 ? eye.y / -d.y : 1.0e3;
        c = mix(s, w.rgb / max(w.a, 1.0e-3), w.a * smoothstep(9.0, 26.0, way) * smoothstep(0.0, 0.02, rise));
        c += (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0;
    }
    if (gone >= BACK) c = mix(c, vec3(1.0), 0.75 * exp(-0.7 * (gone - BACK)));
    fragColor = vec4(c, 1.0);
}
