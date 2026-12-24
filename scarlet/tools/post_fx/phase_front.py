"""페이즈 전환 장면의 앞부분(cs1 0~603틱)이 거는 화면 효과."""

EFFECTS = {
    # 칼이 맞부딪힌 자리의 별빛과 가로로 번지는 빛줄기, 두 사람을 물들이는 금빛, 번개와 불티. 그 자리가 화면 가운데에 오는 동안만 건다(10~33틱).
    # clock: 데우기(0~1틱)와 본 장면(10틱) 사이의 9틱보다 짧고, 그림이 잠깐 끊겨도 별빛이 다시 터지지 않을 만큼 길다
    'cs1_clash': dict(depth=True, clock=6, note='cs1: 칼과 칼이 맞물린 순간'),
    # 얼굴을 가까이 잡는 컷의 렌즈: 가까운 사람만 또렷하고 뒤는 흐리게 번진다(흐린 뒤는 작은 그림에 먼저 그린다)
    'cs1_close': dict(depth=True, pre=[dict(frag='cs1_close_far', out='far', size=(640, 360))], more={'Far': 'far'}, note='cs1: 가까이 잡는 컷의 렌즈'),
    # 갓 밑(S10, 500~639틱)을 잡는 컷의 렌즈: 화면 가운데를 2.2배로 당기고, 챙의 끝에 어두운 테를 두르고, 얼굴과 소매를 보랏빛 그늘에 둔다. 장면 카메라는 플레이어의 시야각을 그대로 써서 렌즈를 따로 바꿀 수 없다
    'cs1_under': dict(depth=True, pre=[dict(frag='cs1_under_far', out='far', size=(640, 360)), dict(frag='cs1_under_rim', out='rim1', size=(480, 270)),
                                       dict(frag='cs1_under_rim2', out='rim', size=(480, 270), more={'Rim1': 'rim1'})],
                      more={'Far': 'far', 'Rim': 'rim'}, note='cs1: 갓 밑을 당겨 잡는 렌즈'),
}
