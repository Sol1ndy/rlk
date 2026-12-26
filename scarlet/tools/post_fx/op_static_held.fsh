// The torn picture, first pass: the picture as it was at tick 4.5, for the two ticks in which it hangs.
void main() { fragColor = rlk_t() < 4.5 ? texture(InSampler, texCoord) : texture(HeldSampler, texCoord); }
