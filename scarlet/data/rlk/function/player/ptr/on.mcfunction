# 가상 마우스 포인터를 켠다 (@s = 플레이어). 시선을 정해진 방향으로 돌려놓고 포인터를 화면 한가운데에 둔다. 사망 공간이 쓴다(player/death/enter: 화면이 다
# 검은 틱). 쓰는 쪽이 할 일: 포인터의 표시(태그 rlk_ptr)를 화면의 눈 앞 정해진 자리에 소환하고(player/death/ui_draw), 몇 틱 뒤부터 매 틱
# player/ptr/tick(자리) → 그 자리가 누를 것 위인지 #ptOn tmp 에 1 · 0 → player/ptr/show(표시에 적기; 이때부터 보인다)
# 몇 틱을 두는 까닭: 클라이언트가 돌려지기 전에 보낸 시선이 한두 틱 늦게 들어올 수 있다. 그것까지 세면 포인터가 엉뚱한 자리에서 나온다
# 36도 숙인 시선이 한가운데다: 셰이더는 F5 의 앞모습 카메라(반대쪽을 보고 위아래가 뒤집힌다)를 위아래로 알아보는데, 화면의 거의 모든 자리가 수평
# 아래에 있으면 빠르게 휘두른 것과 헷갈리지 않는다. 더 숙이면 화면의 아래 끝에 닿지 못한다: 시선은 90도까지만 숙여진다(tools/build_fade.py 의 PTR_PITCH)
rotate @s 0 36
scoreboard players set #ptYaw tmp 0
scoreboard players set #ptPit tmp 3600
scoreboard players set #ptX tmp 0
scoreboard players set #ptY tmp 0
scoreboard players set #ptUp tmp 0
scoreboard players set #ptA tmp 0
scoreboard players set #ptD tmp 0
scoreboard players set #ptV tmp 0
scoreboard players set #ptOn tmp 0
scoreboard players set #ptLit tmp 0
scoreboard players set #256 tmp 256
scoreboard players set #400 tmp 400
data remove storage rlk:ptr was
