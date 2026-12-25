# 퍼펙트 패링이 풀린 뒤의 금빛 번개, 6~15틱(위치 = 접점; player/def/beat/p/clock): 접점을 지나 위에서 땅까지, 몸 옆을 돌아 나가는 고리, 땅 위를 기는
# 가지, 뒤로 밀려난 공격자의 몸(g/p_bolts: 두 틱마다 새 모양). 억새 끝에 남는 작은 불씨
function rlk:player/def/fx/g/p_bolts
execute at @e[tag=rlk_body,limit=1] run particle minecraft:dust{color:[1.0,0.62,0.18],scale:0.45} ~ ~0.55 ~ 1.1 0.12 1.1 0 2 force @a[tag=player]
execute if score #btA cb matches 7 run playsound minecraft:entity.firework_rocket.twinkle_far player @a[tag=player] ~ ~ ~ 0.42 1.8
