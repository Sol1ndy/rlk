# 스킬과 넉다운의 이동 (@s = 플레이어). 입력: #spV sk 한 틱의 거리(칸 × 1000, 음수 = 뒤로) · #spN sk 틱. 몸이 보는 방향, 다음 틱부터 움직인다
# (player/tick → player/step_move_tick: 벽 · 보스의 몸 1.6칸 앞에서 멈추고 단차를 오르지 않는다)
execute store result score #cx tmp run data get entity @e[tag=rlk_body,limit=1] Pos[0] 100
execute store result score #cz tmp run data get entity @e[tag=rlk_body,limit=1] Pos[2] 100
function rlk:player/dash_lookvec
function rlk:player/dash_norm
execute if score #spV sk matches ..-1 run scoreboard players operation #ux tmp *= #neg1 tmp
execute if score #spV sk matches ..-1 run scoreboard players operation #uz tmp *= #neg1 tmp
scoreboard players operation #n sk = #spV sk
execute if score #n sk matches ..-1 run scoreboard players operation #n sk *= #neg1 tmp
scoreboard players operation @s dashDX = #ux tmp
scoreboard players operation @s dashDX *= #n sk
scoreboard players operation @s dashDX /= #100 tmp
scoreboard players operation @s dashDZ = #uz tmp
scoreboard players operation @s dashDZ *= #n sk
scoreboard players operation @s dashDZ /= #100 tmp
scoreboard players operation @s dashUX = #ux tmp
scoreboard players operation @s dashUZ = #uz tmp
scoreboard players operation @s stepT = #spN sk
scoreboard players set @s dashUpN 1
