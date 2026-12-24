// The clock of an effect. Texel 0 = its age in ticks, texel 1 = the GameTime it was last drawn at. The age is added up frame by frame, so a time packet that
// puts GameTime back by a fraction of a tick does not start the effect anew; an effect not drawn for more than Restart ticks has been put on again: age 0.
uniform sampler2D PrevSampler;

layout(std140) uniform ClockConfig {
    float Restart;
};

layout(location = 0) in vec2 texCoord;

layout(location = 0) out vec4 fragColor;

void main() {
    float now = GameTime * 24000.0;
    float age = rlk_dec(texelFetch(PrevSampler, ivec2(0, 0), 0));
    float last = rlk_dec(texelFetch(PrevSampler, ivec2(1, 0), 0));
    float d = mod(now - last + 12000.0, 24000.0) - 12000.0;                  // ticks since the last frame, < 0 after a time packet
    age = abs(d) > Restart ? 0.0 : min(age + clamp(d, 0.0, 3.0), 30000.0);
    fragColor = rlk_enc(gl_FragCoord.x < 1.0 ? age : now);
}
