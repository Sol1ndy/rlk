# 닷지 키가 왔다 (@s = 플레이어, at @s; player/def/input: 통계 minecraft.drop 이 오른 틱). 누르고 있는 키는 운영체제가 되풀이해 보낸다: 처음 한 번은 정해 둔 시간 뒤에
# (Windows 는 5 · 10 · 15 · 20틱 가운데 하나), 그 뒤로는 한두 틱마다. 그것을 걸러 한 번 누름 = 닷지 한 번이 되게 한다
#   #dkG 앞의 것에서 지난 틱 · #dkO 꼭 두 틱 만에 온 것이 이어진 수 · #dkP 앞에 온 것들 가운데 네 틱 이상 띄워 온 마지막 것의 #dkG · #dkS 되풀이가 이어지고 있다(1 처음 / 2 한 틱 안에 온 것이 둘 이상: 틀림없다) · #dkD 처음 되풀이까지의 틱(key_learn 이 알아낸다) · #dkW 기다리는 틱(key_wait) ·
#   #dkC 이 키가 온 틱의 재사용 대기 · #dkQ 1 = 되풀이일 수도 있는 것
scoreboard players set @s dgKey 0
# 떨어진 무기는 들고 있던 칸으로 돌려놓고 바닥에서 지운다: 이 틱에 손을 보는 것들(player/sk/in/slot 등)이 빈손을 보지 않는다. 손이 비어 있지 않거나(그 틱에 칸을 옮김) 떨어진 것이 둘 이상이면
# (서버가 밀린 한 틱에 두 칸에서: 어느 것이 이 칸의 것인지 모른다) 빈칸은 player/hotbar/fill 이 채운다
execute store result score #t cb if entity @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_ui:{}}}}}]
execute if score #t cb matches 1 unless items entity @s weapon.mainhand * run item replace entity @s weapon.mainhand from entity @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_ui:{}}}}},limit=1] contents
function rlk:cleanup_grounditems
# 우클릭을 누르고 있었으면 아이템이 손을 떠나며 「사용」이 끊긴다: 몇 틱 뒤 다시 이어질 때까지 누르고 있는 것으로 본다(player/sk/input)
execute if score #rcG sk matches 2.. run scoreboard players set #rcS sk 9
# 실제 틱으로 센다(#now cb 는 박자가 멈춘 틱을 세지 않는다)
execute store result score #t cb run time query gametime
execute if score #dkG cb matches 4.. run scoreboard players operation #dkP cb = #dkG cb
scoreboard players operation #dkG cb = #t cb
scoreboard players operation #dkG cb -= #dkAt cb
scoreboard players operation #dkAt cb = #t cb
execute if score #dkG cb matches 2 run scoreboard players add #dkO cb 1
execute unless score #dkG cb matches 2 run scoreboard players set #dkO cb 0
scoreboard players operation #dkC cb = @s dashCool
# 되풀이: 한 틱 안에 또 온 것(사람은 그렇게 빨리 두드리지 못한다) · 되풀이가 이어지다 두 틱 만에, 틀림없는 것이면 세 틱 만에 온 것(손을 떼었다 다시 누르기에는 짧다) · 꼭 두 틱 만에 온 것이 셋째(느린 되풀이)
execute if score #dkG cb matches ..1 run return run function rlk:player/def/key_re
execute if score #dkG cb matches 2 if score #dkS cb matches 1.. run return run function rlk:player/def/key_re
execute if score #dkG cb matches 3 if score #dkS cb matches 2 run return run function rlk:player/def/key_re
execute if score #dkO cb matches 3.. run return run function rlk:player/def/key_re
# 기다리는 것에서 두 틱 만에 온 것: 느린 되풀이인지 빠르게 두드린 것인지 아직 모른다. 두 틱 더 기다린다
execute if score #dkG cb matches 2 if score #dkW cb matches 1.. run return run scoreboard players set #dkW cb 3
# 되풀이일 수도 있는 것은 두 틱 기다려 본다: 처음 되풀이가 올 때에 온 것(앞뒤 한 틱; 그때가 12틱보다 늦은 키보드는 더 흔들리므로 앞뒤 두 틱) · 되풀이가 잠깐 끊겼다 온 것 · 연출 카메라가 풀린 지 반 초 안의 것(#sC sk; 누르고 있던 키의 되풀이가 그때부터 온다)
scoreboard players set #dkQ cb 0
scoreboard players operation #t cb = #dkG cb
scoreboard players operation #t cb -= #dkD cb
execute if score #dkS cb matches 0 if score #t cb matches -1..1 run scoreboard players set #dkQ cb 1
execute if score #dkS cb matches 0 if score #dkD cb matches 12.. if score #t cb matches -2..2 run scoreboard players set #dkQ cb 1
execute if score #dkS cb matches 1.. if score #dkG cb matches ..6 run scoreboard players set #dkQ cb 1
execute if score #sC sk matches 1.. run scoreboard players set #dkQ cb 1
execute if score #dkQ cb matches 1 run return run scoreboard players set #dkW cb 3
# 재사용 대기가 남아 어차피 바로 나갈 수 없는 것도 기다려 본다: 닷지가 늦어지지 않는다. 처음 되풀이까지의 시간을 아직 모르거나 게임이 잠깐 멈춰 그 틱이 어긋난 되풀이가 여기서 걸러진다
# (앞의 것에서 세 틱 안에 온 것은 빠르게 두드린 것이다: 되풀이는 그렇게 일찍 시작하지 않는다)
execute if score #dkG cb matches 4.. if score #dkC cb matches 2.. run return run scoreboard players set #dkW cb 3
# 새로 누른 것: 바로 닷지한다
scoreboard players set #dkS cb 0
scoreboard players set #dkW cb 0
function rlk:player/def/key_dodge
