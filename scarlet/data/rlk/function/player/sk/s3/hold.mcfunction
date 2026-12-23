# 실드 브레이커의 갈림 (@s = 플레이어; 7틱에 player/sk/s3/tick, 그 뒤로는 player/sk/tick): 우클릭을 아직 누르고 있으면 듀얼 브레이커. 누르고 있는 우클릭의 신호는 4틱마다
# 오므로, 7틱의 자세로 서서(클립을 한 틱씩 세운다) 다음 신호를 기다린다. 신호가 오면 누르고 있는 것, 끊기면 뗀 것(하던 차기를 이어 간다). 길어야 4틱
scoreboard players set #hd sk 1
execute if score #sig sk matches 1 run return run function rlk:player/sk/s3/go2
execute if score #rcG sk matches 2.. run return run scoreboard players set @s pmHs 1
scoreboard players set #hd sk 0
