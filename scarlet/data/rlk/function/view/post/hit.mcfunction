# 체력이 줄어든 타격의 화면 (@s = 플레이어; player/take_damage 의 끝, 막은 타격은 부르지 않는다): 붉은 가장자리와 짧은 흔들림. 패링할 수 없는
# 큰 공격(#hbN tmp 1)은 더 두껍고 세다. 효과는 스스로 걷히고(6틱 · 8틱), 그다음 틱에 뺀다: 다음 타격이 처음부터 다시 걸 수 있다
execute if score #hbN tmp matches 1 run return run function rlk:view/post/hit_big
posteffect add @s rlk:hit
schedule function rlk:view/post/hit_off 7t replace
