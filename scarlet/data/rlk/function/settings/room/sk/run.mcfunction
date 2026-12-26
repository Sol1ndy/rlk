# 스킬이 도는 틱 (@s = 플레이어; settings/room/sk/hand)
# 누르고 있기(듀얼 브레이커): 갈라질 때까지 우클릭을 누르고 있는 것으로 읽힌다(player/sk/s3/tick · hold). 글쇠도 그동안 눌려 있다가, 갈라지면 놓는다
execute if score #wkH tmp matches 1 unless score #st sk matches 0 run scoreboard players set #wkH tmp 0
execute if score #wkH tmp matches 1 run scoreboard players set #rcG sk 6
execute if score #wkH tmp matches 1 if score #hd sk matches 1 run scoreboard players set #sig sk 1
execute if score #wkH tmp matches 1 run scoreboard players set #wkC tmp 4
# 추가타: 유예가 열리고 세 틱째에 같은 명령을 한 번 더 누른 것으로 한다
execute if score #wkF tmp matches 1 if score #gr sk matches 1.. run scoreboard players add #wkG tmp 1
execute if score #wkF tmp matches 1 if score #wkG tmp matches 3.. run function rlk:settings/room/sk/chain
# 클립이 끝나 다시 서 있고 날아가는 검기도 없다
execute if score #wkT tmp matches 2.. if score #id sk matches 0 if score @s pmClip matches 0 unless entity @e[type=minecraft:marker,tag=rlk_sk_wv,limit=1] run function rlk:settings/room/sk/end
