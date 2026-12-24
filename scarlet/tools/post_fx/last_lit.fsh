// What the picture of the cut knows by its colour alone (last_ink and last_ink_a take this text in): a card of his light, blue-white. Cloth is lit warm and never
// gets there: its blue is at most 24 of 255 over its red
float blue(vec3 c) { return smoothstep(0.09, 0.16, c.b - c.r) * smoothstep(0.60, 0.76, c.b) * step(c.r, c.g + 0.02); }
