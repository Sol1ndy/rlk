# 퍼펙트 패링의 박자를 시작한다 (@s = 플레이어, at 몸 eyes; player/def/fx/p3 = par3_go, 한 F 에 한 번; 태그 rlk_hc_atk = 공격한 적).
# 시간표(실제 틱, 0 = 맞은 틱): 0 접점의 빛(가로로 뻗는 줄 · 별빛 · 불티) · 화면 효과 rlk:parry · 쨍 · 무기가 빛남 · 가드에서 쳐내기 시작 → 1 멈춤(히트
# 스톱) · 낮은 붐 → 2 쳐낸 자세(런지) · 공격자가 뒤로 젖혀짐 · 울림 → 3~5 멈춤 → 6 풀림(제 속도로 한 틱에): 불꽃 → 6~15 접점과 땅 · 공격자의 금빛
# 번개 → 8 화면 효과를 뺌 → 12 무기의 빛이 꺼짐 → 17 끝. 세계는 1~5틱 동안 멈추고(5틱) 그동안 플레이어는 맞지 않는다.
# 보스가 이어 치는 동안에도 똑같다: 다음 타가 그만큼(0.25초) 늦게 오므로 바로 이어서 막을 수 있다(사용자 12-30: 「퍼펙트 패링하는 부분만 봐서 맞춰. 닷지처럼 확실히 느려지지는 않는데 공격 간격이 늘어나긴 하는 것 같아」)
execute if score #btK cb matches 1.. run function rlk:player/def/beat/end
scoreboard players set #btK cb 1
scoreboard players set #btA cb 0
scoreboard players set #btAct cb 0
# 1 = 다음 타격의 별이 떴다: 공중의 번개는 그 별에 자리를 비운다(g/p_bolts, boss/scarlet/fx/p/glint {c:2})
scoreboard players set #btCue cb 0
tag @e[tag=rlk_hc_atk,limit=1] add rlk_bt_atk
# 접점(검이 만난 자리: 머리 위, 적 쪽 0.75칸, 오른쪽으로 0.35칸)을 표식으로 남긴다: 0틱의 빛 · 6틱의 불꽃 · 번개가 같은 자리. round W(검토 T3-07):
# 머리 높이 · 적과 아바타 사이의 줄 위에서는 카메라(아바타 뒤)에서 별빛 대부분이 아바타의 머리에 가렸다
execute if entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ ~1.5 ~ facing entity @e[tag=rlk_hc_atk,limit=1] eyes positioned ^-0.35 ^0.45 ^0.75 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_bt_pt","rlk_pet"]}
execute unless entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ~ ~1.5 ~ positioned ^-0.35 ^0.45 ^0.75 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_bt_pt","rlk_pet"]}
execute at @e[type=minecraft:marker,tag=rlk_bt_pt,limit=1] run function rlk:player/def/fx/p3_at
execute as @a[tag=player,limit=1] run function rlk:view/post/parry
# 아바타: 쳐내는 동작(클립 pparry)과 무기의 노란 빛
function rlk:char/motion/beat/parry
