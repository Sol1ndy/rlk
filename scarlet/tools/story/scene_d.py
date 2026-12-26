"""Scene d, before the gate (story.md 6): the two come up to it; 「여길세.」; his question; the lightning at 홍련's wrist; 「... 마음 단단히 먹게.」, and the lens goes home into the view of play.

D2 and D3 look back at the two from the gate, from between them: he looks to the left at her, she to the right at him. The last steps up to their places are in the clips
(tools/scarlet_op_de.mjs, player_motion/cine/op_de.mjs); 홍련's body goes with them here: come() is the same way in both files.
"""
from mboss_scarlet import cam as C

from . import api
from .engine import W, turn

FACE, WRIST, LAST = 68, 150, 200                              # the cuts: his face, her wrist, the last picture (a skip lands there)
HUM = (890.5, 204.5, 102.5)                                   # the middle of the vortex


def mix(a, b, u):
    return W(*(x + (y - x) * u for x, y in zip(a, b)))


def way(t0, t1, eye0, look0, eye1, look1):
    """one slow move from tick t0 to t1: it runs already when the picture cuts to it and has not stopped when it cuts away"""
    def at(t):
        u = .5 * (t - t0) / (t1 - t0) + .5 * C.smooth((t - t0) / (t1 - t0))
        return mix(eye0, eye1, u), mix(look0, look1, u)
    return at


def come(t):
    """how far 홍련 still has to go at tick t (minus: behind her place): three steps, the last ones slower and slower"""
    return -1.9 + .1 * t if t < 12 else -.7 + .1 * (t - 12) - .05 * (t - 12) ** 2 / 14 if t < 26 else 0.0


def build(sc):
    before_the_gate(sc)
    his_question(sc)
    her_wrist(sc)
    home(sc)


# ---- D1: from behind, low; the gate rises before them ---------------------------------------------------------------------------------------------------------------------------
def before_the_gate(sc):
    (x, y, z), yaw = api.D_HR
    f = C.forward(yaw, 0)
    sc.av.show(0, api.D_AV, 'op_d')
    sc.hr.show(0, api.D_HR, 'op_d')
    sc.hr.move(0, 26, lambda t: (x + come(t) * f[0], y, z + come(t) * f[2]), yaw)
    sc.shot(0, way(0, FACE, (891.15, 201.75, 117.5), (890.75, 204.2, 102.5), (890.95, 202.2, 115.75), (890.6, 206.4, 102.5)), 'before the gate')
    sc.lens((0, 'wide'))
    sc.line(28, 141)
    for t in (0, 96, 190):
        sc.snd(t, 'minecraft:block.portal.ambient', 1.1, .55, at=HUM)
    for t, at in ((8, sc.hr), (9, sc.av), (17, sc.hr), (16, sc.av), (23, sc.av), (26, sc.hr)):
        sc.snd(t, 'minecraft:block.stone.step', .34, .82 if at is sc.hr else .94, at=at.where(t)[0])


# ---- D2: his face in the light of the vortex while he asks; then he turns his head to 홍련, who stands beside him out of the picture -----------------
def his_question(sc):
    sc.shot(FACE, way(FACE, WRIST, (890.62, 202.42, 110.98), (889.62, 202.54, 112.5), (890.42, 202.50, 111.28), (889.70, 202.60, 112.5)), 'his question')
    sc.lens((FACE, 'near'))
    sc.line(70, 142)
    sc.at(WRIST - 5, 'function rlk:view/talk/end')            # it fades for four ticks: gone when the picture cuts to 홍련


# ---- D3: the lightning winds round her left wrist; the right hand closes over it; her eyes go back to the gate -------------------------------------------------------------------
def her_wrist(sc):
    sc.shot(WRIST, way(WRIST, LAST, (891.72, 202.26, 110.62), (892.13, 202.16, 111.6), (891.78, 202.42, 110.72), (892.15, 202.46, 111.7)), 'her wrist')
    sc.lens((WRIST, 'near'))
    for t, loud in ((152, .4), (154, .6), (157, .7), (160, .5), (163, .4), (168, .2)):
        x, y, z = sc.hr.joint(t, 'hand_l')
        sc.fx(t, 'wrist', (x, y, z - .13))                     # just before the end of the arm: the lens stands north of her
        sc.snd(t, 'minecraft:block.amethyst_block.hit', loud, 2)
        sc.snd(t, 'minecraft:entity.bee.sting', loud * .5, 2)
    sc.line(160, 143)
    sc.at(LAST - 9, 'function rlk:view/talk/end')             # a silence before 「... 마음 단단히 먹게」


# ---- D4: beside him: 홍련 before the vortex, she looks at it and then at him; the lens draws back and round behind him into the view of play -------------------------------------
def home(sc):
    soft = 6                                                  # the lens goes over into the slow rise of the way home without a stop
    end = sc.len - 9 - soft
    eye0, look0, round_ = (890.85, 202.46, 112.62), (892.0, 202.44, 111.51), (891.5, 202.8, 115.2)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        x = max(0, t - LAST) / (end - LAST)
        u = .08 * x + .92 * C.smooth(x) ** 2.4                # hardly moving as long as she speaks
        a, b = C.yaw_pitch(eye0, look0), C.yaw_pitch(eye1, look1)
        eye = [(1 - u) ** 2 * p + 2 * u * (1 - u) * q + u * u * r for p, q, r in zip(eye0, round_, eye1)]
        return W(*eye), W(*(p + 4 * q for p, q in zip(eye, C.forward(turn(a[0], b[0], u), a[1] + (b[1] - a[1]) * u))))
    sc.av.play(LAST, 'op_d2')
    sc.hr.play(LAST, 'op_d2')
    sc.shot(LAST, at, 'home', soft=soft, home='back')
    sc.lens((LAST, 'half'), (240, 'out'), (sc.len - 1, None))
    sc.line(206, 144)
