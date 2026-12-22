# Per-fight constants from rlk:mboss cur (read by hurt, the shells and the libraries).
scoreboard players set #mbKilled mb 0
scoreboard players set #mbPause mb 0
# the 3 s of rest after a rejoin (mboss/world) belong to the fight they began in, not to the next one (rlk:reset right after a rejoin)
scoreboard players set #mbRj mb 0
scoreboard players set #mbNoLeash mb 0
# hr FN-f: no fight starts with the module's bars-off flag (mboss/bars_off / bars_on; world skips mboss/bars while it is 1)
scoreboard players set #mbBarOff mb 0
# combat overhaul C: the framework draws the unparriable warning glint (np_glint / np_glint_here) unless the module sets #mbNpOwn 1 at its spawn
scoreboard players set #mbNpOwn mb 0
# hr FN-bal (hr_design §1.3): no fight starts with a module's balance-off flag (#mbBalOff 1: bal/boss/may refuses balance damage)
scoreboard players set #mbBalOff mb 0
execute store result score #mbId mb run data get storage rlk:mboss cur.n
execute store result score #mbDmgMul mb run data get storage rlk:mboss cur.dmgMul
execute store result score #mbIntro mb run data get storage rlk:mboss cur.intro
execute store result score #mbDeath mb run data get storage rlk:mboss cur.death
# every hit is physical in this pack (#mbEl = the hazard / projectile default kind: 0)
scoreboard players set #mbEl mb 0
execute store result score #mbAtk mb run data get storage rlk:mboss cur.atk
# fixed stats: the second damage factor (x atkMul / 100 in mboss/hurt; it stands for roguelike/'s attacker-level factor)
execute store result score #mbAtkMul mb run data get storage rlk:mboss cur.atkMul
execute unless score #mbAtkMul mb matches 1.. run scoreboard players set #mbAtkMul mb 100
# chapter mode (AZ-CM): #mbMode from cur.kind, the fight arena and its radii; per-fight chapter state
scoreboard players set #mbMode mb 0
execute if data storage rlk:mboss cur{kind:"chapter"} run scoreboard players set #mbMode mb 1
# special bosses (Tachy S1) fight in chapter mode too; #mbKind = 0 mid, 1 chapter, 2 special (wording only)
execute if data storage rlk:mboss cur{kind:"special"} run scoreboard players set #mbMode mb 1
scoreboard players set #mbKind mb 0
execute if data storage rlk:mboss cur{kind:"chapter"} run scoreboard players set #mbKind mb 1
execute if data storage rlk:mboss cur{kind:"special"} run scoreboard players set #mbKind mb 2
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
execute if score #mbAr mb matches 0 run scoreboard players set #mbArW10 mb 210
execute if score #mbAr mb matches 0 run scoreboard players set #mbArS10 mb 190
execute if score #mbAr mb matches 5 run scoreboard players set #mbArW10 mb 250
execute if score #mbAr mb matches 5 run scoreboard players set #mbArS10 mb 230
scoreboard players set #mbLost mb 0
scoreboard players set #mbFloor mb 0
scoreboard players set #mbFloorHit mb 0
scoreboard players set #mbCine mb 0
scoreboard players set #mbPoolPct mb 100
scoreboard players set #mbRamp mb 0
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
scoreboard players set #mbPart mb 0
scoreboard players set #mbQi mb 0
data remove storage rlk:mboss lv
data remove storage rlk:mboss px
data remove storage rlk:mboss push
data modify storage rlk:mboss sub set value []
data modify storage rlk:mboss extra set value []
function rlk:mboss/player_reset
function rlk:mboss/opts_reset
