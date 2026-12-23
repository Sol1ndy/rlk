# 한 클라이언트 틱(0.05초)보다 짧게 스친 Shift (@s = 플레이어, at @s; player/sk/in/num_b): 누른 신호 없이 Shift 의 칸(2번)만 왔다. 누른 것과 똑같이 다룬다:
# 숫자를 바로 앞에 눌렀으면 버스트 스킬(in/pre), 아니면 닷지. 이미 뗀 것이므로 #shT 는 「막 뗌」이다
function rlk:player/sk/in/shift
scoreboard players set #sS sk 1
scoreboard players set #shT sk 3
execute unless function rlk:player/sk/in/pre run function rlk:player/def/key_dodge
