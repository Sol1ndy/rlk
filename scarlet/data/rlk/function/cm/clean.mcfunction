# round Z (레인 ZM) 1: 박자가 세계를 멈춘 틱(#btHold cb 1)에는 cm/world 가 돌지 않아 어떤 리그도 rlk_cmsync 를 받지 못한다. 그 틱에 아래 정리가 돌면
# 살아 있는 몹의 모습 · 예고선 · 모으던 화염구가 전부 「주인 없음」으로 처리된다(쓰러지는 모습 → 14틱 뒤 다시 만들어짐). 멈춘 틱에는 적 쪽이 한 틱도 가지 않으므로 정리도 쉰다
execute if score #btHold cb matches 1 run return 0
# round Z (레인 ZM) 2: 아래 줄들은 「표시 없는 rlk_cmlink」(주인이 사라진 것 · 쓰러지는 중인 리그 · 포자 주머니)가 있을 때만 일을 한다. 하나도 없으면
# (그리고 마지막으로 본 지 40틱이 지났으면: 가장 긴 쓰러지는 연출은 28틱(rv)이라, 살아 있는 두뇌가 표시를 붙여 주는 쓰러지는 리그도 그 안에 끝난다) 엔티티 전체를 30번 넘게 훑지 않고 이번 틱 표시만 지운다
execute if score #cmClT tmp matches 1.. run scoreboard players remove #cmClT tmp 1
execute if entity @e[tag=rlk_cmlink,tag=!rlk_cmsync,limit=1] run scoreboard players set #cmClT tmp 40
execute unless score #cmClT tmp matches 1.. run return run tag @e[tag=rlk_cmsync] remove rlk_cmsync
execute as @e[tag=rlk_pc_anchor,tag=!rlk_cmsync,tag=!rlk_pc_dying] at @s run function rlk:cm/pc/rig/die
execute as @e[tag=rlk_pc_anchor,tag=rlk_pc_dying] at @s run function rlk:cm/pc/rig/death_tick
execute as @e[tag=rlk_rv_anchor,tag=!rlk_cmsync,tag=!rlk_rv_dying] at @s run function rlk:cm/rv/rig/die
execute as @e[tag=rlk_rv_anchor,tag=rlk_rv_dying] at @s run function rlk:cm/rv/rig/death_tick
execute as @e[tag=rlk_cs_anchor,tag=!rlk_cmsync,tag=!rlk_cs_dying] at @s run function rlk:cm/cs/rig/die
execute as @e[tag=rlk_cs_anchor,tag=rlk_cs_dying] at @s run function rlk:cm/cs/rig/death_tick
function rlk:cm/c3/clean
execute as @e[tag=rlk_ci_anchor,tag=!rlk_cmsync,tag=!rlk_ci_dying] at @s run function rlk:cm/ci/rig/die
execute as @e[tag=rlk_ci_anchor,tag=rlk_ci_dying] at @s run function rlk:cm/ci/rig/death_tick
execute as @e[tag=rlk_cc_anchor,tag=!rlk_cmsync,tag=!rlk_cc_dying] at @s run function rlk:cm/cc/rig/die
execute as @e[tag=rlk_cc_anchor,tag=rlk_cc_dying] at @s run function rlk:cm/cc/rig/death_tick
execute as @e[tag=rlk_nj_anchor,tag=!rlk_cmsync,tag=!rlk_nj_dying] at @s run function rlk:cm/nj/rig/die
execute as @e[tag=rlk_nj_anchor,tag=rlk_nj_dying] at @s run function rlk:cm/nj/rig/death_tick
execute as @e[tag=rlk_kr_anchor,tag=!rlk_cmsync,tag=!rlk_kr_dying] at @s run function rlk:cm/kr/rig/die
execute as @e[tag=rlk_kr_anchor,tag=rlk_kr_dying] at @s run function rlk:cm/kr/rig/death_tick
function rlk:cm/c2/clean
execute as @e[tag=rlk_sw_anchor,tag=!rlk_cmsync,tag=!rlk_sw_dying] at @s run function rlk:cm/sw/rig/die
execute as @e[tag=rlk_sw_anchor,tag=rlk_sw_dying] at @s run function rlk:cm/sw/rig/death_tick
execute as @e[tag=rlk_ar_anchor,tag=!rlk_cmsync,tag=!rlk_ar_dying] at @s run function rlk:cm/ar/rig/die
execute as @e[tag=rlk_ar_anchor,tag=rlk_ar_dying] at @s run function rlk:cm/ar/rig/death_tick
execute as @e[tag=rlk_fm_anchor,tag=!rlk_cmsync,tag=!rlk_fm_dying] at @s run function rlk:cm/fm/rig/die
execute as @e[tag=rlk_fm_anchor,tag=rlk_fm_dying] at @s run function rlk:cm/fm/rig/death_tick
execute as @e[tag=rlk_im_anchor,tag=!rlk_cmsync,tag=!rlk_im_dying] at @s run function rlk:cm/im/rig/die
execute as @e[tag=rlk_im_anchor,tag=rlk_im_dying] at @s run function rlk:cm/im/rig/death_tick
execute as @e[tag=rlk_sh_anchor,tag=!rlk_cmsync,tag=!rlk_sh_dying] at @s run function rlk:cm/sh/rig/die
execute as @e[tag=rlk_sh_anchor,tag=rlk_sh_dying] at @s run function rlk:cm/sh/rig/death_tick
execute as @e[tag=rlk_cn_anchor,tag=!rlk_cmsync,tag=!rlk_cn_dying] at @s run function rlk:cm/cn/rig/die
execute as @e[tag=rlk_cn_anchor,tag=rlk_cn_dying] at @s run function rlk:cm/cn/rig/death_tick
# 주인(두뇌)이 사라진 모습/부착물 정리. 모습은 쓰러지는 모습을 보이며 사라짐
execute as @e[tag=rlk_cmlink,tag=!rlk_cmsync,tag=rlk_cmv] run function rlk:cm/vis_die
execute as @e[tag=rlk_cmfbh,tag=!rlk_cmsync] at @s run function rlk:cm/fb_fizzle
execute as @e[tag=rlk_cmcbw,tag=!rlk_cmsync] run function rlk:cm/wd_kill
kill @e[tag=rlk_cmlink,tag=!rlk_cmsync,tag=!rlk_sw_dying,tag=!rlk_ar_dying,tag=!rlk_fm_dying,tag=!rlk_im_dying,tag=!rlk_sh_dying,tag=!rlk_cn_dying]
tag @e[tag=rlk_cmsync] remove rlk_cmsync
