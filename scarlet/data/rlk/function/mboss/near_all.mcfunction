# Combat overhaul C (rlk:tick right after mboss/main, only while the perfect-dodge window is open and the fight is live and
# not paused: #dgOpen cb 1, the dodge started this tick or the #dgPW - 1 before, so the body has already moved 1-3 b): every dodgeable hazard in its active window that did not hit
# is tested once more at the dodge's start (hz/near): a contact there is judged as a perfect dodge (never damage).
execute if score #mbHzOn mb matches 1 as @e[type=minecraft:marker,tag=rlk_mb_hz] at @s rotated as @s run function rlk:mboss/hz/near
