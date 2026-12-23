# 닷지 재사용 대기 중 (@s = 플레이어): 짧은 둔탁한 소리. 잇달아 두드린 키(바로 앞 시도가 5틱 안, #dgTryD cb ← player/dash)는 소리 없이
execute if score #dgTryD cb matches ..5 run return 0
execute unless score #k198 snd matches 1 run function rlk:snd/f228
