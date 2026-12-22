# 몸을 여러 걸음으로 나눠 옮기는 이동(닷지 · 전진 · 넉백 · 밀림)의 시작 (아무나): 몸의 자리에 도우미 표식(rlk_dwk)을 세운다. 걸음마다의 검사와
# 이동은 이 표식으로 하고, 몸에는 끝에 한 번만 적는다(player/shift/off). 26.3 의 클라이언트는 /tp 한 번을 2틱짜리 움직임으로 받아 차례로
# 보인다: 한 틱에 몸을 여덟 번 tp 하던 때는 닷지가 화면에서 한 칸 넘게 뒤처져 뭉개졌다(tools/dev/plan/split/avatar.md)
# 앞 이동의 표식이 남아 있으면(먼 순간이동 직후 아직 읽히지 않은 청크로 넘어간 것) 먼저 지운다: 같은 UUID 로 새로 세우지 못해 몸이 옛 자리로 튄다
kill 524c4b50-4d52-4947-8000-000000000030
scoreboard players set #shLow tmp 0
execute at @e[tag=rlk_body,limit=1] run summon minecraft:marker ~ ~ ~ {UUID:[I;1380731728,1297238343,-2147483648,48],Tags:["rlk_dwk"]}
# 낮은 블록(흙길 15/16칸 등 #rlk:low_top) 위에서 시작하면 온전한 블록의 높이로 올려 두고 걷는다(끝에 되돌림: player/shift/off). 그대로 두면 옆의
# 온전한 블록을 한 칸 단차로 보고 몸과 카메라가 한 칸 튀어 오르거나, 발밑의 흙길을 벽으로 보고 밀리지 않는다
execute at 524c4b50-4d52-4947-8000-000000000030 if block ~ ~ ~ #rlk:low_top run return run function rlk:player/shift/up
execute at 524c4b50-4d52-4947-8000-000000000030 if block ~-0.2999 ~ ~-0.2999 #rlk:low_top run return run function rlk:player/shift/up
execute at 524c4b50-4d52-4947-8000-000000000030 if block ~-0.2999 ~ ~0.2999 #rlk:low_top run return run function rlk:player/shift/up
execute at 524c4b50-4d52-4947-8000-000000000030 if block ~0.2999 ~ ~-0.2999 #rlk:low_top run return run function rlk:player/shift/up
execute at 524c4b50-4d52-4947-8000-000000000030 if block ~0.2999 ~ ~0.2999 #rlk:low_top run return run function rlk:player/shift/up
