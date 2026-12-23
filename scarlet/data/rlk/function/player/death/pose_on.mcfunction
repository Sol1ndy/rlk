# 사망 자세 켜기 (@s = 플레이어, at 몸 rlk_body). 라운드 D 계약(tools/dev/plan/combat/d_brief.md 2): 레인 DM 이 채운다 — 지금 캐릭터의 아바타가
# 무릎을 꿇고 고개를 떨구는 동작을 시작하고 끝 자세로 멈춰 있는다(player/death/pose_off 까지). 레인 DS 는 이 두 함수만 부른다.
#
# 동작은 char/motion/death/on(생성: tools/build_player_beat.mjs, 원본 tools/player_motion/beat/clips.json 의 death)이 한다:
#  - 평소의 아바타 리그(rlk_pm)가 그대로 무릎을 꿇는다. 개발자 모드(아바타 없음)는 아무것도 하지 않는다.
#  - 시간표(이 함수를 rlk:tick 의 길에서 부른 틱 = 0): 두 무릎이 바닥에 #dmKnee tmp(12) · 고개가 다 떨어짐 #dmHead tmp(22) · 끝 자세
#    #dmLen tmp(26)부터 멈춤. 무릎이 닿는 틱에 낮은 쿵 소리(바닐라 소리) 하나. 예약 함수(schedule)에서 부르면 모두 한 틱씩 늦다(자세를 움직이는
#    char/motion/death/run 이 틱 끝에 돌기 때문).
#  - 켜져 있는 동안(dmOn 1) 리그는 아바타(rlk_av)에 타고 아바타의 방향을 본다: 아바타를 tp 하거나 돌리면 그 틱에 따라간다. 클립 · 걸음 ·
#    박자 동작 · 닷지가 리그를 가져가지 않고, 정리(char/motion/stop · /reload · 아바타를 새로 만듦)로 리그가 없어지면 그 틱 끝에 지금
#    프레임으로 다시 선다. 두 번 불러도 같다(둘째는 아무것도 바꾸지 않는다).
#  - 넉다운으로 누워 있다가 쓰러지면(#dmLie tmp 1: player/death/start) 누운 채로 있다가, 검은 화면 아래에서 사망 공간으로 갈 때 끝 자세가 된다
#    (player/death/enter 의 char/motion/death/kneel).
function rlk:char/motion/death/on
