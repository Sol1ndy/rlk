"""번개의 소리: 이름은 계약(api.SOUNDS)의 것 그대로 두고, 전투의 박자를 덮는 것만 여기서 다른 바닐라 소리로 바꾼다.

잰 값(파일의 평균, 부른 뒤 0~100 · 100~250 · 250~500 · 500~1000 ms 의 크기): lightning_bolt.impact 는 높이를 1.9 까지 올려도 폭발의 꼬리가
-26 · -25 · -28 · -37 dB 로 반 초 동안 그대로라, 타가 5틱(250 ms)마다 오면 한 덩어리의 울림이 되어 strike(-25 dB, 40 ms)의 박자가 묻힌다.
item.trident.thunder 는 가장 큰 곳이 1.2초 뒤, lightning_bolt.thunder 는 0.4~1초 뒤이고 둘 다 7초가 넘는다. block.amethyst_block.* 는 홍련의 소리다.
그래서 박자를 만드는 소리는 바로 터지고 바로 끝나는 것(폭죽의 탁 터지는 소리를 높인 것 · 오프닝의 번개가 쓰는 벌침 소리)으로 하고,
벼락의 폭발은 그 밑에 아주 작게만 깐다. 여기 없는 이름은 계약의 표를 그대로 쓴다."""
CRACK, CLAP, TICK = 'entity.firework_rocket.blast', 'entity.firework_rocket.large_blast', 'entity.bee.sting'
BOLT, ROLL, HISS = 'entity.lightning_bolt.impact', 'entity.lightning_bolt.thunder', 'block.redstone_torch.burnout'

OVER = {
    'charge': ((HISS, 0.22, 1.9), (TICK, 0.3, 2.0)),                                                     # 날에 번개가 붙는다: 지직
    'zap': ((CRACK, 0.5, 1.9), (TICK, 0.35, 2.0), (BOLT, 0.05, 2.0)),                                    # 묶음 안의 타: 탁
    'zap_big': ((CLAP, 0.4, 1.5), (CRACK, 0.6, 1.5), (BOLT, 0.12, 1.7)),                                 # 묶음의 끝 · 홀로 선 타
    'blink_out': (('item.trident.throw', 0.6, 1.45), (CRACK, 0.35, 2.0)),
    'blink_in': (('entity.ender_dragon.flap', 0.22, 1.75), (CRACK, 0.55, 1.7), (BOLT, 0.07, 1.8)),
    'sky': ((CLAP, 0.95, 0.9), (BOLT, 0.55, 1.2), (ROLL, 0.25, 1.8)),                                    # 닿는 순간이 가장 크고 뒤에 짧게 구른다
    'lance_form': ((HISS, 0.16, 1.6), (TICK, 0.3, 1.6)),
    'lance': (('item.trident.throw', 0.8, 1.2), (CRACK, 0.45, 1.8)),
    'lance_hit': (('item.trident.hit', 0.7, 1.4), (CRACK, 0.6, 1.6), (BOLT, 0.1, 1.8)),
    'run': ((CLAP, 0.4, 1.2), (HISS, 0.3, 1.3), ('item.trident.riptide_2', 0.3, 1.4)),                   # 바닥을 달리는 번개: 터지고 지지직 끌린다
    'turn': (('block.anvil.land', 0.35, 1.7), (CRACK, 0.6, 1.5), (BOLT, 0.1, 1.8)),
}


def table(api):
    """계약의 이름 순서대로 {이름: 소리들}. 모르는 이름을 바꾸려 하면 멈춘다."""
    assert set(OVER) <= set(api.SOUNDS), sorted(set(OVER) - set(api.SOUNDS))
    return {k: OVER.get(k, v) for k, v in api.SOUNDS.items()}
