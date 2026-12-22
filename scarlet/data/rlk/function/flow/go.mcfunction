# (매크로 x y z yaw pitch; @s = 플레이어) 먼 자리로 옮기기. 그 청크가 읽혀 있으면 바로(flow/tp), 아니면 그 청크를 잠깐 고정하고(flow/fc_set)
# 읽히면 옮긴다(flow/go_tick, 100틱이 지나면 그냥). 안 읽힌 청크로 바로 옮기면 아바타가 선택자에 보이지 않는 칸에 들어가, 시점 시스템이 아바타를
# 새로 만들고(view/spawn) 옛 마네킹이 그 자리에서 쓰러지는 모습이 보였다(서버 기록의 'Invalid pose: dying'). 사망 연출에서 돌아올 자리는
# flow/tick 이 연출 동안 미리 고정해 두므로 flow/on_death 의 이동은 바로 된다(사망 공간에 남으면 player/death/out 이 따로 옮기기 때문).
# 앞서 기다리던 이동이 있으면 버린다(이 이동이 바로 끝난 뒤에 옛 목적지로 끌려가지 않게)
scoreboard players set #flGo fl 0
$execute in minecraft:overworld positioned $(x) $(y) $(z) if loaded ~ ~ ~ run return run function rlk:flow/tp {x:$(x),y:$(y),z:$(z),yaw:$(yaw),pitch:$(pitch)}
$data modify storage rlk:flow go set value {x:$(x),y:$(y),z:$(z),yaw:$(yaw),pitch:$(pitch)}
function rlk:flow/fc_set with storage rlk:flow go
scoreboard players set #flGo fl 1
scoreboard players set #flGoT fl 0
