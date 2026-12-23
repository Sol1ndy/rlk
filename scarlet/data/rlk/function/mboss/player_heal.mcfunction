# From player/heal, its first line (@s = player, #heal tmp >= 1), only while a fight is live (#mbLive 1).
# The healing received is x #mbHealPct % (set by the module, 100 = unchanged; rounded half up), at least 1.
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp *= #mbHealPct mb
execute unless score #mbHealPct mb matches 100 run scoreboard players add #heal tmp 50
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp /= #c100 mb
execute if score #heal tmp matches ..0 run scoreboard players set #heal tmp 1
