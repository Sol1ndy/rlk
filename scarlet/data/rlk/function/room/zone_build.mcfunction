# 구역 건설 (@s = 구역 표식): 미리 만든 건설 함수(room/lz/<fn>_<테마>). 구역 종류는 드러나지 않는다(무늬 · 적 · 보상은 들어가야 나타남)
# round Z: 건설 함수는 조각으로 나뉘어 있다. 문 앞에서 미리 지은 조각(room/zb_tick)이 있으면 남은 것(벽 위로 보이는 높은 나무의 조각)만, 없으면(첫 구역 · 테스트) 전부 이 틱에 짓는다
# round Z: 지난 맵의 칸이 아직 남아 있으면 이 구역 자리부터 지운다(미리 짓기를 시작한 구역은 이미 했다)
execute unless score @s zs matches 1.. run function rlk:room/zone_clean
data modify storage rlk:room zbm.fn set from entity @s data.fn
data modify storage rlk:room zbm.n set from storage rlk:room th.n
execute if data entity @s data.cboss run function rlk:room/cboss/build
execute if data entity @s data{boss_id:"narukami"} run function rlk:room/raiden/build
execute unless data entity @s data.boss_id run function rlk:room/zb_rest
tag @s remove rlk_zpb
tag @s add rlk_zbd
scoreboard players set @s zst 1
# rift (build_rift.py)
function rlk:room/rift/roll
# 이 구역에 붙은 문을 한 단계씩 진행(숨김→닫힘→열림)
scoreboard players operation #zb tmp = @s zid
execute as @e[tag=rlk_door] if score @s da = #zb tmp run function rlk:room/door_step
execute as @e[tag=rlk_door] if score @s db = #zb tmp run function rlk:room/door_step
