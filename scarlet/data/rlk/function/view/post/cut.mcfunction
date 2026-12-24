# 황광 난참의 화면 (@s = 플레이어; p/kcut 의 타격 다음 틱): 가장자리의 분홍 막과 색 갈라짐. 5틱에 스스로 걷히고, 6틱 뒤에 뺀다
posteffect remove @s rlk:cut_veil
posteffect add @s rlk:cut_veil
schedule function rlk:view/post/cut_off 6t replace
