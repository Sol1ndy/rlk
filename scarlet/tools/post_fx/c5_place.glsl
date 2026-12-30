// What the pictures of her words share (tools/post_fx/story_c5.py): 일심정토 once more, painted into the finished picture by the functions of tools/op_surf.glsl, so that its sky may turn, its sea
// rise and the whole of it turn over while the figures stay as they are drawn. The effect knows where the lens stands (EYE: from the middle of the place, over the water) and which way it
// looks (YAW, 180 = north); how far it leans and how wide its angle is it reads out of the depth of the water, so it fits with every setting of the client.
#ifndef YAW
#define YAW 180.0
#endif
vec3 c5_fwd, c5_right, c5_up;
float c5_T, c5_asp, c5_px;

// z of a place in the picture along the lens, 0 = nothing there
float c5_far(vec2 uv) { float d = texture(DepthSampler, uv).r; return d > 1.0e-6 ? 0.05 / d : 1.0e6; }

// 1 / z of the water is a straight line over the height of the picture: two rows of it tell the lean and the angle. In each row the farthest of eight places is the water, a figure is nearer
float c5_row(float v) {
    float m = 1.0e9;
    for (int i = 0; i < 8; i++) { float d = texelFetch(DepthSampler, ivec2(vec2(0.03 + 0.134 * float(i), v) * DepthSize), 0).r; if (d > 1.0e-6) m = min(m, d * 20.0); }
    return m;
}
void c5_see(float high) {
    c5_asp = OutSize.x / OutSize.y;
    float n = DepthSize.y, v0 = (floor(0.012 * n) + 0.5) / n, v1 = (floor(0.15 * n) + 0.5) / n, y0 = 2.0 * v0 - 1.0, y1 = 2.0 * v1 - 1.0, k0 = c5_row(v0) * high, k1 = c5_row(v1) * high;
    float b = (k0 - k1) / (y1 - y0), a = k0 + b * y0, s = clamp(a, -0.9, 0.9), c = sqrt(1.0 - s * s);          // k = sin p - y T cos p
    c5_T = b / c;
    if (!(c5_T > 0.3 && c5_T < 2.0) || k0 > 1.0e6) { c5_T = 0.839; s = LEAN; c = sqrt(1.0 - s * s); }                    // (nothing to be read: 80 degrees)
    float w = radians(YAW);
    vec2 f = vec2(-sin(w), cos(w));
    c5_fwd = vec3(f.x * c, -s, f.y * c);
    c5_up = vec3(f.x * s, c, f.y * s);
    c5_right = vec3(-f.y, 0.0, f.x);
    c5_px = 2.0 * c5_T / OutSize.y;
}
// p: a place in the picture, from its middle, 1 = half its height. The way from the lens there, as long as its share along the lens is 1
vec3 c5_way(vec2 p) { return c5_fwd + c5_T * (c5_right * p.x + c5_up * p.y); }
vec2 c5_at(vec2 uv) { return (uv * 2.0 - 1.0) * vec2(c5_asp, 1.0); }
vec2 c5_uv(vec2 p) { return p / vec2(c5_asp, 1.0) * 0.5 + 0.5; }
// where a point (from the lens) is seen: x, y as c5_way takes them, z along the lens
vec3 c5_seen(vec3 q) { float z = dot(q, c5_fwd); return vec3(vec2(dot(q, c5_right), dot(q, c5_up)) / (max(z, 1.0e-3) * c5_T), z); }

// is there a thing at this place of the picture (a figure, a light), or only the sky and the water
// (how far away it is, not how deep: at the edges of a wide picture the walls of the sky, 88 blocks away, are less than 60 deep)
bool c5_thing(vec2 uv, float high) {
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) return false;
    uv = (floor(uv * DepthSize) + 0.5) / DepthSize;                  // (the depth is that of a pixel's middle)
    float z = c5_far(uv);
    vec3 d = c5_way(c5_at(uv));
    return z * length(d) < 70.0 && high + d.y * z > 0.016 + 0.004 * high;
}
