// The red that comes off her. From every place the way back along the drift to her body, as it is now or was a moment ago: how far that is tells how old the haze is
// here, and the point it left from tells which strand of it this is - so it tears into long strands that begin on her, not into a glow of even width about her.
// Red = the soft haze, green = the strands, blue = the thin bright threads in them, alpha = how light the cloth of the strands is here.
const int N = 12;

// the time of the haze: it bursts out, nearly hangs while the world is slow (ticks 2-9), and runs on
float slow(float t) { return t < 1.5 ? 1.4 * t : t < 9.5 ? 2.1 + 0.16 * (t - 1.5) : 3.38 + 0.9 * (t - 9.5); }

vec2 to, turn, scale;
float t;

// that way back: how much of her there is (x), or was up to three ticks ago (x, with y = how long ago / 3)
vec2 her(float s) {
    vec4 c = textureLod(SeenSampler, texCoord + (to + turn * s) * s * scale, 0.0);
    float ago = c.g > 0.15 ? clamp((t + 8.0 - c.g * 40.0) / 3.0, 0.0, 1.0) : 1.0;
    return c.r > 0.85 * (1.0 - ago) ? vec2(c.r, 0.0) : vec2(0.85 * (1.0 - ago * ago), ago);
}

void main() {
    t = rlk_t();
    if (t > 15.0) { fragColor = vec4(0.0); return; }
    float w = slow(t), asp = InSize.x / InSize.y;
    vec4 at = texelFetch(AtSampler, ivec2(0, 0), 0);
    float size = clamp(at.w - at.z, 0.30, 0.80);                        // her height in the picture
    vec2 q = (texCoord - at.xy) * vec2(asp, 1.0) / size;                // the picture measured in her height, her middle at 0
    fragColor = vec4(0.0);
    float rim = 1.0 - smoothstep(1.00, 1.55, max(abs(q.x), abs(q.y)));
    if (rim <= 0.0) return;
    float a = rlk_noise(q * 1.5 + vec2(4.0, -0.30 * w)), b = rlk_noise(q * 2.7 + vec2(-7.0, 9.0 - 0.5 * w));
    // the way back to her: from the sides inwards (more of it to the right: no pair of wings), from above only a short way (there the enemy stands); it bends
    float side = clamp(q.x * 2.2, -1.0, 1.0);
    to = 0.80 * vec2(-0.55 * side - 0.18 + 0.9 * (a - 0.5), -0.42 - 0.30 * b - 0.10 * abs(side));
    turn = 0.80 * vec2(0.30 * side + 0.8 * (b - 0.5), 0.55 * abs(side) - 0.10 + 0.3 * (a - 0.5));
    scale = size / vec2(asp, 1.0);
    float sum = 0.0, all = 0.0, hit = 2.0, lo = 0.0;
    for (int i = 0; i < N; i++) {
        float s = float(i) / float(N), k = her(s).x;
        sum += k * (1.0 - s); all += 1.0 - s;
        if (hit > 1.0) { if (k > 0.3) hit = s; else lo = s; }
    }
    float dens = sum / all * rim;
    if (hit > 1.0) { fragColor.r = dens; return; }
    if (hit > 0.0) for (int i = 0; i < 5; i++) { float s = 0.5 * (lo + hit); if (her(s).x > 0.3) hit = s; else lo = s; }      // exactly where: the strands are drawn by it
    vec2 now = her(hit + 0.02);
    vec2 from = q + (to + turn * hit) * hit;
    float u = from.x * mix(0.8, 1.9, smoothstep(0.26, 0.46, from.y)) + from.y;     // which strand (finer above her: a raised hand is narrow)
    float len = mix(0.12, 1.00, smoothstep(0.24, 0.86, 0.7 * rlk_noise(vec2(u * 8.0 + 3.0, 0.40 * w)) + 0.3 * rlk_noise(vec2(u * 23.0, 5.0 + 0.40 * w))));    // most hardly leave her
    len *= 1.0 - 0.60 * smoothstep(0.34, 0.58, length(from));           // the end of the blade drags no sheet of red behind it
    float x = hit / len;
    float fine = rlk_noise(vec2(u * 44.0 + 2.0 * a, 1.3 * hit - 0.4 * w)), wide = rlk_noise(vec2(u * 15.0 - 1.5 * b, 2.0 * hit - 0.3 * w));
    float grain = 0.55 * fine + 0.45 * wide;
    // where she was it tears at once: nothing there keeps her outline
    float torn = smoothstep(0.55 * x + 1.10 * now.y, 0.55 * x + 1.10 * now.y + 0.75 - 0.35 * now.y, grain + 0.24);
    float strand = (1.0 - smoothstep(0.20, 1.0, x)) * torn;
    float tone = smoothstep(0.22, 0.78, 0.55 * fine + 0.45 * rlk_noise(vec2(u * 90.0 - 3.0 * b, 2.6 * hit - 0.4 * w))) * (1.0 - 0.55 * smoothstep(0.15, 0.9, x));      // never one flat red
    float thread = rlk_noise(vec2(u * 26.0 - 2.0 * b, 0.6 * hit - 0.15 * w));
    float line = smoothstep(0.88, 1.0, 1.0 - abs(2.0 * thread - 1.0)) * (1.0 - smoothstep(0.5, 1.15, x)) * smoothstep(0.02, 0.12, hit) * smoothstep(0.45, 0.7, wide);
    fragColor = vec4(dens, strand * rim * now.x, line * rim * now.x, tone);
}
