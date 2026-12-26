# 그녀가 설 수 있는 자리인가 (at 그 바닥) → 1 · 실패: 몸의 네 귀퉁이와 머리가 비었고 바닥이 있다
execute if block ~0.3 ~0.1 ~0.3 #rlk:dash_pass if block ~-0.3 ~0.1 ~0.3 #rlk:dash_pass if block ~0.3 ~0.1 ~-0.3 #rlk:dash_pass if block ~-0.3 ~0.1 ~-0.3 #rlk:dash_pass if block ~ ~1.1 ~ #rlk:dash_pass unless block ~ ~-0.6 ~ #rlk:dash_pass run return 1
return fail
