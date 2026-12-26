# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 라이덴의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다
execute unless entity @e[tag=rlk_rd_fx,limit=1] run return 0
# 퍼펙트로 막혀 세계가 멈춘 타의 궤적(막 · 테두리의 번개 · cut · slash)은 그 틱에 거둔다. 두 틱 안에 펴려고 불러 둔 조각도 함께: 접점의 빛(화면 효과 parry)이 옅은 막을 단단한 것처럼 비추어 주황빛 종이 띠가 된다
# 세계가 다시 간 뒤에 부르는 조각은 그 빛이 꺼진 뒤에 펴진다: 그대로 둔다(이어 치는 다음 타의 것이다)
execute if score #btK cb matches 1 if score #btA cb matches ..5 run kill @e[tag=rlk_rd_tr]
# 바닥을 달리는 번개가 플레이어를 지났다(가는 쪽의 뒤로 50칸에서 잰다): 여기서부터 카메라까지는 3.5칸뿐이라 반으로 낮고 가늘게
execute as @e[type=minecraft:item_display,tag=rlk_rd_fv,tag=rlk_rd_fl,tag=rlk_rd_fn] at @s positioned ^ ^ ^-50 if entity @e[tag=rlk_body,limit=1,distance=..50] run data modify entity @s transformation.scale set value [0.5f,0.5f,1f]
tag @e[type=minecraft:item_display,tag=rlk_rd_fv,tag=rlk_rd_fn] remove rlk_rd_fn
execute if score #btHold cb matches 1 run return run schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players remove @e[tag=rlk_rd_fx] rdm 1
# 번개: 이 모습의 틱이 다한 것을 다음 모습으로
execute as @e[type=minecraft:item_display,tag=rlk_rd_fv,scores={rdm=..0}] run function rlk:boss/raiden/fx/e/next
kill @e[tag=rlk_rd_fx,scores={rdm=..0}]
# 나오지 못한 궤적(그 사이에 패턴이 끊겼다)
kill @e[type=minecraft:text_display,tag=rlk_rd_tr,scores={rdm=12..55}]
# 조각의 걸음
execute if entity @e[tag=rlk_rd_fx,tag=!rlk_rd_tr,tag=!rlk_rd_fv,limit=1] run function rlk:boss/raiden/fx/e/fly
schedule function rlk:boss/raiden/fx/e/world 1t replace
