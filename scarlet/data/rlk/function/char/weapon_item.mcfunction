# 기본공격 아이템 = 캐릭터의 무기 (@s = 플레이어; 매크로 item model: 저장소 rlk:chars cur.weapon). 이름 · 설명 · 툴팁이 없다. 넣으려면 item_name · lore 를 여기에 적고
# tooltip_display 를 {hidden_components:["minecraft:unbreakable"]} 로 바꾼 뒤(통째로 지우면 바닐라의 「부서지지 않음」 줄이 뜬다) 판 번호 v 를 여기와
# player/hotbar/place 에서 같이 올린다(가지고 있던 무기도 새로 만들어진다). item_name 은 숫자 1 을 눌러 이 칸으로 돌아올 때마다 화면 아래에 2초쯤
# 뜬다: 스킬을 쓸 때 글이 뜨지 않게 하려면 이름도 lore 의 첫 줄에 적는다
$item replace entity @s hotbar.0 with $(item)[minecraft:item_name={text:""},minecraft:item_model="$(model)",minecraft:attribute_modifiers=[],!minecraft:piercing_weapon,!minecraft:kinetic_weapon,!minecraft:minimum_attack_charge,minecraft:unbreakable={},minecraft:tooltip_display={hide_tooltip:true},minecraft:custom_data={rlk_ui:{role:"attack",v:5,sk:1}}]
