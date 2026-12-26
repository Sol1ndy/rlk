# 스킬 설명의 방을 연다 (@s = 플레이어; settings/room/enter, 화면은 다 하얗다). 플레이어의 태그 rlk_shw = 보여 주기: 아바타가 진짜 스킬을 하되(player/sk/begin 과 그 시계 · 이펙트 그대로)
# 플레이어에게는 아무 일도 없다. 이 태그를 보는 곳: player/sk/input(입력 대신 settings/room/sk/hand) · player/sk/begin 과 s3/go2(나갈 쪽을 고르지 않는다) ·
# char/motion/tick(dead 1 이어도 리그가 선다) · 스킬 이펙트의 소리(tools/build_skill_fx.py 의 snd). 나머지는 모두 점수라서, 들어올 때 적어 두고(rlkKeep) 나갈 때 되돌린다(settings/room/sk/off)
scoreboard objectives add rlkKeep dummy
execute unless entity @s[tag=rlk_shw] run function rlk:settings/room/sk/g/keep
tag @s add rlk_shw
# 걸려 있던 오버 드라이브는 적어 두었다: 여기서는 없는 것으로 시작한다
function rlk:player/sk/od/clear
# 무대: 상자의 남쪽 벽 뒤에 판 빈 자리(x 113 ~ 126 · y 196 ~ 203 · z 11 ~ 14, 둘레와 바닥은 방벽). 평지의 땅속(풀 y 200)이라 열 때마다 파낸다. 카메라와 같은 청크 구획(16 × 16 × 16칸)이라야
# 카메라가 어디를 보든 그려진다. 화면에서의 자리는 셰이더의 긴 렌즈가 정한다(rlk show.glsl)
execute in minecraft:overworld run fill 112 195 11 127 204 15 minecraft:barrier
execute in minecraft:overworld run fill 113 196 11 126 203 14 minecraft:air
tag @e[tag=rlk_av,limit=1] add rlk_body
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {NoGravity:0b,Invulnerable:1b}
# 칼은 처음부터 손에 든다(등에 메지 않는다: settings/room/sk/after). 등에 메던 중이었으면 그 동작도 여기서 그친다
function rlk:char/motion/finish
scoreboard players set @s pmSheath 0
scoreboard players set @s pmShT 100
scoreboard players set @s pmWAt -1
# 첫 쪽부터. #wkP 지금 쪽(1 ~ 8), #wkQ 앞 쪽, #wkX 지금 쪽의 진하기 0 ~ 7, #wkS 아바타가 하는 것(1 스킬 · 2 버프 · 3 쉼), #wkT 그 틱, #wkA 이 쪽의 몇 번째 스킬,
# #wkV 장막(1 = 무대가 벽빛에 잠긴다), #wkC 글쇠가 눌려 있을 남은 틱, #wkK 눌린 깊이 0 ~ 3, #wkO · #wkL 앞 틱에 아바타가 떠 있던 높이와 클립이 몸을 띄운 높이(settings/room/sk/seat)
scoreboard players set #wkP tmp 1
scoreboard players set #wkQ tmp 1
scoreboard players set #wkX tmp 7
scoreboard players set #wkS tmp 3
scoreboard players set #wkT tmp 3
scoreboard players set #wkA tmp 0
scoreboard players set #wkV tmp 0
scoreboard players set #wkC tmp 0
scoreboard players set #wkK tmp 0
scoreboard players set #wkO tmp 0
scoreboard players set #wkL tmp 0
scoreboard players set #wkHd tmp 0
scoreboard players set #wkHe tmp 0
scoreboard players set #wk8 tmp 8
function rlk:settings/room/sk/home
