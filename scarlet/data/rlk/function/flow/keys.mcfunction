# 키 설정 안내 (@s = 플레이어; flow/on_join 이 첫 공터를 깰 때까지 들어올 때마다, 시험 /function rlk:flow/keys). 닷지 = 바닐라 「달리기」 키, 패링 = 「양손 바꾸기」
# 키라 키 설정에서 옮겨야 Shift · E 로 쓸 수 있다(서버는 키 설정을 읽거나 바꾸지 못한다). 글은 flow/text 의 keys(이름 = translate, 지금 키 = keybind)
scoreboard players set #flKey fl 1
tellraw @s {nbt:"txt.keys",storage:"rlk:flow",interpret:true}
