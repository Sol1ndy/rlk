# 3단계(퍼펙트) 패링 효과 (@s = 플레이어, at 몸 eyes; 태그 rlk_hc_atk = 공격한 적): 박자를 시작한다(player/def/beat/start_p). 접점의 불티와
# 쨍 소리, 가로로 뻗는 빛 · 별빛 · 튀는 불티(p3_at), 화면 가장자리의 방사 흐림과 접점의 주황빛(화면 효과 rlk:parry, 0~8틱) → 2틱 울림(p3_star) →
# 6틱 풀림의 불꽃과 소리(p3_shatter), 6~15틱 접점 · 땅 · 공격자의 금빛 번개(p3_bolt); 무기의 노란 빛과 쳐내는 동작은 char/motion/beat/*.
# 시점은 건드리지 않는다(멈춤이 타격감을 준다)
function rlk:player/def/beat/start_p
