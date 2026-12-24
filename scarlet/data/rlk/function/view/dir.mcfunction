# 누르고 있는 이동 키(#f · #s view: view/keys)가 가리키는 쪽 (@s = 플레이어): 화면 기준 여덟 방향. 아바타에서 그쪽으로 1칸 떨어진 자리 → rlk:pos d, 그쪽의 각도 → #tg view.
# 자리는 한 줄 동안만 사는 표식으로 읽는다(view/dir_at): 월드에 두고 쓰던 표식은 먼 순간이동 직후 아직 읽히지 않은 옆 청크로 넘어가면 안 보여서 아바타가 멀리 날아갔다
data remove storage rlk:pos d
execute if score #f view matches 1 if score #s view matches 0 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~0 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches 1 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-45 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches 0 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-90 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches -1 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-135 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches -1 if score #s view matches 0 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~180 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches -1 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~135 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches 0 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~90 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute if score #f view matches 1 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~45 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
