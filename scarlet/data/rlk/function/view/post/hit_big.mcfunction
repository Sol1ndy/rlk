# Internal: 큰 공격에 맞음 (@s = 플레이어)
posteffect remove @s rlk:hit
posteffect add @s rlk:hit_big
schedule function rlk:view/post/hit_off 9t replace
