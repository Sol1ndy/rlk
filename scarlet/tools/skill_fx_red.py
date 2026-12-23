"""Burst skills 1 to 3 (퍼니싱 엣지 · 라이징 브레이크 · 오버 드라이브): the red effects.

Imported by tools/build_skill_fx.py (the font, the cards, the functions), tools/skill_fx_paint.py's helpers paint the pictures. What a module gives:
  GLYPHS        name -> (width, height in texels, height in blocks at size 1); the names begin with 'r_'
  design(G)     G = the generator's module: G.fx(name, notes, cards, particles, sounds, before, after) for every function of the table in
                tools/dev/plan/split/skills.md 10.4, with G.Card, G.T, G.swing, G.upright, G.floor, G.thrust, G.on_blade, G.spark, G.pillar, G.facing ...
  painters(P)   P = tools/skill_fx_paint.py (needs numpy): name -> painter(canvas); canvas.ramp may be set to another colour ramp first
  AURA          the crackles beside the body while the super armour of a burst skill holds (fx/sa)
  SHOWS         what tools/dev/skfx_sheet.py shows: name -> ([(tick, function, who)], number of ticks)
"""
GLYPHS = {}
SHOWS = {}
# the aura of the super armour of 1 to 3, like AURA of the generator: looks taken in turn, (left, up, forward, picture, height, the age at which it flashes)
AURA = [[]]


def painters(P):
    return {}


def design(G):
    G.fx('b1_w', '퍼니싱 엣지의 준비(1)')
    G.fx('b1_s', '뒤로 당기는 호(10)')
    G.fx('b1_h', '한 바퀴의 큰 고리(13)')
    G.fx('b1_l', '착지(35)')
    G.fx('b2_w', '라이징 브레이크의 준비(1)')
    G.fx('b2_j', '발을 구른 바닥(3)')
    G.fx('b2_c', '공중에서 모으는 빛(13)')
    G.fx('b2_f', '내려오는 칼(26)')
    G.fx('b2_h', '충격파(34)')
    G.fx('b3_w', '오버 드라이브의 시작(1)')
    G.fx('b3_h', '한 바퀴 베기(4)')
    G.fx('b3_l', '칼끝이 바닥을 긁음(13)')
    G.fx('b3_g', '버프를 두름(16)')
    G.fx('od', '버프 동안 10틱마다')
    G.fx('od_off', '버프가 끝난 틱')
    G.fx('sa_on_r', '버스트의 슈퍼아머가 켜진 틱')
    G.fx('sa_off_r', '버스트의 슈퍼아머가 끝난 틱')
    G.fx('hit_5', '퍼니싱 엣지가 들어간 틱')
    G.fx('hit_6', '라이징 브레이크가 들어간 틱')
    G.fx('hit_7', '오버 드라이브가 들어간 틱')
