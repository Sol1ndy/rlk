# round Z (레인 ZC). 실행자 없음: 표시가 있는 틱에 sh_tick · ec_tick 이 `schedule … 1t` 로 예약한다 = 같은 서버 틱의 끝(모든 틱 함수 뒤, 엔티티가
# 움직이기 전; char/motion/ride/late 와 같은 자리). 그 틱의 뒤쪽에서 시작된 연출 카메라 잠금(아바타가 줄어듦)도 같은 틱에 본다.
execute unless entity @e[type=minecraft:block_display,tag=rlk_krd,limit=1] run return 0
execute store result score #krdSc tmp run attribute @e[type=minecraft:mannequin,tag=rlk_av,limit=1] minecraft:scale get 1000
scoreboard players set #krdOn tmp 0
execute as @e[type=minecraft:block_display,tag=rlk_krd,limit=1] on vehicle run scoreboard players set #krdOn tmp 1
execute unless score #krdSc tmp matches 1000 run return run function rlk:char/krd/held
execute if score #dgCr cb matches 1 run return run function rlk:char/krd/held
execute if score #krdOn tmp matches 0 run function rlk:char/krd/on
