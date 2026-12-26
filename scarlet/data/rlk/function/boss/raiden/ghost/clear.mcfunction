# tools/build_raiden_ghost.mjs 가 쓴다. 손으로 고치지 않는다
# 허물을 모두 지우고 시계를 멈춘다
kill @e[type=minecraft:item_display,tag=rlk_rd_gh]
schedule clear rlk:boss/raiden/ghost/tick
