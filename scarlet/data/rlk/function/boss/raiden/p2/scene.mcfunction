# 장면 c 가 도는 한 틱(@s = 몸): 갑주를 입기 전까지는 첫 리그를 돌리고, 입는 틱부터 이 페이즈의 음악을 건다. 장면이 시작되지 못했거나 멈췄으면 갑주를 바로 입고 싸운다
execute unless score #stOn st matches 1 run return run function rlk:boss/raiden/p2/alone
# 장면의 첫 그림이 나가는 틱: 체력바와 플레이어의 스킬 그림을 거두고, 한 틱을 하얗게 한다(타격의 입자는 명령으로 지울 수 없어 두 틱 더 남는다). 다시 들어와 검은 화면에서 기다렸으면(#stW) 장면이 스스로 연다
execute if score #stPre st matches 3 run function rlk:mboss/bars_hide
execute if score #stPre st matches 3 as @a[tag=player,limit=1] run function rlk:player/sk/cut
execute if score #stPre st matches 3 unless score #stW st matches 1.. run function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:1,out:2}
execute if score #stT st matches ..1008 unless score @s rdRigC matches 42..61 run function rlk:boss/raiden/rig/tick
# 건너뛰면 장면이 소리를 모두 끊는다: 돌던 음악도 처음부터 다시
scoreboard players operation #t rdm = #stT st
scoreboard players operation #t rdm -= #sct rdm
scoreboard players operation #sct rdm = #stT st
execute unless score #t rdm matches 0..1 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/stop
execute if score #stT st matches 1009.. if score #mbMusPh mb matches 0 run function rlk:mboss/music/set {ph:1}
