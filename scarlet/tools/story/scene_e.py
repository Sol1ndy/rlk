"""Scene e, the entrance into 라이덴's space (story.md 6): the two come in, she stands before the vortex with her back to them; 「기다리고 있었다.」; she turns round, whole, and takes her guard; 「「영원」의 적을 베겠다.」;
홍련 nods to the player and goes away in petals, he draws, and the lens goes home into the view of play: the first phase.

Her body is the boss herself (engine.py, Shogun): she stays, and op_e2 ends in the guard in which her fight begins. It stands at yaw 0 from the first tick on: she turns round within the clip op_e.
"""
from mboss_scarlet import cam as C

from . import api
from .engine import ST, W, mix, turn
from .scene_d import come, way

TURN, FACE, LAST = 56, 140, 204                               # the cuts: her back, her face (a skip lands there), the last picture
HR = ((282.4, 201.0, 463.6), 180.0)
BYE = ((282.85, 201.0, 462.95), 146.0)                        # there she stands in E4: a step before him and half turned to him, so that her face is in the light and can be read (nobody sees her go there: E2, E3)
IN, GONE = 6, 220                                             # the two walk in from here on (the clips); 홍련 is petals
SPARKS = (190, 194, 198)                                      # on her blade (.68 .. 1 of the way from the butt to the point)


def build(sc):
    they_come_in(sc)
    she_turns(sc)
    her_face(sc)
    home(sc)
    sounds(sc)


# ---- E1: from behind the two, low; far off, before the vortex, somebody stands ---------------------------------------------------------------------------------------------------
def they_come_in(sc):
    (x, y, z), yaw = HR
    sc.cover(0, 'black', 0, 14, 12)
    sc.post(0, None, 'op_air', 'air')
    sc.av.show(0, api.E_AV, 'op_e')
    sc.hr.show(0, HR, 'op_e')
    sc.hr.move(0, IN + 26, lambda t: (x, y, z - come(max(0, t - IN))), yaw)
    sc.rd.show(0, (api.PLANE_C, 0.0), 'op_e')
    sc.shot(0, way(0, TURN, (281.5, 201.7, 468.2), (281.2, 203.4, 440.5), (281.45, 201.95, 466.6), (281.0, 203.2, 440.5)), 'far off')
    sc.lens((0, 'far'))
    sc.line(28, 151)


# ---- E2: her back, low; first the head, then all of her ------------------------------------------------------------------------------------------------------------------------
def she_turns(sc):
    x, y, z = api.PLANE_C
    sc.shot(TURN, way(TURN, FACE, (x - 1.95, y + .98, z + 2.8), (x - .05, y + 1.16, z), (x - .45, y + .95, z + 2.55), (x - .12, y + 1.19, z)), 'she turns')
    sc.lens((TURN, 'half'))
    sc.line(78, 152)


# ---- E3: her face; the point of the spear comes a little toward him ---------------------------------------------------------------------------------------------------------------
def her_face(sc):
    x, y, z = api.PLANE_C
    sc.av.play(FACE, 'op_e2')
    sc.hr.put(FACE, BYE)
    sc.hr.play(FACE, 'op_e2')
    sc.rd.play(FACE, 'op_e2')
    sc.shot(FACE, way(FACE, LAST, (x + .62, y + 1.60, z + 1.40), (x + .04, y + 1.58, z + .1), (x + .46, y + 1.58, z + 1.10), (x + .03, y + 1.57, z + .14)), 'her face')
    sc.lens((FACE, 'near'))
    sc.line(154, 153)
    for t, f in ((172, 'half'), (174, 'closed'), (177, 'half'), (179, 'open')):
        sc.at(t, *sc.rd._on('function rlk:boss/raiden/rig/face/' + f))
    for t in SPARKS:
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), .72 + t % 3 * .09))


# ---- E4: behind the player, 라이덴 far off at the left: 홍련 at his right nods to him and goes; he draws; the lens goes home -------------------------------------------------------------------------------------------
def home(sc):
    soft = 6                                                  # (as in scene d)
    end = sc.len - 9 - soft
    eye0, look0 = ST(-.85, 1.72, -2.0), ST(1.0, 1.6, .7)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        frames = sc.frames(t)
        p, q = C.to_world(eye0, frames), C.to_world(look0, frames)
        u = C.smooth(max(0, t - LAST) / (end - LAST)) ** 1.4
        a, b = C.yaw_pitch(p, q), C.yaw_pitch(eye1, look1)
        eye = [i + (j - i) * u for i, j in zip(p, eye1)]
        return W(*eye), W(*(i + 4 * j for i, j in zip(eye, C.forward(turn(a[0], b[0], u), a[1] + (b[1] - a[1]) * u))))
    sc.shot(LAST, at, 'home', soft=soft, home='hand')
    sc.lens((LAST, 'half'), (226, 'out'), (sc.len - 1, None))
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((GONE - 1, 'fade1'), (GONE, 'fade2'), (GONE + 1, 'fade3'), (GONE + 2, 'gone')):
        sc.at(t, *sc.hr._on(look + form))
    sc.fx(GONE, 'petals', *BYE)
    sc.hr.gone(GONE + 4)
    sc.at(LAST + 3, 'function rlk:view/talk/end')              # her last line goes before 홍련 nods


# ---- what is heard: the hum of her space, the water under every step, a bell that nobody struck (it swells for 4 s: into her guard), her cloth, her spear; at the end his sword -------------
def sounds(sc):
    cloth, chain, wet, heart = 'item.armor.equip_leather', 'item.armor.equip_chain', 'entity.player.swim', 'entity.warden.heartbeat'
    heard = [(0, 'block.beacon.ambient', .7, .5), (140, 'block.beacon.ambient', .7, .5), (38, 'block.bell.resonate', .35, .5)]
    heard += [(58, cloth, .2, .8), (80, cloth, .35, .7), (97, cloth, .3, .75), (112, cloth, .35, .7)]                      # she turns round
    heard += [(82, chain, .15, .7), (113, 'item.spear.attack', .3, .6), (124, 'item.spear_wood.hit', .35, .6)]              # the spear leaves the floor, comes down, lies in both hands
    heard += [(152, heart, .35, .7), (182, heart, .35, .7)] + [(t, 'entity.bee.sting', .2, 2) for t in SPARKS]
    heard += [(208, cloth, .15, 1.1), (225, chain, .35, 1.1), (234, 'entity.player.attack.sweep', .3, .75), (246, cloth, .3, .9)]          # 홍련 nods; he draws
    for t, name, vol, pitch in heard:
        sc.snd(t, 'minecraft:' + name, vol, pitch)
    for who, steps in ((sc.av, ((14, 'l'), (22, 'r'), (29, 'l'), (234, 'r'), (244, 'l'))), (sc.hr, ((14, 'r'), (23, 'l'), (32, 'r'))), (sc.rd, ((86, 'l'), (103, 'r'), (119, 'l')))):
        for t, foot in steps:
            x, _y, z = who.joint(t, 'foot_' + foot)
            sc.fx(t, 'step_water', (x, 201.0, z))
            sc.snd(t, 'minecraft:' + wet, .14, 1.3 + t % 3 * .1, at=(x, 201.0, z))
