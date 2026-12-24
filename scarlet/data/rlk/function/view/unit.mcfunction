# 가는 쪽(rlk:pos d: view/dir)의 단위 방향 벡터 (@s = 플레이어; view/move · view/cut) → #mx · #mz view(× 1000), 아바타의 자리 → #ax · #az view(× 1000), rlk:pos p.
# 닷지의 방향(#inAct · #inx · #inz view: view/dash_dir)도 이것이다: 지금 누르고 있는 이동 방향
# round Z (레인 ZE): 아바타의 자리는 그 자리에 잠깐 세운 표식으로 읽는다(rlk:util/pos_at — 아바타의 NBT 전체를 두 번 읽지 않게)
data remove storage rlk:pos p
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:util/pos_at
execute store result score #ax view run data get storage rlk:pos p[0] 1000
execute store result score #az view run data get storage rlk:pos p[2] 1000
execute store result score #mx view run data get storage rlk:pos d[0] 1000
execute store result score #mz view run data get storage rlk:pos d[2] 1000
scoreboard players operation #mx view -= #ax view
scoreboard players operation #mz view -= #az view
scoreboard players set #inAct view 1
scoreboard players operation #inx view = #mx view
scoreboard players operation #inz view = #mz view
