// 「the will」 (c 722 .. 847): the world turns over round her, half a turn with weight, and she alone stays as she is. What was the mirror in the water is above then, the sky lies below; the other two
// hang from the water, head down. No corner of the picture is empty: what lies beyond its edges is painted anew. She floats in the middle of the picture, so it turns round her
#define C5_TURN
//@use c5_water_
float gone, ang;
vec2 c5_round(vec2 p, float a) { return vec2(p.x * cos(a) + p.y * sin(a), -p.x * sin(a) + p.y * cos(a)); }
vec2 c5_turn(vec2 p) { return c5_round(p, -ang); }
vec3 c5_sky(vec3 d, bool mirrored) {
    float veil;
    vec3 c = op_air(SheetSampler, ivec2(0), d, GameTime * OP_DAY, veil);
    return c + c5_stars(d, 0.004 * gone, 0.0, c5_px * (mirrored ? 1.3 : 1.0)) * (1.0 - veil) * smoothstep(0.02, 0.24, d.y) * (mirrored ? 1.0 : 1.25);
}
bool her(vec2 uv, float high, float z) { return c5_thing(uv, high) && abs(c5_far(uv) - z) < 1.8; }
void main() {
    gone = rlk_t();
    // it hangs a moment, falls over, and swings a little beyond before it rests
    float u = clamp((gone - 10.0) / 72.0, 0.0, 1.0);
    ang = 3.14159265 * (u * u * u * (u * (u * 6.0 - 15.0) + 10.0));
    ang += 0.030 * sin(3.14159265 * clamp((gone - 78.0) / 14.0, 0.0, 1.0)) * smoothstep(74.0, 80.0, gone);
    vec3 eye = vec3(0.0, EYE_Y, WAY(gone));
    c5_see(eye.y);
    vec2 p = c5_at(texCoord), q = c5_round(p, ang), uv = c5_uv(q);
    vec3 c;
    if (her(texCoord, eye.y, eye.z)) c = texture(InSampler, texCoord).rgb;
    else if (c5_thing(uv, eye.y) && !her(uv, eye.y, eye.z)) c = texture(InSampler, uv).rgb;
    else {
        vec3 d = normalize(c5_way(q));
        vec2 men[3] = vec2[3](-eye.xz, MAN - eye.xz, HER - eye.xz);
        float still = smoothstep(12.0, 80.0, gone);
        c = d.y > 0.0 ? c5_sky(d, false) : c5_water(d, eye, GameTime * OP_DAY, 1.0 - 0.86 * still, 0.80 * still, men, 1.0);
        c += (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0;
    }
    fragColor = vec4(c, 1.0);
}
