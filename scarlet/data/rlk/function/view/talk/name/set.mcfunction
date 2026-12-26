# nm.raw 에서: nm.n 이름 · #tkL 글자 수 · 줄에서의 폭의 빈칸 nm.lh(-반) nm.lb(-전부) nm.le(-나머지 반) · who.me 이름표의 글자열
scoreboard players set #tkMinus sk -1
data modify storage rlk:talk nm.n set value ""
data modify storage rlk:talk nm.s set value ""
scoreboard players set #tkL sk 0
scoreboard players set #tkW sk 0
scoreboard players set #tkX sk -12
execute store result score #tkY sk run data get storage rlk:talk nm.raw
execute if score #tkY sk matches 1.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 0 1
execute if score #tkY sk matches 1.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 2.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 1 2
execute if score #tkY sk matches 2.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 3.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 2 3
execute if score #tkY sk matches 3.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 4.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 3 4
execute if score #tkY sk matches 4.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 5.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 4 5
execute if score #tkY sk matches 5.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 6.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 5 6
execute if score #tkY sk matches 6.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 7.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 6 7
execute if score #tkY sk matches 7.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 8.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 7 8
execute if score #tkY sk matches 8.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 9.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 8 9
execute if score #tkY sk matches 9.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 10.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 9 10
execute if score #tkY sk matches 10.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 11.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 10 11
execute if score #tkY sk matches 11.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 12.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 11 12
execute if score #tkY sk matches 12.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 13.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 12 13
execute if score #tkY sk matches 13.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 14.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 13 14
execute if score #tkY sk matches 14.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 15.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 14 15
execute if score #tkY sk matches 15.. run function rlk:view/talk/name/add with storage rlk:talk nm
execute if score #tkY sk matches 16.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw 15 16
execute if score #tkY sk matches 16.. run function rlk:view/talk/name/add with storage rlk:talk nm
scoreboard players set #tkC sk 64
scoreboard players set #tkD sk 2
scoreboard players operation #tkM sk = #tkW sk
scoreboard players operation #tkH sk = #tkM sk
scoreboard players operation #tkH sk /= #tkC sk
scoreboard players operation #tkM sk %= #tkC sk
execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk
execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk
data modify storage rlk:talk nm.k set value "lb"
function rlk:view/talk/name/gap with storage rlk:talk nm
function rlk:view/talk/name/join with storage rlk:talk nm
scoreboard players operation #tkM sk = #tkW sk
scoreboard players operation #tkM sk /= #tkD sk
scoreboard players operation #tkH sk = #tkM sk
scoreboard players operation #tkH sk /= #tkC sk
scoreboard players operation #tkM sk %= #tkC sk
execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk
execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk
data modify storage rlk:talk nm.k set value "lh"
function rlk:view/talk/name/gap with storage rlk:talk nm
function rlk:view/talk/name/join with storage rlk:talk nm
scoreboard players operation #tkM sk = #tkW sk
scoreboard players operation #tkM sk /= #tkD sk
scoreboard players operation #tkM sk *= #tkMinus sk
scoreboard players operation #tkM sk += #tkW sk
scoreboard players operation #tkH sk = #tkM sk
scoreboard players operation #tkH sk /= #tkC sk
scoreboard players operation #tkM sk %= #tkC sk
execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk
execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk
data modify storage rlk:talk nm.k set value "le"
function rlk:view/talk/name/gap with storage rlk:talk nm
function rlk:view/talk/name/join with storage rlk:talk nm
scoreboard players operation #tkM sk = #tkX sk
scoreboard players operation #tkM sk /= #tkD sk
scoreboard players operation #tkH sk = #tkM sk
scoreboard players operation #tkH sk /= #tkC sk
scoreboard players operation #tkM sk %= #tkC sk
execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk
execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk
data modify storage rlk:talk nm.k set value "sh"
function rlk:view/talk/name/gap with storage rlk:talk nm
function rlk:view/talk/name/join with storage rlk:talk nm
scoreboard players operation #tkM sk = #tkX sk
scoreboard players operation #tkM sk /= #tkD sk
scoreboard players operation #tkM sk *= #tkMinus sk
scoreboard players operation #tkM sk += #tkX sk
scoreboard players add #tkM sk 12
scoreboard players operation #tkH sk = #tkM sk
scoreboard players operation #tkH sk /= #tkC sk
scoreboard players operation #tkM sk %= #tkC sk
execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk
execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk
data modify storage rlk:talk nm.k set value "se"
function rlk:view/talk/name/gap with storage rlk:talk nm
function rlk:view/talk/name/join with storage rlk:talk nm
function rlk:view/talk/name/tag with storage rlk:talk nm
