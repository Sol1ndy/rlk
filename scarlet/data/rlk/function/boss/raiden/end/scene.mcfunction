# 장면 h 가 도는 한 틱(@s = 몸, p3/hook): 장면의 첫 틱까지만 리그를 돌린다(그 뒤로는 장면이 돌린다). 장면이 시작되지 못했거나 멈췄으면 싸움을 그대로 접는다
execute unless score #stOn st matches 1 run return run schedule function rlk:boss/raiden/core/over 1t replace
# 장면의 첫 그림이 나가는 틱: 체력바와 플레이어의 스킬 그림을 거두고, 한 틱을 하얗게 한다(타격의 입자는 명령으로 지울 수 없어 두 틱 더 남는다). 다시 들어와 검은 화면에서 기다렸으면(#stW) 장면이 스스로 연다
execute if score #stPre st matches 3 run function rlk:mboss/bars_hide
execute if score #stPre st matches 3 as @a[tag=player,limit=1] run function rlk:player/sk/cut
execute if score #stPre st matches 3 unless score #stW st matches 1.. run function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:1,out:2}
# 홍련도 체력바와 함께 거둔다: 장면은 그녀를 새로 세운다
execute if score #stPre st matches 3 run function rlk:boss/raiden/ally/off
execute if score #stT st matches ..-1 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/live
execute if score #stT st matches ..-1 run function rlk:boss/raiden/rig3/tick
