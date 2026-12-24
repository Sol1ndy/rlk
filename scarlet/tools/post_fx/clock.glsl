// The clock of an effect. Texel 0 = its age in ticks, texel 1 = the latest GameTime it was drawn at. The age is added up frame by frame. A time packet that puts
// GameTime back does not start the effect anew: the age stands until GameTime is where it was, so that ticks are not counted twice.
// An effect not drawn for more than Restart ticks has been put on again: age 0.
// One frame adds Catch ticks at the most (a frame that hung).
uniform sampler2D PrevSampler;

layout(std140) uniform ClockConfig {
    float Restart;
    float Catch;
};

layout(location = 0) in vec2 texCoord;

layout(location = 0) out vec4 fragColor;

void main() {
    float now = GameTime * 24000.0;
    float age = rlk_dec(texelFetch(PrevSampler, ivec2(0, 0), 0));
    float last = rlk_dec(texelFetch(PrevSampler, ivec2(1, 0), 0));
    float d = mod(now - last + 12000.0, 24000.0) - 12000.0;                  // ticks since the last frame, < 0 after a time packet
    bool anew = abs(d) > Restart || (last == 0.0 && age == 0.0);             // (both 0: never drawn yet)
    age = anew ? 0.0 : min(age + clamp(d, 0.0, Catch), 30000.0);
    fragColor = rlk_enc(gl_FragCoord.x < 1.0 ? age : anew || d > 0.0 ? now : last);
}
