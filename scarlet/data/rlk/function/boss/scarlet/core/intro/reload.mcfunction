# /reload, a pause or a relog during the intro: straight to the end of E12 (standing, the sword drawn, the rock gone,
# music 1). In its replay (tests 30 / 35): the replay ends, the fight goes on.
execute if score #rp hr matches 1 run return run function rlk:boss/scarlet/core/replay/end
function rlk:boss/scarlet/seq/intro/cancel
function rlk:boss/scarlet/core/intro/done
