"""What lies over the picture of a scene (the post effects of tools/post_fx), from which tick to which, in the order it is drawn in.

The LENS comes first and is one and the same for every shot of every scene (tools/post_fx/lens.py): whoever matters in the shot is sharp, what stands
behind is out of focus, by one law and to one strength; a shot only says how far the ones who matter reach. So no shot looks bare next to a blurred one
(the user, 12-24: the blur of the cutscenes is uneven). A new shot needs its row in LENS; tools/dev/sim/hr/tests/test_seq.py asks for it. In a shot whose
figures go away from the lens or come to it, the next lens is put in while the distance is on its way (the distances per tick: tools/dev/sim/hr/h2/framing.py)."""
from . import api

_I = api.CS0_CUTS
# a row = (from this tick on, the lens lens_<name> of tools/post_fx/lens.py); None = the effect of OWN there draws what lies behind by itself, or
# the scene is over
LENS = {
    'intro': ((_I['I1'], 'full'), (_I['I2'], 'half'), (_I['I3'], 'near'), (_I['I10'], 'far'), (_I['I10b'], 'near'), (_I['I12'], 'half'), (_I['I13'], 'near'),
              (_I['I16'], 'wide'), (1721, 'full'), (1727, 'half'), (1730, 'near'),   # I16: she leaps up and comes down before the lens
              (1843, 'half'), (1857, 'full'), (1870, 'out'), (1928, None)),                        # I18: back from her face to behind the player; the blur goes, the fight begins
    'cs1': ((0, 'full'), (9, 'near'), (28, 'full'), (35, 'wide'),                    # (S2: from the locked blades back to the wide picture)
            (84, 'half'), (110, 'near'), (180, 'full'), (311, 'near'), (535, None), (675, 'wide'), (729, 'out'), (754, None)),
    'repel': ((0, 'half'), (102, 'near'), (132, None)),           # (from 132 on: the way into the player's own view, where nothing is out of focus)
    'ending': ((0, 'full'), (54, 'half'), (94, 'wide'), (132, 'near'), (158, 'half'), (169, 'full'), (190, 'near'), (206, None), (306, 'full'), (378, 'near'), (908, 'full'), (936, 'near'), (api.SEQ_LEN['ending'] + api.END_HOME, None)),       # (under the black, home: seq.HOME_CUT)
    # (30-53 is seen from straight above: nothing lies behind the figures)
    'last': ((0, 'half'), (10, 'full'), (13, 'wide'), (53, 'full'), (64, 'half'), (85, 'near'), (94, 'half'), (103, 'full'), (125, 'half'),
             (140, None)),                                                       # (the ending lays its own lens in this tick: never two at once)
}
OWN = ('cs1_under', 'air_sky', 'air_sky2', 'air_moon')      # cs1_under has the same lens in it (it enlarges the picture); air_*: the painted sky of the fight in the air
LAYERS = ('lens', 'air', 'roll', 'light')    # the lens; the colours and the air of the scene; the picture's tilt; what flashes


class Stack:
    """The effects of one scene: rows (from, to, layer, name); lines(who) puts them on and takes them off so that they always lie in the order of LAYERS,
    in a layer the older one first. An effect laid on again in the tick it was taken off goes on where it was (its clock: tools/post_fx/clock.glsl)."""

    def __init__(self, scene):
        self.rows = []
        lens = LENS[scene]
        for (t, name), (end, _n) in zip(lens, (*lens[1:], (None, None))):
            if name:
                self.put(t, end, 'lens', f'lens_{name}')

    def put(self, t0, t1, layer, name, gate=None):
        """From t0 to t1 (None: to the end of the scene, whose release takes everything off); gate: a wrapper for the line that puts it on"""
        assert t1 is None or t1 > t0, (name, t0, t1)
        self.rows.append((t0, t1, LAYERS.index(layer), name, gate))
        return self

    def at(self, t):
        """the rows that lie on the picture from tick t on, the first drawn first"""
        out = sorted((r for r in self.rows if r[0] <= t and (r[1] is None or r[1] > t)), key=lambda r: (r[2], r[0]))
        assert len({r[3] for r in out}) == len(out), f'tick {t}: an effect lies twice on the picture: {[r[3] for r in out]}'
        return out

    def add(self, row, who):
        line = f'posteffect add {who} rlk:{row[3]}'
        return row[4](line) if row[4] else line

    def standing(self, t, who):
        """the lines that lay on a bare picture what stands on it at tick t: not the lights, they would flash once more (an effect's clock starts when it is laid on)"""
        return [self.add(r, who) for r in self.at(t) if r[2] < LAYERS.index('light')]

    def lines(self, who):
        """{tick: [commands]}"""
        out, was = {}, []
        for t in sorted({x for r in self.rows for x in r[:2] if x is not None}):
            now, stay, k = self.at(t), 0, 0
            while stay < len(now) and now[stay] in was[k:]:          # the longest start of the new order that lies there already
                k = was.index(now[stay], k) + 1
                stay += 1
            off = [r for r in was if r not in now[:stay]]
            out[t] = [f'posteffect remove {who} rlk:{r[3]}' for r in off] + [self.add(r, who) for r in now[stay:]]
            was = now
        return {t: ls for t, ls in out.items() if ls}
