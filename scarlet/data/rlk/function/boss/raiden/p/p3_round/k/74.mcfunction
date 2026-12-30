# 패턴 56 등을 맞대고: 74틱
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h4,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap_big
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h4,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
function rlk:boss/raiden/rig3/volt/v_h/off
