// The picture turned round its middle, as if the camera were tilted: A0 degrees until tick T0, then to A1 at T1. It is drawn larger so that no corner is empty.
#ifndef A0
#define A0 12.0
#endif
#ifndef A1
#define A1 0.0
#endif
#ifndef T0
#define T0 0.0
#endif
#ifndef T1
#define T1 1.0
#endif
void main() {
    float asp = OutSize.x / OutSize.y, u = smoothstep(T0, T1, rlk_t()), a = radians(mix(A0, A1, u)), z = cos(a) + asp * abs(sin(a));
    vec2 p = (texCoord - 0.5) * vec2(asp, 1.0) / z;
    p = vec2(p.x * cos(a) + p.y * sin(a), -p.x * sin(a) + p.y * cos(a));
    fragColor = vec4(texture(InSampler, p / vec2(asp, 1.0) + 0.5).rgb, 1.0);
}
