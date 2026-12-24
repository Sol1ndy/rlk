"""반격 장면(repel)과 엔딩의 화면 효과. 거는 틱은 tools/mboss_scarlet/seq.py 의 build_repel · build_ending 이 정한다."""
# 칼이 부딪히는 빛: 글은 clash.fsh 하나, clash_<이름>.fsh 는 상수만 다르다(//@use). 시계 3: 다시 걸면 0부터 센다.
# ROLL 은 그 컷에 함께 걸린 기운 화면(tilt_*)의 각도: 화면은 이미 돌아가 있고 깊이는 돌기 전의 것이라, 몸이 받는 빛을 제자리에 그리려면 있어야 한다
EFFECTS = {n: dict(depth=True, clock=3, note=t) for n, t in {
    'clash': '큰 부딪힘 (엔딩 56 · 206)', 'clash_open': '큰 부딪힘, 굵은 가로 섬광 (repel 0)', 'clash_arc': '큰 부딪힘, 번개가 아치로 (엔딩 70)',
    'clash_max': '가장 큰 부딪힘 (엔딩 190)', 'clash_a': '작은 부딪힘, 오른쪽 아래로', 'clash_b': '작은 부딪힘, 오른쪽 위로', 'clash_c': '작은 부딪힘, 세로로',
    'clash_star': '가장 작은 별', 'clash_lock': '맞물린 칼의 불똥', 'clash_hilt': '갓을 때린 자루 (repel 49)', 'clash_kick': '발차기 (repel 129)',
    'clash_air1': '공중의 부딪힘 (엔딩 228)', 'clash_air2': '공중의 부딪힘 (엔딩 248)', 'clash_air3': '공중의 부딪힘 (엔딩 262)', 'clash_air4': '공중의 가장 큰 부딪힘 (엔딩 286)'}.items()}
# 공중 교전의 하늘, 화면의 기울기, 싸움 뒤 대화의 공기
EFFECTS |= {n: dict(depth=True, clock=6, note='공중 교전의 하늘 (엔딩 206 ~ 306)') for n in ('air_sky', 'air_sky2', 'air_moon')}
EFFECTS |= {n: dict(clock=6, note='기운 화면') for n in ('tilt_lock', 'tilt_open', 'tilt_back', 'tilt_l', 'tilt_r')}
EFFECTS |= {n: dict(depth=True, clock=6, note='싸움과 대화의 공기: 자줏빛 안개 · 반딧불 · 꽃잎, 대화의 가까운 화면은 흐린 배경과 등불도')
            for n in ('talk_soft1', 'talk_soft2', 'talk_soft3', 'talk_soft4', 'talk_soft5', 'talk_wide')}
EFFECTS['fade_star'] = dict(clock=3, note='플레이어의 칼이 빛으로 사라진다 (엔딩 578)')
TEXTURES = {}
