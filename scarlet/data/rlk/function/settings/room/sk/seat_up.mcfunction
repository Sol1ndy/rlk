# 템페스트에서 몸이 사라져 있는 동안의 높이 (settings/room/sk/seat): 28틱의 0에서 58틱의 2.5칸까지 고르게
scoreboard players operation #wkM tmp = #t sk
scoreboard players remove #wkM tmp 28
scoreboard players set #wkN2 tmp 83
scoreboard players operation #wkM tmp *= #wkN2 tmp
