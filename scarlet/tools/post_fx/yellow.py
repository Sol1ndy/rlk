"""The screen of the golden burst (a9) and of the golden plunge (a10): both start on the tick of the hit (tools/mboss_scarlet/p1.py puts them on and off), burn
down by themselves and leave the middle of the picture to the fight. a9_burst and a10_burst only where the player still stands near the locked spot, which is
then in the lower middle of the picture; away from it a9_far. clock 10: a picture that hangs for up to ten ticks does not start the effect anew (the two hits are
much further apart)."""

EFFECTS = {
    'a9_burst': dict(depth=True, clock=10, note='황광 원참이 터짐: 자리의 땅이 분홍빛을 받고, 화면이 자리를 돌며 쓸리고, 색이 갈라지고, 귀퉁이가 자홍빛(11틱)'),
    'a9_far': dict(clock=10, note='황광 원참이 떨어진 곳에서 터짐: 귀퉁이의 자홍빛만(11틱)'),
    'a10_burst': dict(depth=True, clock=10, note='황광 낙참이 꽂힘: 자리에서 사방으로 쓸리고 땅이 분홍빛을 받는다(8틱)'),
}
