// How far out of focus a point of the picture is: 0 up to FOCUS blocks from the lens, then 1 - FOCUS / z as with a real lens (half at twice the distance, 1 at the sky).
#ifndef FOCUS
#define FOCUS 0.0                           // (the pass that all lenses share does not ask for the distance)
#endif
#ifndef AMOUNT
#define AMOUNT 1.0
#endif
#ifndef RADIUS
#define RADIUS 0.006                        // the largest disc of light, of the picture's height (0.018 was a smear: the moon's slabs, the temple and the lamps could not be told)
#endif
float coc(vec2 uv) { return clamp(1.0 - (FOCUS) * 20.0 * texture(DepthSampler, uv).r, 0.0, 1.0) * (AMOUNT); }

