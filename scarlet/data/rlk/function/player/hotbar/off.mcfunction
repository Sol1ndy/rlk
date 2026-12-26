# 왼손의 채움 아이템을 만든다 (@s = 플레이어; player/hotbar/fill)
item replace entity @s weapon.offhand with minecraft:iron_sword[minecraft:item_model="rlk:empty",minecraft:item_name={text:""},minecraft:tooltip_display={hide_tooltip:true},minecraft:attribute_modifiers=[],!minecraft:piercing_weapon,!minecraft:kinetic_weapon,!minecraft:minimum_attack_charge,minecraft:unbreakable={},minecraft:custom_data={rlk_off:1b}]
# 마법 부여 rlk:seat: 웅크리기 입력이 있는 동안 플레이어 자신의 틱마다 view/seat_again 을 부른다. 이것을 모르는 세계(데이터팩을 갈고 /reload 만 한 뒤: 레지스트리는 세계를 다시 열 때 읽는다)면 매크로가 실패한다
# → #stE view 0: 웅크린 동안 플레이어를 받침 자리로 옮기기만 한다(view/ride_tick)
data modify storage rlk:pos e set value {id:"rlk:seat"}
scoreboard players set #stE view 0
execute store success score #stE view run function rlk:player/hotbar/off_seat with storage rlk:pos e
