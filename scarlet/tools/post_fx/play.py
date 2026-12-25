"""플레이 화면의 색: 경기장에서는 컷신과 같은 색으로 싸운다 (사용자 12-24: 「지금 컷신의 색감으로 플레이할 수 있었으면 좋겠다」). 거는 쪽은 데이터팩의 view/post/grade.

  play_moon      달밤(1페이즈와 경기장 앞길): 등장 장면의 밤(cs0) 그대로. 렌즈 바로 앞을 흐리는 일만 없다(플레이 시점 앞에는 아무것도 서지 않는다)
  play_moon_in   앞길을 걸어 들어올 때 60틱에 걸쳐 그 밤이 된다 / play_moon_out 걸어 나갈 때 60틱에 걸쳐 걷힌다. 끝나면 데이터팩이 play_moon 으로 바꾸거나 뺀다
  play_red       붉은 들판(2페이즈): 반격 · 엔딩 장면의 색(talk_soft.fsh). 유리 위에 떠 있는 등불 · 반딧불 · 꽃잎은 없다: 시점을 돌리면 화면에 붙어 다닌다
  air_red        play_red 와 같은 것. 장면이 제 층으로 건다: 장면에 잡히는 틱에 view/post/scene_in 이 play_* 를 이름으로 빼므로 이름이 달라야 한다
  talk_out       엔딩의 끝: 대화의 공기가 카메라가 플레이 시점으로 돌아가는 동안 걷혀 play_red 와 같아진다"""
_pre = dict(pre=[dict(frag='cs0_night', out='night'), dict(frag='cs0_glow', out='glow1', size=(320, 180), more={'Night': 'night'}),
                 dict(frag='cs0_glow2', out='glow', size=(320, 180), more={'Glow1': 'glow1'})], more={'Night': 'night', 'Glow': 'glow'})
_red = dict(src='talk_soft', define={'SOFT': '0.0', 'LIGHTS': '0.0', 'NOW': '0.0'}, depth=True)
EFFECTS = {
    'play_moon': dict(depth=True, **_pre, note='달밤의 경기장에서 싸울 때의 색'),
    'play_moon_in': dict(src='play_moon', define={'HOW': 'smoothstep(0.0, 60.0, rlk_t())'}, depth=True, clock=60, catch=20, **_pre, note='경기장 앞길: 그 밤이 된다'),
    'play_moon_out': dict(src='play_moon', define={'HOW': '(1.0 - smoothstep(0.0, 60.0, rlk_t()))'}, depth=True, clock=60, catch=20, **_pre, note='경기장 앞길: 그 밤이 걷힌다'),
    'play_red': dict(**_red, note='붉은 들판에서 싸울 때의 색'),
    'air_red': dict(**_red, note='같은 색: 장면이 거는 것'),
    # (시계는 talk_soft5 가 걸린 1212 부터 이어 센다: 등불과 반딧불이 제자리에서 꺼져 간다)
    'talk_out': dict(src='talk_soft', define={'SHOT': '5.0', 'ROSE': '1.0', 'NOW': '(rlk_t() + 136.0)', 'SOFT': '(1.0 - smoothstep(0.0, 26.0, rlk_t()))', 'LIGHTS': '(1.0 - smoothstep(0.0, 26.0, rlk_t()))'},
                     depth=True, clock=60, catch=20, note='엔딩의 끝: 대화의 공기가 걷힌다'),
}
