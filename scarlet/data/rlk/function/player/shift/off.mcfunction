# player/shift/on 으로 시작한 이동의 끝 (아무나): 표식이 간 자리를 몸에 한 번 적고 표식을 지운다
execute if score #shLow tmp matches 1 at 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/shift/down
execute at 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/shift/to
kill 524c4b50-4d52-4947-8000-000000000030
