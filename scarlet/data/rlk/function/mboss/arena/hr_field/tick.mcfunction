# @s = the server (arena/job_tick), in minecraft:overworld: one step of the running job of hr_field.
execute unless function rlk:mboss/ar/hr_field/loaded run return run function rlk:mboss/arena/hr_field/wait
data modify storage rlk:mboss arjob.wait set value 0
execute if data storage rlk:mboss arjob{kind:"verify"} run return run function rlk:mboss/arena/hr_field/vdone
execute store result score #arI mb run data get storage rlk:mboss arjob.i
scoreboard players remove #mbArBuild mb 1
execute store result storage rlk:mboss arjob.i int 1 run scoreboard players add #arI mb 1
scoreboard players remove #arI mb 1
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 0 run function rlk:mboss/arena/hr_field/s/0
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 1 run function rlk:mboss/arena/hr_field/s/1
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 2 run function rlk:mboss/arena/hr_field/s/2
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 3 run function rlk:mboss/arena/hr_field/s/3
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 4 run function rlk:mboss/arena/hr_field/s/4
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 5 run function rlk:mboss/arena/hr_field/s/5
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 6 run function rlk:mboss/arena/hr_field/s/6
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 7 run function rlk:mboss/arena/hr_field/s/7
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 8 run function rlk:mboss/arena/hr_field/s/8
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 9 run function rlk:mboss/arena/hr_field/s/9
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 10 run function rlk:mboss/arena/hr_field/s/10
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 11 run function rlk:mboss/arena/hr_field/s/11
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 12 run function rlk:mboss/arena/hr_field/s/12
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 13 run function rlk:mboss/arena/hr_field/s/13
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 14 run function rlk:mboss/arena/hr_field/s/14
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 15 run function rlk:mboss/arena/hr_field/s/15
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 16 run function rlk:mboss/arena/hr_field/s/16
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 17 run function rlk:mboss/arena/hr_field/s/17
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 18 run function rlk:mboss/arena/hr_field/s/18
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 19 run function rlk:mboss/arena/hr_field/s/19
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 20 run function rlk:mboss/arena/hr_field/s/20
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 21 run function rlk:mboss/arena/hr_field/s/21
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 22 run function rlk:mboss/arena/hr_field/s/22
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 23 run function rlk:mboss/arena/hr_field/s/23
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 24 run function rlk:mboss/arena/hr_field/s/24
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 25 run function rlk:mboss/arena/hr_field/s/25
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 26 run function rlk:mboss/arena/hr_field/s/26
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 27 run function rlk:mboss/arena/hr_field/s/27
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 28 run function rlk:mboss/arena/hr_field/s/28
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 29 run function rlk:mboss/arena/hr_field/s/29
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 30 run function rlk:mboss/arena/hr_field/s/30
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 31 run function rlk:mboss/arena/hr_field/s/31
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 32 run function rlk:mboss/arena/hr_field/s/32
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 33 run function rlk:mboss/arena/hr_field/s/33
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 34 run function rlk:mboss/arena/hr_field/s/34
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 35 run function rlk:mboss/arena/hr_field/s/35
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 36 run function rlk:mboss/arena/hr_field/s/36
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 37 run function rlk:mboss/arena/hr_field/s/37
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 38 run function rlk:mboss/arena/hr_field/s/38
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 39 run function rlk:mboss/arena/hr_field/s/39
execute if data storage rlk:mboss arjob{kind:"look",look:"moon"} if score #arI mb matches 0 run function rlk:mboss/arena/hr_field/l/moon/0
execute if data storage rlk:mboss arjob{kind:"look",look:"moon"} if score #arI mb matches 1 run function rlk:mboss/arena/hr_field/l/moon/1
execute if data storage rlk:mboss arjob{kind:"look",look:"moon"} if score #arI mb matches 2 run function rlk:mboss/arena/hr_field/l/moon/2
execute if data storage rlk:mboss arjob{kind:"look",look:"moon"} if score #arI mb matches 3 run function rlk:mboss/arena/hr_field/l/moon/3
execute if data storage rlk:mboss arjob{kind:"look",look:"crimson"} if score #arI mb matches 0 run function rlk:mboss/arena/hr_field/l/crimson/0
execute if data storage rlk:mboss arjob{kind:"look",look:"crimson"} if score #arI mb matches 1 run function rlk:mboss/arena/hr_field/l/crimson/1
execute if data storage rlk:mboss arjob{kind:"look",look:"crimson"} if score #arI mb matches 2 run function rlk:mboss/arena/hr_field/l/crimson/2
execute if data storage rlk:mboss arjob{kind:"look",look:"crimson"} if score #arI mb matches 3 run function rlk:mboss/arena/hr_field/l/crimson/3
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 0 run function rlk:mboss/arena/hr_field/l/dark/0
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 1 run function rlk:mboss/arena/hr_field/l/dark/1
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 2 run function rlk:mboss/arena/hr_field/l/dark/2
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 3 run function rlk:mboss/arena/hr_field/l/dark/3
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 4 run function rlk:mboss/arena/hr_field/l/dark/4
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 5 run function rlk:mboss/arena/hr_field/l/dark/5
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 6 run function rlk:mboss/arena/hr_field/l/dark/6
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 7 run function rlk:mboss/arena/hr_field/l/dark/7
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 8 run function rlk:mboss/arena/hr_field/l/dark/8
execute if data storage rlk:mboss arjob{kind:"look",look:"dark"} if score #arI mb matches 9 run function rlk:mboss/arena/hr_field/l/dark/9
