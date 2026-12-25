# 옷걸이를 밀듯 넘기는 8틱 (settings/room/act; #wdSl tmp = 이 틱의 번호). 자리와 크기는 틱마다의 표(settings/room/slide/n1 ~ n8 다음 · p1 ~ p8 앞: 생성 tools/build_skin_room.py)
execute if score #wdDir tmp matches 1 run data modify storage rlk:skin v.d set value "n"
execute if score #wdDir tmp matches -1 run data modify storage rlk:skin v.d set value "p"
execute store result storage rlk:skin v.k int 1 run scoreboard players get #wdSl tmp
function rlk:settings/room/slide_at with storage rlk:skin v
scoreboard players add #wdSl tmp 1
# 네 틱째에 이름이 바뀐다(그 틱에 이름은 다 흐려져 있다)
execute if score #wdSl tmp matches 5 run scoreboard players operation #wdNs tmp = #wdN tmp
execute if score #wdSl tmp matches 9.. run function rlk:settings/room/slide_end
