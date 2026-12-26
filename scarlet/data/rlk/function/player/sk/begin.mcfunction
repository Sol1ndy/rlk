# 스킬의 한 단계를 시작한다 (@s = 플레이어; #id 스킬(1 ~ 4 베타, 5 ~ 8 버스트) · #st 단계(0 본 동작, 1 추가타)): player/sk/in/try · try_b · chain 이 부른다
# 하던 것을 끊는다: 평타(아직 안 들어간 타격 · 콤보 · 선입력) · 선입력한 닷지 · 패링의 창 · 닷지의 창 · 밀려남 · 박자의 동작
scoreboard players set @s comboStep 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s atkCD 0
scoreboard players set @s dgBuf 0
scoreboard players set #jBuf view 0
scoreboard players set @s parAt -1000000
# 닷지의 퍼펙트 창도 닫는다: 열어 두면 닷지 바로 뒤에 쓴 스킬의 첫 틱들에 온 공격이 퍼펙트 닷지가 되어 스킬을 쓰는 몸이 뒤로 물러난다
scoreboard players set @s dgAt -1000000
scoreboard players set #dgEnd cb -1000000
# 밀려나던 몸도 선다(슈퍼아머)
kill @e[type=minecraft:marker,tag=rlk_plkb]
function rlk:player/def/beat/act
# 몇째로 쓴 스킬인가: 여러 번 맞는 스킬도 한 번으로 세는 쪽(라이덴의 북: boss/raiden/drum/hit)이 본다
scoreboard players add #cs sk 1
scoreboard players set #t sk 0
scoreboard players set #gr sk 0
scoreboard players set #n0 sk 0
scoreboard players set #fq sk 0
scoreboard players set #rdy sk 0
scoreboard players set #hd sk 0
tag @e[tag=rlk_skk] remove rlk_skk
tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
# 나갈 쪽은 평타와 같다(사용자 12-24: 「스킬도 이동방향으로」): 누르고 있는 이동 키의 쪽, 없으면 가까운 적이나 몸이 보던 쪽. 쇼크 웨이브와 라이징 브레이크는 그쪽 멀리 있는 적도.
# 스킬 설명의 무대(태그 rlk_shw: settings/room/sk/on)에서는 고르지 않는다: 선 채로 보던 쪽이다
execute unless entity @s[tag=rlk_body] unless entity @s[tag=rlk_shw] if entity @e[tag=rlk_av,limit=1] run function rlk:combat/face
execute if score #id sk matches 4 unless entity @s[tag=rlk_body] unless entity @s[tag=rlk_shw] if entity @e[tag=rlk_av,limit=1] run function rlk:player/sk/aim_far
execute if score #id sk matches 6 unless entity @s[tag=rlk_body] unless entity @s[tag=rlk_shw] if entity @e[tag=rlk_av,limit=1] run function rlk:player/sk/b2/aim
# 단계마다: 클립 · 풀리는 틱 · 슈퍼아머의 끝 · 고른 적을 따라 도는 틱(vAimT)
execute if score #id sk matches 1 if score #st sk matches 0 run function rlk:player/sk/s1/go
execute if score #id sk matches 1 if score #st sk matches 1 run function rlk:player/sk/s1/go2
execute if score #id sk matches 2 if score #st sk matches 0 run function rlk:player/sk/s2/go
execute if score #id sk matches 2 if score #st sk matches 1 run function rlk:player/sk/s2/go2
execute if score #id sk matches 3 run function rlk:player/sk/s3/go
execute if score #id sk matches 4 if score #st sk matches 0 run function rlk:player/sk/s4/go
execute if score #id sk matches 4 if score #st sk matches 1 run function rlk:player/sk/s4/go2
execute if score #id sk matches 5 run function rlk:player/sk/b1/go
execute if score #id sk matches 6 run function rlk:player/sk/b2/go
execute if score #id sk matches 7 run function rlk:player/sk/b3/go
execute if score #id sk matches 8 run function rlk:player/sk/b4/go
# go/<클립> 이 잠금을 푸므로 그 뒤에 잠근다
function rlk:char/motion/control/lock
# 슈퍼아머. 템페스트(8)는 슈퍼아머 대신 무적이다(#inv: player/sk/b4/go)
execute if score #id sk matches ..7 unless score #sa sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/sa_on
execute if score #id sk matches ..7 run scoreboard players set #sa sk 1
# HUD 의 발동 섬광: 칸 번호 1 ~ 4, 버스트면 붉게(#flB)
scoreboard players operation #flN sk = #id sk
scoreboard players set #flB sk 0
execute if score #id sk matches 5.. run scoreboard players set #flB sk 1
execute if score #id sk matches 5.. run scoreboard players remove #flN sk 4
scoreboard players set #flT sk 6
