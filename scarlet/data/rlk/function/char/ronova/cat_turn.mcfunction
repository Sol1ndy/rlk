# round Z (레인 ZC): 법구가 도는 각. #t1 tmp = 게임 시간. cat_tick 이 10틱마다(게임 시간 % 10 = 0), cat_spawn 이 만든 틱에 부른다.
# 목표 = 10틱 뒤의 각 ((게임 시간 + 10) × 3) % 360. 탄 디스플레이는 회전을 teleport_duration(조각 = 10)틱에 걸쳐 고르게 보간하므로
# (클라이언트 Entity.commonTick → 보간기: 탄 엔티티도 돈다, 자리는 positionRider 가 덮어쓴다) 10틱에 30도 = 예전의 틱당 3도와 같은 빠르기이고,
# 10틱 뒤에는 예전 식의 각에 닿는다. 서버가 보내는 회전은 틱당 25개에서 10틱에 25개로 준다. 만든 뒤 첫 10틱쯤만 빠르기가 다르다
scoreboard players operation #catY tmp = #t1 tmp
scoreboard players add #catY tmp 10
scoreboard players operation #catY tmp *= #c3 tmp
scoreboard players operation #catY tmp %= #c360 tmp
execute store result storage rlk:rn cat.yaw int 1 run scoreboard players get #catY tmp
function rlk:char/ronova/cat_turn_m with storage rlk:rn cat
