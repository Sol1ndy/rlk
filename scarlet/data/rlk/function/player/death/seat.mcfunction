# 사망 공간에서 플레이어를 한자리에 붙든다 (@s = 플레이어; player/death/enter 와 p2 · p3 의 매 틱). 보이지 않는 받침(rlk_dth_seat)에 앉아 있으면
# 이동 · 점프 키가 클라이언트에서부터 듣지 않는다. 시선은 그대로 돌아간다(포인터를 움직인다: player/ptr/tick). 이동 속도 0 으로 막지 않는다: 바닐라가 시야각까지
# 좁혀 글과 버튼이 화면 밖으로 나간다.
# 받침 y 196.55625 = 눈높이 196.62 - 0.06375 (크기 1/16 일 때 받침에서 눈까지: 1.62/16 - 0.6/16)
execute unless entity @e[type=minecraft:item_display,tag=rlk_dth_seat,limit=1] in minecraft:overworld run summon minecraft:item_display 120.5 196.55625 3.5 {Tags:["rlk_dth","rlk_dth_seat"]}
# 액션바를 비운다: 들어오기 전의 체력 줄, 탈 때 클라이언트가 띄우는 「내리려면 …」(리소스팩은 한국어와 영어의 그 글을 비워 두었다). 앉힌 뒤의 두 틱에만:
# 매 틱 보내면 접근성의 「텍스트 배경: 모든 곳」에서 빈 글의 검은 판이 버튼 앞에 계속 남는다
execute if score #dthAb tmp matches 1.. run title @s actionbar ""
execute if score #dthAb tmp matches 1.. run scoreboard players remove #dthAb tmp 1
scoreboard players set #dthSt tmp 0
execute on vehicle if entity @s[tag=rlk_dth_seat] run scoreboard players set #dthSt tmp 1
execute if score #dthSt tmp matches 1 run return 0
# 웅크리면 바닐라가 매 틱 내린다. 웅크린 동안은 눈높이가 같은 자리(196.62 - 웅크린 눈 1.27/16)에 매 틱 다시 둔다. 크기 1/16 · 중력 0 이라
# 눈은 내려지는 순간에만 0.02칸쯤 움직이고, 화면은 그대로다(셰이더가 방의 정해진 눈에서 그린다)
execute if score #kN view matches 1 in minecraft:overworld run return run tp @s 120.5 196.540625 3.5
ride @s dismount
ride @s mount @e[type=minecraft:item_display,tag=rlk_dth_seat,limit=1]
scoreboard players set #dthAb tmp 2
