# 화면 효과(post effect, tools/build_post_fx.py)를 모두 끈다 (@s = 플레이어). 걸린 목록은 서버의 플레이어 데이터에 남아 다시 접속해도 이어지므로,
# 연출이 끊기는 모든 길에서 부른다: 잠금이 풀릴 때(mboss/cam/release) · 연출의 취소(seq/*/cancel)와 건너뛰기(seq/*/skip) · 싸움의 끝(mboss/cleanup_fight) ·
# 사망(player/death/start) · 재접속(player/join/rejoin) · rlk:reset · rlk:uninstall. 제 때에 끝나는 효과는 건 쪽이 이름으로 뺀다
posteffect clear @s
