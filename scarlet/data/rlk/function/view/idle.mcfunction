# 이동 키가 없는 틱 (@s = 플레이어; view/move). #vIdl 1 = 다음에 누르는 키는 서 있다가 걷기 시작하는 것
scoreboard players set #vIdl view 1
# 제자리에서 뛴 틱: 첫 걸음(위로)을 이 틱에 보이게
execute if score #vJmp view matches 1 run return run function rlk:view/lead_up
# 걷다가 막 뗀 틱, 땅 위: 선다
execute if score #vWO view matches 1 if entity @e[tag=rlk_av,limit=1] as @e[tag=rlk_av,limit=1] if predicate rlk:on_ground run return run function rlk:view/halt
# 가만히 있는 동안에도 아바타의 NBT 를 매 틱 한 번 적는다: 서버는 적힌 틱마다 위치를 보내고(적지 않으면 두 틱에 한 번), 클라이언트는 앞에 보낸 때부터
# 지난 틱 수만큼 걸려 다음 움직임을 보인다. 두 틱에 한 번이면 걷기 시작이 두 틱짜리가 되어 걷는 내내 한 틱 뒤처진다
execute store result entity @e[tag=rlk_av,limit=1] PortalCooldown int 1 run scoreboard players get #zero view
