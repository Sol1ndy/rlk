# @s = 아바타, 밀려난 틱에만 (macro: x z). tp 의 x · z 가 절대 좌표라 그 축의 속도도 0 이 된다(TeleportCommand: 상대 좌표인 축의 속도만 남긴다);
# 그래도 가로 속도는 직접 0 으로 적어 둔다
$tp @s $(x) ~ $(z)
data modify entity @s Motion[0] set value 0.0d
data modify entity @s Motion[2] set value 0.0d
