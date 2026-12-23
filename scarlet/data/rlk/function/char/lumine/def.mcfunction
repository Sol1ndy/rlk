# 캐릭터: 루미네 (한손검 · 물리). scarlet/ 팩의 유일한 캐릭터(원소 · 원소전투 스킬 · 원소폭발 없음)
# n = 내부 번호(#charN), na1..na4 = 기본 공격 1~4타 계수(공격력의 %, 물리; combat/strike). 이름 · 설명은 두지 않는다(무기의 글은 char/weapon_item)
data modify storage rlk:chars registry.lumine set value {id:"lumine",n:1,na1:100,na2:100,na3:110,na4:140,weaponType:"sword",weapon:{item:"minecraft:iron_sword",model:"minecraft:iron_sword"},info:{model:"slim",head:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjk3OTk0MGRiMTk4MTg0NTdkNmFkNDU4MDAxYWQyZjdkN2E1MmE3N2FlNWVmYjEzMjM3Y2RiMGM1ZWE5NTY2ZiJ9fX0="}}
# 스킨 프로필(퍼펙트 닷지의 잔상 마네킹 player/def/fx/pd_ghost; slim = 팔 3픽셀). 아바타 리그의 스킨은 리소스팩의 부품 모델이다(tools/build_player_rig.mjs)
data modify storage rlk:chars registry.lumine.info.prof set value {model:"slim",properties:[{name:"textures",value:""}]}
data modify storage rlk:chars registry.lumine.info.prof.properties[0].value set from storage rlk:chars registry.lumine.info.head
