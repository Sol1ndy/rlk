# 스킨을 입는다 (매크로 n: 1 라피 · 2 2B · 3 이브; settings/room/pick, 손으로는 /function rlk:settings/skin/set {n:2}). 언제 불러도 된다: 아바타는 다음 틱에 그
# 스킨으로 다시 서고, 컷신의 배우는 다음에 설 때 그 스킨이다. 월드에 남는다(#skin opt; rlk:reset · /reload 에도)
$scoreboard players set #skin opt $(n)
execute as @a[tag=player,limit=1] run function rlk:char/select
