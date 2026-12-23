# 주인을 잃은 앉은 자리(넘어진 채 쓰러진 적)를 치운다 (실행자 없음; mob/hb_cleanup 과 같은 때)
execute as @e[type=minecraft:block_display,tag=rlk_kd_seat] unless function rlk:mob/kd/ridden run kill @s
