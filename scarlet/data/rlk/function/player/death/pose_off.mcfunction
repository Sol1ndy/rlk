# 사망 자세 끄기 (@s = 플레이어). 라운드 D 계약(tools/dev/plan/combat/d_brief.md 2): 레인 DM 이 채운다 — 아바타를 평소 모습으로 되돌린다
# (여러 번 불러도 같음; 사망 자세가 아니어도 안전).
#
# char/motion/death/off(생성: tools/build_player_beat.mjs): 자세의 리그를 지우고 상태를 새로 만든 아바타와 같게 비운다(char/motion/stop). 다음
# char/motion/tick 이 평소의 리그를 다시 세운다. 자세가 켜져 있지 않으면 아무것도 하지 않는다.
function rlk:char/motion/death/off
