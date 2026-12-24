// The lens of S10 of CS1, under the brim of her hat: the middle of the picture enlarged (a scene camera shows the player's own field of view, a longer
// lens is only possible here), the field behind her dark and melted, and the light of the shot: the moon on the brim, a dark rim along its edge, her
// face and the sleeve before it in a violet shade.
const float SHARP = 1.5, FAR = 6.0;         // blocks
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
    float z = 0.05 / max(texture(DepthSampler, uv).r, 1e-5), c0 = smoothstep(SHARP, FAR, z);
    vec3 c = fine(uv);
    float y = rlk_luma(c), v = texture(RimSampler, texCoord).r, x = (texCoord.x - 0.52) / 0.36;
    // the figure: dark things lifted, white ones taken back, all of it violet, lightest round her mouth; the sleeve before it darker; the shadow of the
    // brim lies on what is right under it
    float hi = max(c.r, max(c.g, c.b)), lo = min(c.r, min(c.g, c.b));
    vec2 m = (texCoord - vec2(0.525, 0.40)) * vec2(1.0, 0.85);
    vec3 fig = mix(c, vec3(y), 0.10 + 0.55 * smoothstep(0.25, 0.5, hi - lo) * step(c.r, c.b)) * mix(1.36, 0.56, smoothstep(0.38, 0.88, y)) * vec3(0.98, 0.91, 1.13);
    fig *= (0.72 + 0.42 * exp(-dot(m, m) / 0.035)) * mix(0.70, 1.0, smoothstep(0.42, 0.66, z));
    fig *= 1.0 - 0.55 * smoothstep(0.05, 0.9, texture(RimSampler, texCoord + vec2(0.0, 0.05)).r);
    vec3 top = c * mix(vec3(0.40, 0.47, 0.60), vec3(1.0, 1.0, 1.06), exp(-x * x));
    vec3 far = texture(FarSampler, uv).rgb;
    c = mix(fig, mix(far, vec3(rlk_luma(far)), 0.25) * vec3(0.36, 0.45, 0.76), smoothstep(0.02, 0.35, c0));
    c = mix(c, top, smoothstep(0.80, 0.90, v));
    // the rim along the lower edge (there is brim above it): a light line, then the dark band
    vec3 rim = vec3(0.052, 0.048, 0.080) + vec3(0.075, 0.078, 0.115) * exp(-pow((v - 0.42) / 0.10, 2.0));
    rim = mix(rim, vec3(0.50, 0.50, 0.62) * mix(0.45, 1.0, exp(-x * x)), smoothstep(0.78, 0.84, v));
    c = mix(c, rim, smoothstep(0.07, 0.15, v) * (1.0 - smoothstep(0.88, 0.94, v)) * smoothstep(0.30, 0.60, texture(RimSampler, texCoord + vec2(0.0, 0.045)).r));
    vec2 q = (texCoord - vec2(0.53, 0.46)) * vec2(1.0, 0.80);
    c *= 1.0 - 0.56 * smoothstep(0.18, 0.66, length(q));
    fragColor = vec4(c, 1.0);
}
