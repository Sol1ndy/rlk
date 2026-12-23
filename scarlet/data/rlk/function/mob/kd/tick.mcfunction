# 넘어져 있는 작은 적의 매 틱 (@s = 적, at @s; mob/tick, kdT 1 이상, 박자가 세계를 멈춘 틱은 빼고)
scoreboard players remove @s kdT 1
# 그사이 다른 상태(그로기 · 박자)가 끝나며 AI 를 켰으면 다시 끈다: 원래 켜져 있던 것이다
execute unless data entity @s {NoAI:1b} run function rlk:mob/kd/hold
execute if score @s kdT matches ..0 run function rlk:mob/kd/end
