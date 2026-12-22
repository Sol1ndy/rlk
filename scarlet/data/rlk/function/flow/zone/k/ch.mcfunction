# (매크로 x y z zn) 추격 좀비: 바닐라 AI 로 쫓고(낮에도 타지 않음), 맨손. 치는 것은 흐름의 타격(flow/tr/ch: 가까이 오면 멈춰 예고 뒤 벤다)이라
# 바닐라 공격력은 0
$summon minecraft:zombie $(x) $(y) $(z) {Tags:["rlk_fl_placeholder","rlk_fl_new","rlk_fl_ch","rlk_fl_z$(zn)"],PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",attributes:[{id:"minecraft:spawn_reinforcements",base:0.0d},{id:"minecraft:attack_damage",base:0.0d}]}
