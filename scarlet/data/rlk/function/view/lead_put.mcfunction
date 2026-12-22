# rlk:pos q 가 빈자리면 아바타를 그리로 (아무나): #lok view 1 = 옮겼음
scoreboard players set #lok view 0
scoreboard players set #lb view 0
# 발 높이의 소수부 × 10000: 흙길(15/16칸) 위에 서 있으면 옆 칸의 흙길은 벽이 아니다
execute store result score #lf view run data get storage rlk:pos q[1] 10000
scoreboard players operation #lf view %= #c10000 view
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:view/lead_go
