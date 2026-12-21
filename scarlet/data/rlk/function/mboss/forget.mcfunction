# The fight record and the test flags go (sp/won_kill, sp/won_cancel, cleanup: every end of a fight). roguelike/ cleared
# #mbTest / #mbForce / #mbLock at its run start / end; the scarlet/ pack has no run, so a test fight that ended by a death
# or a reset no longer leaves them set for the next real start.
data remove storage rlk:mboss cur
scoreboard players set #mbId mb 0
scoreboard players set #mbKilled mb 0
scoreboard players set #mbTest mb 0
scoreboard players set #mbForce mb 0
scoreboard players set #mbLock mb 0
