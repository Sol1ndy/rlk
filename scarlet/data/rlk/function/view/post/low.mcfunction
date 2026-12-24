# 낮은 체력의 화면(rlk:lowhp: 화면 모서리가 20틱에 한 번 붉게 뛴다)을 켜고 끈다 (@s = 플레이어; HP 네모 수 #n sk 가 바뀐 틱에만: player/hud/hp).
# HP 가 붉은 글자로 바뀌는 문턱과 같다(네모 30개 = 4분의 1). #low sk = 지금 걸려 있음. 체력이 없는 몸(사망)과 사망 연출에는 걸지 않는다
execute if score #n sk matches 1..30 unless score #low sk matches 1 unless score #dthOn tmp matches 1.. unless score @s dead matches 1 run return run function rlk:view/post/low_on
execute unless score #n sk matches 1..30 if score #low sk matches 1 run function rlk:view/post/low_off
