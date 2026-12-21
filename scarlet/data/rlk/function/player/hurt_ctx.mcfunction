# 플레이어가 엔티티에게 맞은 순간 (@s = 플레이어, 발전과제 rlk:hurt_ctx 보상). scarlet/ 팩: 원소 · 몹 레벨이 없어 피해 문맥만 남는다
advancement revoke @s only rlk:hurt_ctx
# 피해 문맥(전투 개편 C): 몸이 플레이어 자신일 때(개발자 모드)만 — 다음 틱 player/vanilla_hit → take_damage 가 읽음
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
scoreboard players set #hcC tmp 0
execute if entity @s[tag=rlk_body] on attacker run function rlk:player/def/ctx_va
