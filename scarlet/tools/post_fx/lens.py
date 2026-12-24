"""장면의 렌즈: 등장 · 페이즈 전환 · 반격 · 엔딩의 모든 컷이 함께 쓰는 한 가지 초점 흐림 (사용자 12-24: 「블러 처리가 균일하지 않다」).

초점이 맞는 사람까지는 또렷하고, 그 뒤는 멀어질수록 흐려진다. 흐려지는 모양(coc)과 가장 큰 흐림(RADIUS)은 lens.glsl 한 벌뿐이고, 컷마다 다른 것은
초점이 닿는 거리(FOCUS, 칸) 하나다. 어느 컷에 어느 렌즈를 거는가는 tools/mboss_scarlet/post.py 의 LENS 표가 정한다.
한 컷 안에서 사람이 멀어지거나 다가오면 그 표가 틱에 맞춰 렌즈를 갈아 끼운다. 셰이더의 시계로 초점을 옮기지 않는다: 화면이 한 번 끊기면 시계가 처음으로
돌아가 사람까지 흐려졌다(cs1 S2에서 실제로 보았다).
렌즈는 늘 가장 먼저 건다: 장면의 색(cs0 · cs1_close · talk_*), 부딪히는 빛, 화면의 기울기는 그 위에 그려진다. 그 효과들은 스스로 배경을 흐리지 않는다.
갓 밑의 컷(cs1_under)만 화면을 2.2배로 당기므로 제 안에서 같은 식을 쓴다(흐림은 당긴 만큼 작게 그려, 화면에서는 같은 크기가 된다)."""
from pathlib import Path

LAW = (Path(__file__).parent / 'lens.glsl').read_text(encoding='utf-8')
SMALL = dict(frag='lens_small', out='small', size=(640, 360))
DISC = dict(frag='lens_disc', out='far', size=(640, 360), more={'Small': 'small'})


def lens(note, focus, clock=None, **more):
    return dict(src='lens', define={'FOCUS': focus, **more}, depth=True, head=lambda: LAW, note=note, pre=[SMALL, {**DISC, 'common': not clock}], more={'Far': 'far'},
                **(dict(clock=clock, catch=clock) if clock else {}))


EFFECTS = {
    'lens_near': lens('가까이 잡은 컷: 2.6칸까지 또렷하다', '2.6'),
    'lens_half': lens('두 사람이 서너 칸 안: 4.4칸까지', '4.4'),
    'lens_full': lens('두 사람의 온몸: 9칸까지', '9.0'),
    'lens_wide': lens('넓은 컷: 13.5칸까지', '13.5'),
    'lens_far': lens('들판 건너의 사람까지: 24칸까지', '24.0'),
    # 싸움으로 넘어가는 장면의 끝에서 걷히는 렌즈: 걸린 뒤 24틱에 걸쳐 흐림이 0이 된다 (rlk_t() = 걸린 뒤 지난 틱)
    'lens_out': lens('등장의 끝: 13.5칸까지 또렷하고, 24틱 동안 걷힌다', '13.5', clock=60, AMOUNT='1.0 - smoothstep(0.0, 24.0, rlk_t())'),
}
