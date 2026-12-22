# 진행을 처음으로 (실행자 없음; flow/intro). 단계 1(Z1 을 기다림), 자리 표시 몹은 모두 지우고(세대를 올려 읽히지 않은
# 청크에 남은 것도), 관문 1 ~ 4 는 열고 경기장 틈은 닫는다. 체크포인트 = 맵의 스폰. 플레이어는 옮기지 않는다(부른 쪽이 옮김).
scoreboard players set #flSt fl 1
scoreboard players set #flZs fl 0
scoreboard players set #flN fl 0
scoreboard players set #flTry fl 0
scoreboard players set #flCl fl 0
scoreboard players set #flTx fl 0
scoreboard players add #flGen fl 1
scoreboard players add #flDg fl 1
# 땅 밑으로 내린 뒤에 지운다: 그 자리에서 지우면 허수아비가 눈앞에서 쓰러지는 모습이 보인다
execute as @e[tag=rlk_fl_placeholder] at @s run tp @s ~ -250 ~
kill @e[tag=rlk_fl_placeholder]
# 평타 · 가드의 클릭 받이(보이지 않는 interaction): 먼 순간이동 뒤에 주인 없이 남은 것까지. 쓰는 것은 다음 틱에 새로 생긴다
kill @e[type=minecraft:interaction,tag=atkBlock]
kill @e[type=minecraft:interaction,tag=atkStrike]
kill @e[type=minecraft:interaction,tag=rlk_avsh]
data remove storage rlk:flow pk
function rlk:flow/gate/set {n:1,v:0}
function rlk:flow/gate/set {n:2,v:0}
function rlk:flow/gate/set {n:3,v:0}
function rlk:flow/gate/set {n:4,v:0}
function rlk:flow/gate/set {n:5,v:1}
function rlk:flow/zone/load {n:1}
data modify storage rlk:flow cp set from storage rlk:field map.spawn
