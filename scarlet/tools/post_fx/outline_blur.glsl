// One direction of the soft blur of the outlined bodies' mask. Colours are carried multiplied by their alpha.
void main() {
    vec2 px = BlurDir * (OutSize.y / 720.0) / InSize;
    vec4 sum = vec4(0.0);
    float n = 0.0;
    for (int i = -6; i <= 6; i++) {
        vec4 c = texture(InSampler, texCoord + px * float(i));
        if (BlurDir.x > 0.5) c.rgb *= c.a;                 // the first pass reads the mask itself
        float w = exp(-0.5 * float(i * i) / (Radius * Radius));
        sum += c * w; n += w;
    }
    fragColor = sum / n;
}
