# 경기장의 판이 바뀐 월드: 지어 둔 맵의 경기장이 이 팩의 판(도장 hr_field@2:<겉모습>)이 아니면 경기장 상자를 새 판으로 다시 짓는다(약 45틱).
# 팩을 바꿔 넣은 뒤 처음 읽을 때 flow/init 이 부르고, 도장이 맞을 때까지(#flRn 1) flow/tick 이 1초마다 다시 부른다. 실행자 없음.
# 플레이어가 경기장 안에 있거나 홍련전 중이어도 된다: 한 층은 한 틱 안에 지워지고 채워진다. 2페이즈의 붉은 겉모습은 홍련전이 다시 청한다.
execute unless score #fieldBuilt field matches 1 run return 0
execute if data storage rlk:mboss {built_hr_field:"hr_field@2:moon"} run return run scoreboard players set #flRn fl 0
execute if data storage rlk:mboss {built_hr_field:"hr_field@2:crimson"} run return run scoreboard players set #flRn fl 0
execute if data storage rlk:mboss {built_hr_field:"hr_field@2:dark"} run return run scoreboard players set #flRn fl 0
scoreboard players set #flRn fl 1
execute if score #mbArBuild mb matches 1.. run return 0
function rlk:mboss/ar/hr_field/fl_on
execute in minecraft:overworld run function rlk:mboss/arena/hr_field/build
scoreboard players set #flLk fl 1
