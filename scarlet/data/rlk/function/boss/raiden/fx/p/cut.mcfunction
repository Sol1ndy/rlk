# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 큰 타의 날에서 앞으로 뜯겨 나가는 번개. 날이 플레이어를 지나는 자리에서, @s = 몸으로 부른다. {a} = 그때 날이 가는 쪽(도, 정수): 0 = 라이덴의 왼쪽, 90 = 위, 180 = 오른쪽, -90 = 아래. 라이덴이 옆에 있으면(그녀의 앞과 카메라의 사이가 50도를 넘으면) 화면에서 플레이어를 지나 바깥으로 뻗게 좌우를 바꾼다. 4틱
$execute store result storage rlk:rdm fx.a float 0.01745329 run scoreboard players set #rdfA tmp $(a)
execute at @s positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..6.84] if score #rdfA tmp matches -90..90 store result storage rlk:rdm fx.a float -0.01745329 run scoreboard players remove #rdfA tmp 180
execute at @s positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=18.79..] unless score #rdfA tmp matches -90..90 store result storage rlk:rdm fx.a float -0.01745329 run scoreboard players remove #rdfA tmp 180
function rlk:boss/raiden/fx/e/cut with storage rlk:rdm fx
