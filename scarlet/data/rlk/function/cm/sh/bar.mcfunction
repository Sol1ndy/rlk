# 방패 내구도 바(체력바 아래, 하늘색)
scoreboard players operation #w tmp = @s cmSh
scoreboard players operation #w tmp *= #hb80 tmp
scoreboard players operation #w tmp /= @s cmShM
execute if score #w tmp matches ..0 run scoreboard players set #w tmp 0
# round Z (레인 ZM): 너비가 바뀐 틱에만 쓴다(디스플레이 NBT 쓰기는 값이 같아도 엔티티 전체를 읽고 다시 싣는다). 마지막으로 쓴 너비 = cmShW(없으면 한 번 쓴다)
execute if score @s cmShW = #w tmp run return 0
scoreboard players operation @s cmShW = #w tmp
execute on passengers if entity @s[tag=rlk_cmshbar] store result entity @s transformation.scale[0] float 0.01 run scoreboard players get #w tmp
