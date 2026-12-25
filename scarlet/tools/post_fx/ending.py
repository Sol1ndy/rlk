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
EFFECTS |= {n: dict(depth=True, clock=6, note='싸움과 대화의 공기: 자줏빛 안개 · 반딧불 · 꽃잎, 대화의 가까운 화면은 등불도')
            for n in ('talk_soft1', 'talk_soft2', 'talk_soft3', 'talk_soft4', 'talk_soft5', 'talk_wide')}
EFFECTS['fade_star'] = dict(clock=3, note='플레이어의 칼이 빛으로 사라진다 (엔딩 593)')
# 엔딩 바로 앞의 장면(last). 장면의 틱에 맞춰 가므로 시계의 한도(catch)를 크게 준다: 화면이 멎었다 풀려도 카메라와 어긋나지 않는다
_glow = lambda n: [dict(frag=f'{n}_a', out='half', size=(320, 180)), dict(frag=f'{n}_b', out='glow', size=(320, 180), more={'Half': 'half'})]
EFFECTS |= {
    'last_back': dict(clock=60, catch=20, note='카메라가 뒤로 던져진다(last 7 ~ 17): 화면 바깥쪽이 방사형으로 늘어나고, 처음 세 틱은 가장자리가 보랏빛'),
    'last_rush': dict(clock=60, catch=20, note='위에서 본 여덟(last 30 ~ 37): 둘레가 어두워지고, 33 부터 가운데로 달려들 때 가운데를 향한 줄무늬가 네 틱 동안 커진다'),
    'last_bloom': dict(clock=60, catch=20, pre=_glow('last_bloom'), more={'Glow': 'glow'}, note='위에서 본 빛의 꽃(last 37 ~ 53): 진홍과 흰빛 둘레의 은은한 빛, 꽃잎이 벌어질 때 번지는 빛, 흩어질 때 화면 밖으로 달리는 가는 고리'),
    'last_ink': dict(depth=True, clock=60, catch=20, pre=_glow('last_ink'), more={'Glow': 'glow'}, note='마지막 베기(last 97 ~ 103): 하얀 한 틱, 그 뒤로 먹과 진홍의 판화. 흰 것은 그의 칼과 벤 자국뿐이다'),
    'last_ask': dict(depth=True, note='찔렀는가(last 80 ~ 84): 하얀 종이 위의 먹빛 두 사람과, 그녀의 손에서 둘을 지나 화면 끝까지 가는 자줏빛 한 줄'),
}
TEXTURES = {}
