# @s = 플레이어 (player/take_damage 의 첫 줄: 사망 연출 중에 들어온 피격). 맞지 않은 것으로 한다(무적과 같은 출력): 피해 문맥만 지운다
scoreboard players set #dodged tmp 1
scoreboard players set #parT tmp 0
scoreboard players set #pdg tmp 0
function rlk:player/def/end
