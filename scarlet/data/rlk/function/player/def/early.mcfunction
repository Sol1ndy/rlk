# 패링의 쿨타임 안에 누른 F (@s = 플레이어, at @s; player/f_key): 세어 두고(#parX cb: 두드리는 것과 박자를 따라 누르는 것을 가른다; player/def/strict),
# 쿨타임이 끝나기 #parBuf 틱 앞부터 누른 것은 기억했다가(#parB cb 1) 쿨타임이 끝나는 틱에 그것으로 막는다(player/def/early_go). 그래서 연타한 F 는 두드리는 빠르기와 상관없이 꼭 #parGap 틱마다 하나다(스텔라 블레이드에서 연타한 F: 0.501초마다 하나)
# F 에 이동 입력이 걸려 있지 않은 키 설정(#kyL opt 0)에서는 누르고 있어 되풀이된 첫 것과 가릴 수 없어(player/key/swap) 기억하지 않는다
scoreboard players add #parX cb 1
scoreboard players operation #t tmp = @s parLk
scoreboard players operation #t tmp -= #now cb
execute if score #t tmp <= #parBuf tmp if score #kyL opt matches 1..2 run scoreboard players set #parB cb 1
