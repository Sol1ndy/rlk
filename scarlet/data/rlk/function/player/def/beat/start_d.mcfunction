# 퍼펙트 닷지의 박자를 시작한다 (@s = 플레이어; player/def/fx/pd = pd_go, 닷지 한 번에 한 번; 태그 rlk_hc_atk = 공격한 적).
# 사용자(12-24, 참고 영상): 「적 공격이 닿기 직전 닷지를 하면 약간의 슬로우 모션이 발생하고 붉은색 이펙트에 휩싸이면서 공격을 피해야」. 시간표(실제 틱,
# 0 = 맞았을 틱): 세계는 0 · 4 · 8틱(×1/4) · 10 · 12틱(×1/2)에만 돌고 12틱부터 제 속도다(멈춘 틱 1 2 3 5 6 7 9 11 = 여덟, 느린 화면 0.6초).
# 아바타(클립 pdodge): 0~2 곧바로 박차고 떠오름 → 3~9 공중에 떠서 천천히 넘어감(등을 젖히고 두 팔을 벌린 채) → 10~13 휙 돌아 → 14 착지 → 18 준비
# 자세. 몸은 누르고 있는 쪽(키가 없으면 적의 반대쪽: player/dodge/way)으로 1.62칸: 0~2에 0.96칸, 3~9에 천천히 0.31칸, 10~12에 0.35칸(player/dodge/speed5 · drift). 1~19틱 동안(넘는 동작이 끝날 때까지) 맞지 않는다(그 사이의
# 세계 틱 열하나). 24틱에 끝. 느린 세계가 끊기지 않고 이어 움직이는 것은 beat/st/*. #btOn tmp 0 이면 세계를 멈추지 않고 효과만
execute if score #btK cb matches 1.. run function rlk:player/def/beat/end
scoreboard players set #btK cb 2
scoreboard players set #btA cb 0
scoreboard players set #btAct cb 0
tag @e[tag=rlk_hc_atk,limit=1] add rlk_bt_atk
# 아바타: 그 틱에 바로 가는 쪽으로 넘는 동작(player/dodge/way: 클립 pdodge 와 그 앞 · 왼쪽 · 오른쪽)과 진홍으로 물든 몸
function rlk:char/motion/beat/dodge
# 모습(잿빛 화면 · 조각 · 소리)의 0틱(그 뒤 매 틱: beat/d/clock)
function rlk:player/def/fx/pd_tick
