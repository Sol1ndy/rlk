# 캐릭터 등록 (load 에서 호출). scarlet/ 팩의 캐릭터는 루미네 하나(한손검 · 물리 · 고정 스탯: load 의 조절 지점)
data modify storage rlk:chars registry set value {}
function rlk:char/lumine/def
data modify storage rlk:chars cur set value {id:"lumine"}
function rlk:char/load_cur with storage rlk:chars cur
