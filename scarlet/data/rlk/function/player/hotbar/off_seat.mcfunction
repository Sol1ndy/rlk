# (매크로 id; @s = 플레이어) 왼손의 채움 아이템에 마법 부여를 붙인다(player/hotbar/off)
$return run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:enchantments":{"$(id)":1},"minecraft:enchantment_glint_override":false}}
