# 캐릭터 선택 (@s = 플레이어). 사용: /function rlk:char/select {id:"lumine"}  ({id:"help"}: 캐릭터 id 목록)
$data modify storage rlk:tmp hq set value "$(id)"
execute if data storage rlk:tmp {hq:"help"} run return run function rlk:char/select_help
$execute unless data storage rlk:chars registry.$(id) run return run tellraw @s [{"text":"[캐릭터] ","color":"red"},{"text":"없는 캐릭터: $(id)","color":"gray"}]
$data modify storage rlk:chars cur set value {id:"$(id)"}
function rlk:char/load_cur with storage rlk:chars cur
function rlk:char/player_init
# 핫바/정보 아이템 다시 만들기
clear @s *[minecraft:custom_data~{rlk_ui:{}}]
clear @s *[minecraft:custom_data~{rlk_char:1b}]
# (12-13c, 사용자: 「캐릭터 선택했다는 메시지 … 없애줘」 — 채팅 줄 「[캐릭터] 이름 선택」을 뺐다)
# 숄더뷰 아바타: 새 캐릭터의 스킨으로 + 손에 든 무기를 곧 다시 복사
execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/reskin with storage rlk:chars cur.info
# 스커크는 뱀의 계략 0에서 시작
execute if score #charN tmp matches 3 run scoreboard players set @s energy 0
