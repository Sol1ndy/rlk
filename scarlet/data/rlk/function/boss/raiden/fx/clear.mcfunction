# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 라이덴의 효과를 모두 지운다: 조각 · 궤적 · 예고의 별. 시계도 멈춘다(새 효과는 저마다 시계를 다시 돌린다)
kill @e[tag=rlk_rd_fx]
kill @e[type=minecraft:item_display,tag=rlk_rd_lc]
schedule clear rlk:boss/raiden/fx/e/world
function rlk:player/def/fx/g/clear_w
kill @e[tag=rlk_rd_f3]
schedule clear rlk:boss/raiden/fx/e/p3/clock
