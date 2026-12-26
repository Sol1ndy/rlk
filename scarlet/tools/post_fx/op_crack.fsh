// The broken picture (scene a, A5d): the light of the cut stands in it as in broken glass. The web is painted (picture op_web, tools/post_fx/opening.py): rg the way to the nearest crack,
// b how far that is, a how strong the crack is there and how long its light lives. Nothing flies: the pieces only sit a little askew. t = ticks since it was put on:
//    0 ..  3   the white of the cut leaves the picture; the cracks are thick and white
//    3 .. 12   they thin out, white to magenta, and one after the other its light goes out; what stays is the edge of the glass
//   12 .. 24   the last light in them is blue-violet; the picture has sunk to the same colour. It stays so
// The cut itself runs level through all of it at CUT (its height, from the top): above and below it the picture stands shifted, but for the middle, where she stands.
const vec3 HOT = vec3(1.0, 0.96, 1.0), MAGENTA = vec3(0.98, 0.45, 0.90), VIOLET = vec3(0.50, 0.44, 1.0);

void main() {
    float t = rlk_t(), asp = OutSize.x / OutSize.y, px = 1.0 / OutSize.y; vec2 q = vec2(texCoord.x, 1.0 - texCoord.y), p = q * vec2(asp, 1.0);
    vec4 web = texture(WebSampler, q); vec2 v = (web.rg - 0.5) * 0.12; float d = web.b * 0.06; if (d < 0.004) d = length(v);      // the way passes 0 on a crack, but also half way between two of them
    int mark = 255 - int(texelFetch(WebSampler, clamp(ivec2(q * WebSize), ivec2(0), ivec2(WebSize) - 1), 0).a * 255.0 + 0.5); float strong = float(mark >> 4) * 0.125, life = float(mark & 15) * 2.0;
    // thick and white, then thin; a crack whose time is over crumbles away
    float cool = smoothstep(2.5, 10.0, t), late = smoothstep(9.0, 14.0, t), is = step(0.02, strong), left = is * (1.0 - smoothstep(-0.12, 0.12, (t - life) / 4.5 + 0.5 * (rlk_noise(p * 30.0 + 5.0) - 0.5)));
    float w = 0.5 * mix(mix(0.017, 0.0085, smoothstep(0.0, 4.0, t)), 0.0026, smoothstep(3.0, 11.0, t)) * strong * (0.45 + 1.1 * rlk_noise(p * 17.0 + 40.0));
    float line = smoothstep(w + px, max(w - px, 0.0), d) * left, glow = exp(-max(d - w, 0.0) / (0.0024 + 1.5 * w)) * smoothstep(0.058, 0.040, d) * strong * left;
    // the pieces sit askew: along each crack the picture is pulled towards it; along the cut the halves have slid apart
    float y = CUT - q.y, open = mix(1.0, 0.55, cool), near = smoothstep(0.055, 0.0, d) * strong;
    vec2 at = texCoord + vec2(-v.x / asp, v.y) * 0.62 * near * open;
    at.x += sign(y) * 0.0085 * open * smoothstep(0.05, 0.24, abs(q.x - 0.5));
    vec3 c = texture(InSampler, clamp(at, 0.001, 0.999)).rgb;
    // the edge of the glass: lit on the one side, dark on the other
    float bevel = dot(v, vec2(0.50, 0.86)) / (d + 0.0014) * exp(-d / 0.0075) * is * (0.35 + 0.65 * strong); c *= 1.0 - 0.42 * bevel; c += 0.05 * max(-bevel, 0.0) * vec3(0.8, 0.8, 1.0);
    // the colours sink
    float sink = smoothstep(1.0, 12.0, t), l = rlk_luma(c);
    c = mix(c, l * mix(vec3(0.44, 0.35, 0.98), vec3(0.92, 0.86, 1.12), smoothstep(0.25, 0.95, l)) + vec3(0.010, 0.006, 0.028), 0.80 * sink) * (1.0 - 0.14 * sink);
    c *= 1.0 - 0.45 * sink * smoothstep(0.34, 0.76, length((texCoord - 0.5) * vec2(1.0, 0.92)));
    // the cut: it draws in from its ends
    float a = abs(q.x - 0.5) / mix(0.62, 0.10, smoothstep(5.0, 15.0, t)), cw = 0.5 * mix(0.022, 0.0020, smoothstep(0.0, 6.0, t)) * max(0.0, 1.0 - a * a) * (0.55 + 0.9 * rlk_noise(vec2(q.x * 9.0, 3.0))), cd = abs(y);
    float on = (1.0 - smoothstep(9.0, 15.0, t)) * smoothstep(1.0, 0.75, a); line = max(line, smoothstep(cw + px, max(cw - px, 0.0), cd) * on); glow = max(glow, exp(-max(cd - cw, 0.0) / (0.0026 + 1.5 * cw)) * on);
    c = rlk_screen(c, mix(MAGENTA, VIOLET, late) * glow * mix(0.80, mix(0.32, 0.50, late), cool)); c = mix(c, mix(mix(HOT, mix(HOT, MAGENTA, 0.62), cool), vec3(0.80, 0.78, 1.0), late), line);
    // the white that leaves
    float white = 1.0 - smoothstep(0.0, 2.6, t); c = mix(c, HOT, white * white * 0.92);
    fragColor = vec4(c + (rlk_hash(gl_FragCoord.xy) - 0.5) / 255.0, 1.0);
}
