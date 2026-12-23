# 작은 적의 넉다운 (@s = 적, at @s; mob/sk_react): AI 를 끄고 바닥에 주저앉힌다(보이지 않는 디스플레이에 태움 = 앉은 자세). #kdMob 틱 뒤 뛰어 일어난다
# (mob/kd/tick). 원래 AI 가 꺼져 있던 몹이면 rlk_kd_noai 로 기억한다(그로기 · 박자의 멈춤이 끈 것은 원래가 아니다: 일어날 때 켠다)
scoreboard players operation @s kdT = #kdMob sk
scoreboard players set @s stunT 1
execute if score @s flTk matches -2147483648.. run scoreboard players set @s flTk -20
execute if data entity @s {NoAI:1b} unless entity @s[tag=rlk_bal_grog] unless entity @s[tag=rlk_bt_noai] run tag @s add rlk_kd_noai
execute if entity @s[tag=rlk_bal_noai] run tag @s add rlk_kd_noai
data merge entity @s {NoAI:1b,Motion:[0.0d,0.0d,0.0d]}
execute positioned ~ ~0.12 ~ run summon minecraft:block_display ~ ~ ~ {Tags:["rlk_kd_seat","rlk_kd_new"]}
execute unless predicate rlk:on_ground as @e[type=minecraft:block_display,tag=rlk_kd_new,limit=1] at @s run function rlk:mob/kd/drop
ride @s mount @e[type=minecraft:block_display,tag=rlk_kd_new,limit=1]
tag @e[type=minecraft:block_display,tag=rlk_kd_new] remove rlk_kd_new
function rlk:player/sk/fx/down
