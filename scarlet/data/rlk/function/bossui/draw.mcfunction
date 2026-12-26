# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# (@s = 보스, 매 틱) #buHp #buMax = 체력, #buSub #buSubMax #buSubCol = 그 아래의 게이지(#buSubCol 0 = 없음, 2 = 북 다섯: 체력은 잿빛): 저장소 rlk:bu line 에서 바뀐 곳만 다시 쓴다.
# 모양은 플레이어의 HUD 와 같다(player/hud/tick): 흰 네모, 잃은 만큼은 잠깐 붉게 남는다. 숫자는 없고, 위에 보스의 이름이 있다(사용자 12-25)
execute unless score #hW bu = #mbId mb run function rlk:bossui/name
execute if score #buMax bu matches ..0 run scoreboard players set #buMax bu 1
execute if score #buHp bu matches ..-1 run scoreboard players set #buHp bu 0
# #n = 네모 수(0 .. 207): 올림이라 살아 있으면 하나는 남는다
scoreboard players operation #n bu = #buHp bu
scoreboard players operation #n bu *= #207 bu
scoreboard players operation #n bu += #buMax bu
scoreboard players remove #n bu 1
scoreboard players operation #n bu /= #buMax bu
execute if score #n bu matches 208.. run scoreboard players set #n bu 207
function rlk:bossui/trail
execute unless score #n bu = #hN bu run function rlk:bossui/hp
execute unless score #t bu = #hT bu run function rlk:bossui/lost
# 게이지: #s = 줄 수(0 .. 65), 66 부터는 북의 네모 수(+ 66), -1 = 없음
scoreboard players set #s bu -1
execute if score #buSubCol bu matches 1.. if score #buSubMax bu matches 1.. run function rlk:bossui/sub_n
execute unless score #s bu = #hS bu run function rlk:bossui/sub
