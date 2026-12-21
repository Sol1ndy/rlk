# Rebuild hr_field (a sliced job) and look at it from its arrival spot (not during a fight; the job's done releases the
# forceload again when no fight runs).
execute if score #mbOn mb matches 1 run return run tellraw @s [{text:"[보스] ",color:"#E0703A",bold:true},{text:"전투 중에는 쓸 수 없습니다.",color:"gray",bold:false}]
function rlk:mboss/ar/hr_field/fl_on
execute in minecraft:overworld run function rlk:mboss/arena/hr_field/rebuild
execute in minecraft:overworld run tp @s 880.5 201 31.5 180 0
function rlk:view/sync
tellraw @s [{text:"[보스] ",color:"#E0703A",bold:true},{text:"경기장 hr_field 을(를) 다시 짓는 중입니다(여러 틱; 다 지으면 강제 로드를 풉니다).",color:"gray",bold:false}]
