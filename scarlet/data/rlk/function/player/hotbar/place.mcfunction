# 핫바 유지 (@s). 0번 = 기본공격(무기), 1~8번 = 보이지 않는 채움 무기(0~3번 = 베타 스킬 1~4: player/hotbar/fill). 올바른 아이템이 아닐 때만 교체
# 예전 판의 빈 아이템이 남아 있으면 치운다
execute if items entity @s container.* *[minecraft:custom_data~{rlk_ui:{role:"blank"}}] run clear @s *[minecraft:custom_data~{rlk_ui:{role:"blank"}}]
execute if items entity @s player.cursor *[minecraft:custom_data~{rlk_ui:{role:"blank"}}] run item replace entity @s player.cursor with air
# (v = 무기 아이템의 판: 이름 · 툴팁 등이 바뀌면 char/weapon_item 과 여기의 수를 같이 올린다 — 예전 판의 무기도 새로 만든다)
execute unless items entity @s hotbar.0 *[minecraft:custom_data~{rlk_ui:{role:"attack",v:5,sk:1}}] run function rlk:player/hotbar/fix_attack
# 1~8번의 빈칸: 보이지 않는 무기(role attack)로 채운다 — 마우스 휠로 칸이 옮겨져도 공격 · 패링(왼손으로 넘어온 rlk_ui 아이템으로 읽음) · 우클릭
# 닷지가 그대로 되게. 다른 아이템이 든 칸과 크리에이티브는 건드리지 않는다
execute unless entity @s[gamemode=creative] run function rlk:player/hotbar/fill
# F5 위쪽 시점: 방금 다시 만든 아이템을 이 틱 안에서 마저 꾸밈(인벤 이벤트가 자기 변화로 소비되게)
function rlk:player/hotbar/wrap

# 예전 판의 채움칸(방벽)이 남아 있으면 지움
execute if items entity @s container.* minecraft:barrier[minecraft:custom_data~{rlk_ui:{}}] run clear @s minecraft:barrier[minecraft:custom_data~{rlk_ui:{}}]