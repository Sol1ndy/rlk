# 1 when no arena job runs, the box of rd_plane is loaded, the stamp is "rd_plane@1:still" and the sentinel is right.
# Otherwise fail, after making sure a job runs: a wrong / missing version -> build; the right version in another
# look -> the default look job; built but not loaded -> a verify job (waits for the chunks). While another
# arena's job runs nothing starts. Run in minecraft:overworld.
execute if score #mbArBuild mb matches 1.. run return fail
execute unless data storage rlk:mboss {built_rd_plane:"rd_plane@1:still"} run function rlk:mboss/arena/rd_plane/restore
execute unless data storage rlk:mboss {built_rd_plane:"rd_plane@1:still"} run return fail
execute unless function rlk:mboss/ar/rd_plane/loaded run function rlk:mboss/arena/rd_plane/verify
execute if score #mbArBuild mb matches 1.. run return fail
execute unless block 280 199 440 minecraft:light_blue_stained_glass run function rlk:mboss/arena/rd_plane/build
execute if score #mbArBuild mb matches 1.. run return fail
return 1
