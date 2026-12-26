# (매크로 x y z yaw: 맵의 spawn) Z0 허수아비: 스폰에서 보는 쪽으로 5칸 앞 바닥 칸에, 그 청크가 읽혀 있을 때만. AI 없음 · 치지 않음 · 호박 머리,
# 체력 200 을 flow/tick 이 1초마다 채운다(좌클릭 공격 연습 상대)
$execute in minecraft:overworld positioned $(x) $(y) $(z) rotated $(yaw) 0 positioned ^ ^ ^5 unless loaded ~ ~ ~ run return 0
# 눈앞에서 생기지 않게: 플레이어가 그 둘레를 떠난 뒤에
$execute in minecraft:overworld positioned $(x) $(y) $(z) if entity @e[tag=rlk_body,distance=..14,limit=1] run return 0
$execute in minecraft:overworld positioned $(x) $(y) $(z) rotated $(yaw) 0 positioned ^ ^ ^5 align xz positioned ~0.5 ~ ~0.5 run summon minecraft:zombie ~ ~ ~ {Tags:["rlk_fl_placeholder","rlk_fl_new","rlk_fl_dm","rlk_fl_z0"],NoAI:1b,equipment:{head:{id:"minecraft:carved_pumpkin",count:1}},drop_chances:{head:0.0f},PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",attributes:[{id:"minecraft:spawn_reinforcements",base:0.0d}]}
execute as @e[tag=rlk_fl_new] at @s run function rlk:flow/zone/new
