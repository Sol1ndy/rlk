// The lens of S10 of CS1, under the brim of her hat: rlk:cs1_close with the middle of the picture enlarged (a scene camera shows the player's own field
// of view, a longer lens is only possible here); the shade under the hat is lifted, so that her mouth reads.
const float SHARP = 4.6, FAR = 17.0;        // blocks
const float ZOOM = 2.2;

vec3 fine(vec2 uv) {                        // the enlarged picture, sharper than bilinear (Catmull-Rom, 5 reads)
    vec2 p = uv * InSize, a = floor(p - 0.5) + 0.5, f = p - a, w0 = f * (-0.5 + f * (1.0 - 0.5 * f)), w1 = 1.0 + f * f * (-2.5 + 1.5 * f),
         w3 = f * f * (-0.5 + 0.5 * f), w2 = 1.0 - w0 - w1 - w3, m = w1 + w2, q0 = (a - 1.0) / InSize, q1 = (a + w2 / m) / InSize, q3 = (a + 2.0) / InSize;
    vec4 s = vec4(texture(InSampler, q1).rgb, 1.0) * m.x * m.y
           + vec4(texture(InSampler, vec2(q1.x, q0.y)).rgb, 1.0) * m.x * w0.y + vec4(texture(InSampler, vec2(q1.x, q3.y)).rgb, 1.0) * m.x * w3.y
           + vec4(texture(InSampler, vec2(q0.x, q1.y)).rgb, 1.0) * w0.x * m.y + vec4(texture(InSampler, vec2(q3.x, q1.y)).rgb, 1.0) * w3.x * m.y;
    return clamp(s.rgb / s.a, 0.0, 1.0);
}

void main() {
    vec2 uv = 0.5 + (texCoord - 0.5) / ZOOM;
    float c0 = smoothstep(SHARP, FAR, 0.05 / max(texture(DepthSampler, uv).r, 1e-5));
    vec3 c = fine(uv);
    float y = rlk_luma(c);
    c = mix(c, c * (1.0 + 0.75 * (1.0 - smoothstep(0.12, 0.62, y))) * vec3(0.99, 1.0, 1.05), 1.0 - c0);      // the shade on the near figure
    c = mix(c, texture(FarSampler, uv).rgb, smoothstep(0.02, 0.35, c0));
    c = mix(c, c * vec3(0.72, 0.80, 1.04), 0.6 * c0);
    vec2 q = (texCoord - vec2(0.53, 0.44)) * vec2(1.0, 0.82);
    c *= 1.0 - 0.58 * smoothstep(0.16, 0.66, length(q));
    fragColor = vec4(c, 1.0);
}
