// The skill screen's ink (rlk, tools/build_skill_room.py writes this file; used by core/text.fsh: tools/build_player_hud.py). The cards of the skills'
// effects are made of light: white and hot for the night of the arena. On the white wall of the stage light cannot be seen, so there it is drawn as ink of
// the same shape: the hotter the light, the deeper the ink. Where the light is broad, its middle stays clear: polished steel (베타), a pale glow (버스트).
#ifndef RLK_SHOW_INK_GLSL
#define RLK_SHOW_INK_GLSL

// how far inside a broad white shape a place of the card lies (0 .. 1): the light four texels around it. A ring and a long slash are made of pieces that end at
// the edge of their picture, which fills a whole page: beyond that edge the next card goes on, so the light at the edge counts there
float rlk_ink_core(sampler2D page, vec2 uv) {
    vec2 e = 1.0 / vec2(textureSize(page, 0));
    float sum = 0.0;
    for (int i = 0; i < 8; i++) {
        vec4 t = texture(page, clamp(uv + 4.0 * e * vec2(cos(0.7853982 * float(i)), sin(0.7853982 * float(i))), 0.5 * e, 1.0 - 0.5 * e));
        sum += t.a * min(t.r, min(t.g, t.b));
    }
    return smoothstep(0.70, 0.97, sum / 8.0);
}

// c: the card's own colour here. core: rlk_ink_core. card: the place in the picture (x and y in half heights, times w; w) and what is shown (show.glsl: 1 .. 2 =
// 베타, 3 .. 4 = 버스트, the fraction = how much of the stage is there). low: where it ends above the words (half heights)
vec4 rlk_ink(vec4 c, float core, vec4 card, float low) {
    bool red = card.w > 2.5;
    float there = clamp(card.w - (red ? 3.0 : 1.0), 0.0, 1.0);
    float heat = min(c.r, min(c.g, c.b)) * smoothstep(0.0, 0.60, c.a);
    vec3 ink;
    if (red) {
        heat = clamp((heat - 0.05) / 0.95, 0.0, 1.0);
        ink = mix(vec3(0.720, 0.300, 0.315), vec3(0.620, 0.110, 0.145), smoothstep(0.0, 0.40, heat));
        ink = mix(ink, vec3(0.430, 0.035, 0.070), smoothstep(0.35, 0.95, heat));
        ink = mix(ink, vec3(0.972, 0.930, 0.928), 0.95 * core);
    } else {
        heat = clamp((heat - 0.42) / 0.58, 0.0, 1.0);
        ink = mix(vec3(0.520, 0.595, 0.680), vec3(0.345, 0.430, 0.535), smoothstep(0.0, 0.50, heat));
        ink = mix(ink, vec3(0.200, 0.280, 0.385), smoothstep(0.45, 1.0, heat));
        ink = mix(ink, vec3(0.845, 0.890, 0.930), 0.90 * core);
    }
    // it thins out towards the arrows, the marks above and the words below, before it reaches them
    vec2 at = card.xy / card.z;
    float room = (1.0 - smoothstep(0.98, 1.42, abs(at.x))) * (1.0 - smoothstep(0.66, 0.77, at.y)) * smoothstep(low - 0.10, low, at.y);
    // a faint sheet of light is hardly there on the white: what is thin gets thinner, lines stay as they are. The outermost seam is left away altogether: a card
    // hides what is drawn behind it later also where it can hardly be seen itself
    return vec4(ink, (c.a * mix(0.30, 1.0, smoothstep(0.15, 0.75, c.a)) * there * room - 0.10) / 0.90);
}

#endif
