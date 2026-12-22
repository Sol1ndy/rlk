# 아바타를 치움 (@s = 아바타 마네킹): 그 자리에서 죽이면 클라이언트가 쓰러지는 모습과 연기를 보이므로(접속 · 리로드마다 새 아바타 옆에서 옛것이
# 쓰러짐), 땅 밑으로 보낸 다음 지운다. 받침(rlk_vseat)과 그 위의 플레이어는 먼저 내린다: 순간이동은 탄 것까지 데려가 플레이어가 땅 밑에서 죽는다
execute on passengers run ride @s dismount
execute at @s run tp @s ~ -250 ~
kill @s
