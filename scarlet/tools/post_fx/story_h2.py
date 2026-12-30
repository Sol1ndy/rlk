"""The way out of 일심정토, seen by the one who is drawn through the tear (tools/story/scene_h2.py, 1700 .. 1790).

  h2_tear     sc.post(1728, 1791, 'h2_tear')      the lens has gone backwards through the tear: its edge comes into the picture from outside, all else is dark; it grows small, narrow, and shuts

The frame is where the tear would be: AHEAD and the two numbers of WAY are those of back() in scene_h2.py, WIDE and HIGH half the size of the tear there. Change them together. The clock is the scene's: catch = the whole length."""

EFFECTS = {
    'h2_tear': dict(clock=60, catch=64, define={'AHEAD': '6.0', 'WAY': 'vec2(0.1, 1.5)', 'PASS': '1.815', 'WIDE': '1.27', 'HIGH': '2.27', 'SHUT': 'vec2(15.0, 40.0)'},
                    note='the view back through the tear while one is drawn away from it'),
}
