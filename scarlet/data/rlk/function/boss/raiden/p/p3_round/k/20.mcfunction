# 패턴 56 등을 맞대고: 20틱
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
function rlk:boss/raiden/rig3/volt/v_h/off
