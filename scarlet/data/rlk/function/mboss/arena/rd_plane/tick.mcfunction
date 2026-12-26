# @s = the server (arena/job_tick), in minecraft:overworld: one step of the running job of rd_plane.
execute unless function rlk:mboss/ar/rd_plane/loaded run return run function rlk:mboss/arena/rd_plane/wait
data modify storage rlk:mboss arjob.wait set value 0
execute if data storage rlk:mboss arjob{kind:"verify"} run return run function rlk:mboss/arena/rd_plane/vdone
execute store result score #arI mb run data get storage rlk:mboss arjob.i
scoreboard players remove #mbArBuild mb 1
execute store result storage rlk:mboss arjob.i int 1 run scoreboard players add #arI mb 1
scoreboard players remove #arI mb 1
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 0 run function rlk:mboss/arena/rd_plane/s/0
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 1 run function rlk:mboss/arena/rd_plane/s/1
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 2 run function rlk:mboss/arena/rd_plane/s/2
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 3 run function rlk:mboss/arena/rd_plane/s/3
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 4 run function rlk:mboss/arena/rd_plane/s/4
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 5 run function rlk:mboss/arena/rd_plane/s/5
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 6 run function rlk:mboss/arena/rd_plane/s/6
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 7 run function rlk:mboss/arena/rd_plane/s/7
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 8 run function rlk:mboss/arena/rd_plane/s/8
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 9 run function rlk:mboss/arena/rd_plane/s/9
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 10 run function rlk:mboss/arena/rd_plane/s/10
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 11 run function rlk:mboss/arena/rd_plane/s/11
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 12 run function rlk:mboss/arena/rd_plane/s/12
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 13 run function rlk:mboss/arena/rd_plane/s/13
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 14 run function rlk:mboss/arena/rd_plane/s/14
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 15 run function rlk:mboss/arena/rd_plane/s/15
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 16 run function rlk:mboss/arena/rd_plane/s/16
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 17 run function rlk:mboss/arena/rd_plane/s/17
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 18 run function rlk:mboss/arena/rd_plane/s/18
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 19 run function rlk:mboss/arena/rd_plane/s/19
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 20 run function rlk:mboss/arena/rd_plane/s/20
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 21 run function rlk:mboss/arena/rd_plane/s/21
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 22 run function rlk:mboss/arena/rd_plane/s/22
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 23 run function rlk:mboss/arena/rd_plane/s/23
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 24 run function rlk:mboss/arena/rd_plane/s/24
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 25 run function rlk:mboss/arena/rd_plane/s/25
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 26 run function rlk:mboss/arena/rd_plane/s/26
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 27 run function rlk:mboss/arena/rd_plane/s/27
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 28 run function rlk:mboss/arena/rd_plane/s/28
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 29 run function rlk:mboss/arena/rd_plane/s/29
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 30 run function rlk:mboss/arena/rd_plane/s/30
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 31 run function rlk:mboss/arena/rd_plane/s/31
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 32 run function rlk:mboss/arena/rd_plane/s/32
execute if data storage rlk:mboss arjob{kind:"build"} if score #arI mb matches 33 run function rlk:mboss/arena/rd_plane/s/33
