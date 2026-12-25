# 싸움의 화면 효과를 한 번씩 걸었다 뺀다 (@s = 플레이어; view/post/scene_in: 등장 장면의 검은 덮개 아래): 클라이언트는 효과를 처음 그리는 순간에 셰이더를 만드느라
# 잠깐 끊긴다. 첫 퍼펙트 패링 · 퍼펙트 닷지가 끊기지 않게 미리 만든다. #warm sk 1 = 이 접속에서 했음(다시 접속하면 0: player/join/rejoin)
scoreboard players set #warm sk 1
# 플레이 화면의 색과, 장면이 제 층으로 거는 같은 색 · 엔딩의 끝(tools/post_fx/play.py): 장면이 플레이로 넘어가는 틱에 끊기지 않게
posteffect add @s rlk:play_moon
posteffect add @s rlk:play_red
posteffect add @s rlk:air_red
posteffect add @s rlk:talk_out
posteffect add @s rlk:parry
posteffect add @s rlk:pdodge
posteffect add @s rlk:pdodge2
posteffect add @s rlk:hit
posteffect add @s rlk:hit_big
posteffect add @s rlk:lowhp
function rlk:view/post/warm_scenes
schedule function rlk:view/post/warm_off 3t replace
posteffect add @s rlk:ult_a
posteffect add @s rlk:ult_b
# 황광 원참 · 황광 낙참 (tools/post_fx/yellow.py)
posteffect add @s rlk:a9_burst
posteffect add @s rlk:a9_far
posteffect add @s rlk:a10_burst
posteffect add @s rlk:cut_veil
