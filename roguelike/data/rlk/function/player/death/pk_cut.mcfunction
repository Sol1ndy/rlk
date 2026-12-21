# @s = 플레이어 (player/death/start): 아이템 선택 공간에서 사망. 개발자 모드(몸 = 플레이어)는 들어오기 전 자리로 돌아오고, F5 는 다음 틱에
# player/death/view 가 아바타 위 받침에 다시 태운다(아바타는 그 자리에 남아 있었다). 선택 공간의 UI 는 예전의 부활(player/on_respawn)과 같이 치운다
execute if entity @s[tag=rlk_body] if data storage rlk:lvpick ret.dim run function rlk:lvup/tp_back with storage rlk:lvpick ret
function rlk:lvup/cleanup
