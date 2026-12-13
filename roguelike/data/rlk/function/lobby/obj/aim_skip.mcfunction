# lobby/obj/aim_step 에서: 이 자리의 4.5칸 안에 로비 오브젝트가 없다 → 레이의 다음 9걸음을 건너뛴다(걸음 수 #lray 는 그대로 센다, 끝은 50)
scoreboard players add #lray lob 10
execute if score #lray lob matches 50.. run return run scoreboard players set #lray lob 50
execute positioned ^ ^ ^3.5 run function rlk:lobby/obj/aim_step
