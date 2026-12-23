# ar FN-1 (scratchpad ar/contract.md 3.1): the rest of mboss/hurt for a Bond-of-Life hit, @s = its hazard marker or
# projectile prop (mbBol 1..100; #mbBolIn = mbBol for this call). The raw damage x #mbBolRe mb / 100 (the module's
# multiplier, unset = 100) before the hit; after a hit that reached the player (not dodged; a refused one never gets
# here) #mbHitBol mb = mbBol (the module reads and clears it). #mbBolIn is gone again afterwards.
scoreboard players operation #mbBolIn mb = @s mbBol
execute unless score #mbBolRe mb matches 0.. run scoreboard players set #mbBolRe mb 100
scoreboard players operation #cmDmg tmp *= #mbBolRe mb
scoreboard players operation #cmDmg tmp /= #c100 mb
execute if score #cmDmg tmp matches ..0 run scoreboard players set #cmDmg tmp 1
# fixed stats: x the entry's atkMul / 100 (it stands for roguelike/'s attacker-level factor; the player's fixed defence
# follows in player/take_damage)
scoreboard players operation #cmDmg tmp *= #mbAtkMul mb
scoreboard players operation #cmDmg tmp /= #c100 mb
scoreboard players operation #cmKB tmp = #mbKB mb
kill @e[tag=rlk_plkb_source]
execute if score #cmKB tmp matches 1.. run function rlk:mboss/kb_src
# combat overhaul C: the hit context for player/def/judge (boss class; kind 1 direct / sector / line / disc, 2 projectile,
# 3 ring / full / mask; #mbNoDodge = no dodge and no i-frames, #mbNoParry = unparriable), the attacker = the boss body
function rlk:mboss/hurt_ctx
# 넘어뜨리는 세기: player/hit_in 이 읽고 0 으로 되돌린다. 매번 여기서 정하므로 앞 타격의 값이 남지 않는다(직접 타격 · 투사체 = 0)
scoreboard players operation #hitStr sk = #mbStrIn mb
execute as @a[tag=player,limit=1] run function rlk:player/hit_in
scoreboard players set #mbNoParry mb 0
scoreboard players set #mbNRNow mb 0
kill @e[tag=rlk_plkb_source]
scoreboard players set #mbKBDir mb 0
function rlk:mboss/hurt_ev
execute if score #dodged tmp matches 0 run scoreboard players operation #mbHitBol mb = #mbBolIn mb
scoreboard players reset #mbBolIn mb
