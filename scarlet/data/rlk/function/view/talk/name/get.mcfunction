# (@s = 플레이어, at @s) 플레이어의 이름을 저장소로: 글 표시(text_display)가 선택자를 풀면 그 글의 insertion 이 이름이다(팀의 머리말과 상관없다)
execute summon minecraft:text_display run function rlk:view/talk/name/read
execute if data storage rlk:talk nm.raw run function rlk:view/talk/name/set
