# 대사 표시의 준비(rlk:load): 떠 있던 것을 지우고, 빈 그림을 저장소 rlk:talk def 에 둔다. d = 지금 그림, l = 지금 쪽(t 글, q 남은 단계, m 남은 입 모양) # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/off
scoreboard players set #tkL sk 3
data remove storage rlk:talk l
data remove storage rlk:talk d
data modify storage rlk:talk def set value {text:"",font:"rlk:talk",shadow_color:0,extra:[{text:"",font:"rlk:talk",color:"#FC0000"},{text:"",font:"rlk:talk",color:"#FC0005"},{text:"",font:"rlk:talk",color:"#FC0004"},{text:"홍련",font:"rlk:talk_n",color:"#FC0006"},{text:"홍련",font:"rlk:talk_n",color:"#FC0003"},{text:"",font:"rlk:talk",color:"#FFFFFF"},{text:"",font:"rlk:talk",color:"#FC0002"},{text:"",font:"rlk:talk",color:"#FC0002"},{text:"",font:"rlk:talk",color:"#FC0002"},{text:"",font:"rlk:talk",color:"#FC0002"},{text:"",font:"rlk:talk",color:"#FFFFFF"},{text:"",font:"rlk:talk",color:"#FC0001"},{text:"",font:"rlk:talk",color:"#FC0001"},{text:"",font:"rlk:talk",color:"#FC0001"},{text:"",font:"rlk:talk",color:"#FC0001"},{text:"",font:"rlk:talk",color:"#FFFFFF"}]}
