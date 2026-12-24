"""등장 장면(seq/intro)의 밤: 달빛의 남색, 먼 안개, 테두리빛, 번짐, 어두운 모서리, 렌즈 바로 앞 물건의 흐림. cs0_close 는 뒤까지 흐린 근접 컷용.
장면이 0틱의 검은 화면 아래에서 걸고 컷이 바뀌는 틱에만 바꾼다. 끝 · 건너뛰기 · 취소에서 이름으로 빼고, view/post/clear 가 한 번 더 지운다."""
_night = dict(frag='cs0_night', out='night')
_glow = [dict(frag='cs0_glow', out='glow1', size=(320, 180), more={'Night': 'night'}),
         dict(frag='cs0_glow2', out='glow', size=(320, 180), more={'Glow1': 'glow1'})]
_soft = dict(frag='cs0_soft', out='soft', size=(640, 360), more={'Night': 'night'})
EFFECTS = {
    'cs0': dict(depth=True, pre=[_night, *_glow], more={'Night': 'night', 'Glow': 'glow'}, note='등장 장면의 밤 (넓은 컷)'),
    'cs0_close': dict(depth=True, pre=[_night, *_glow, _soft], more={'Night': 'night', 'Glow': 'glow', 'Soft': 'soft'}, note='등장 장면의 밤 (근접 컷: 뒤가 흐리다)'),
}
