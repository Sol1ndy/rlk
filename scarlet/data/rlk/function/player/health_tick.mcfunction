# 체력 처리 (@s = 플레이어, 매 틱). 실제 체력은 curHealth / maxHealth 스코어이고 액션바에 표시한다
# 바닐라 체력은 1024(상한)으로 고정해 두고 "맞았는지 감지"하는 데만 쓴다: 깎인 양(하트 반 칸 = 1) × #mobDmgMul = 받은 원피해
# → 한 방에 바닐라 피해 1024 이상이 아니면 바닐라에서 즉사하지 않음
# 이전 버전(바닐라 체력 20)에서 넘어온 플레이어: 늘리고 채운 뒤 이번 틱은 감지 생략
execute unless score @s vhp matches 1024 run scoreboard players set @s hpOk 0
execute unless score @s vhp matches 1024 run return run function rlk:player/vhp_fix
# round D (레인 DS): 사망 연출 중(dthP 1~: dead 1 인데 바닐라 체력은 가득 — 죽이지 않았다)은 아래의 '죽어 있음 → 부활' 판정으로 가지 않는다.
# 체력은 0 에 두고 바닐라 피해는 버리며, 진짜 바닐라 사망(/kill · 공허)만 예전 길로 넘긴다(player/death/hp_hold)
# 흰 방(settings/room/**, dthP 5 ~ 7): 체력은 그대로 두고 바닐라 피해만 버린다
execute if score @s dthP matches 5.. run return run function rlk:settings/room/hp
execute if score @s dthP matches 1.. run return run function rlk:player/death/hp_hold
# round Z (레인 ZE): 바닐라 체력(플레이어 NBT 전체 읽기)은 필요한 틱에만 읽는다. 지난번에 읽었을 때 가득(hpOk 1)이었고, 그 뒤로 바닐라 피해를
# 받지 않았고(hpDmg: 통계 damage_taken — 게임이 피해를 준 그 순간에 올린다), 죽지 않았고(hpDth: deathCount — /kill 처럼 통계가 오르지 않는
# 죽음), 죽어 있지 않으면 체력은 그대로 1024 다: 읽지 않고 같은 결과(#h100 = #vhp100)로 아래 두 줄만 한다(player/health_calm)
# 그래도 0.5초에 한 번(#aggT tmp 0: rlk:tick 의 10틱 박자)은 읽는다 — 통계에 잡히지 않는 체력 변화(0.05 미만의 피해, 서버 플러그인)가 있어도 늦게나마 본다
execute if score @s hpOk matches 1 unless score #aggT tmp matches 0 unless score @s hpDmg matches 1.. unless score @s hpDth matches 1.. unless score @s dead matches 1 run return run function rlk:player/health_calm
scoreboard players set @s hpDmg 0
scoreboard players operation #hDth tmp = @s hpDth
scoreboard players set @s hpDth 0
execute store result score #h100 tmp run data get entity @s Health 100
execute store success score @s hpOk if score #h100 tmp = #vhp100 tmp
# 죽어 있는 동안은 아무것도 하지 않음. 부활하면 체력을 채움(이번 틱은 감지 생략)
execute if score #h100 tmp matches ..0 run return run scoreboard players set @s dead 1
execute if score @s dead matches 1 run return run function rlk:player/on_respawn
# 죽었는데(deathCount 가 오름) 이 틱에 벌써 살아 있음: 바로 부활(세계 규칙 immediate_respawn — 클라이언트가 사망 패킷을 받자마자 부활을 보내
# 다음 틱 전에 되살아남)이라 '죽어 있음' 틱이 없었다. 죽었다가 부활한 것과 같이 처리한다(on_respawn → hook_respawn: 홍련전 정리 · flow/on_death)
execute if score #hDth tmp matches 1.. run return run function rlk:player/on_respawn
execute if score #h100 tmp < #vhp100 tmp run function rlk:player/vanilla_hit
execute if score @s curHealth > @s maxHealth run scoreboard players operation @s curHealth = @s maxHealth
execute if score @s curHealth matches ..0 run function rlk:player/die
