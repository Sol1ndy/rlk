# 내려찍은 충격파 (34틱): 발 앞 1.3칸을 가운데로 둘레 5칸. 균형치를 두 칸 깎고 넘어뜨린다
scoreboard players operation #co sk = #c52 sk
scoreboard players set #kb sk 600
scoreboard players set #bl sk 2
scoreboard players set #dn sk 3
function rlk:player/sk/hit/shock
# (타격 뒤에: 파편은 이 타격이 한 페이즈를 끝냈으면 나오지 않는다, #spk)
function rlk:player/sk/fx/b2_h
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 3
