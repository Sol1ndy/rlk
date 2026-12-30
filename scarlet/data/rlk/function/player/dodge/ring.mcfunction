# 닷지는 시계의 고리(라이덴의 마지막 10 %: boss/raiden/clock) 안에서 끝난다 (@s = 플레이어, player/dodge/step). 가운데 = 마커 rlk_rd_ring. 이번 틱의 이동이 끝나는
# 자리가 가운데에서 1.1칸 밖이고 밖으로 나가는 이동이면, 이번 틱은 움직이지 않고 동작을 끝낸다(player/dodge/stop). 안쪽으로 돌아가는 이동은 그대로다
# 이번 틱의 이동(칸 × 1000) = 단위 × 100 × #dgSp / 100
scoreboard players operation #bqx tmp = @s dashUX
scoreboard players operation #bqx tmp *= #dgSp tmp
scoreboard players operation #bqx tmp /= #100 tmp
scoreboard players operation #bqz tmp = @s dashUZ
scoreboard players operation #bqz tmp *= #dgSp tmp
scoreboard players operation #bqz tmp /= #100 tmp
# 가운데에서 본 아바타(칸 × 1000)
execute store result score #bax tmp run data get entity @e[tag=rlk_rd_ring,limit=1] Pos[0] 1000
execute store result score #baz tmp run data get entity @e[tag=rlk_rd_ring,limit=1] Pos[2] 1000
execute store result score #bhx tmp run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
execute store result score #bhz tmp run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
scoreboard players operation #bhx tmp -= #bax tmp
scoreboard players operation #bhz tmp -= #baz tmp
# 밖으로 나가는가: (아바타 − 가운데) · 이동 > 0
scoreboard players operation #bdt tmp = #bhx tmp
scoreboard players operation #bdt tmp *= #bqx tmp
scoreboard players operation #bkk tmp = #bhz tmp
scoreboard players operation #bkk tmp *= #bqz tmp
scoreboard players operation #bdt tmp += #bkk tmp
execute if score #bdt tmp matches ..0 run return 0
# 끝나는 자리에서 가운데까지의 제곱 > 1.1² × 10⁶
scoreboard players operation #bhx tmp += #bqx tmp
scoreboard players operation #bhz tmp += #bqz tmp
execute unless score #bhx tmp matches -8000..8000 run return 0
execute unless score #bhz tmp matches -8000..8000 run return 0
scoreboard players operation #bdt tmp = #bhx tmp
scoreboard players operation #bdt tmp *= #bhx tmp
scoreboard players operation #bkk tmp = #bhz tmp
scoreboard players operation #bkk tmp *= #bhz tmp
scoreboard players operation #bdt tmp += #bkk tmp
execute if score #bdt tmp matches 1210000.. run function rlk:player/dodge/stop
