"""Burst skill 4 (템페스트): the white lines of light.

Imported by tools/build_skill_fx.py (the font, the cards, the functions), tools/skill_fx_paint.py's helpers paint the pictures. What a module gives:
  GLYPHS        name -> (width, height in texels, height in blocks at size 1); the names begin with 'w_'
  design(G)     G = the generator's module: G.fx(name, notes, cards, particles, sounds, before, after) for every function of the table in
                tools/dev/plan/split/skills.md 10.4, with G.Card, G.T, G.swing, G.upright, G.floor, G.thrust, G.on_blade, G.spark, G.pillar, G.facing ...
  painters(P)   P = tools/skill_fx_paint.py (needs numpy): name -> painter(canvas); canvas.ramp may be set to another colour ramp first
  SHOWS         what tools/dev/skfx_sheet.py shows: name -> ([(tick, function, who)], number of ticks)
"""
GLYPHS = {}
SHOWS = {}


def painters(P):
    return {}


def design(G):
    G.fx('b4_w', '템페스트의 자세(3)')
    G.fx('b4_v', '사라짐(26)')
    G.fx('b4_x1', '검광의 첫 물결(28)')
    G.fx('b4_x2', '둘째 물결(36)')
    G.fx('b4_x3', '셋째 물결(44)')
    G.fx('b4_x4', '넷째 물결(52)')
    G.fx('b4_r', '위에서 나타남(59)')
    G.fx('b4_e', '마지막 큰 호(64)')
    G.fx('b4_l', '남은 불티(72)')
    G.fx('hit_8', '템페스트가 들어간 틱')
