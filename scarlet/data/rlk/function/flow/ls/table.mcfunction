# 길에서 홍련이 채팅으로 하는 조작법의 말 (flow/init). 글이 서는 곳은 여기 하나다: 고치고 /reload 하면 된다. 언제 · 어떤 차례로 뜨는지는 flow/ls/tick, 모양은 flow/ls/line.
# ls[n] = n 번째 줄(1 ~ 9). 한 판에 한 번씩, 언제나 이 차례로 뜬다
#   t 「홍련: 」 뒤에 이어지는 조각들. 색을 적지 않은 조각은 본문의 색 "#EDEEF0" 이다. 대괄호에 든 키는 괄호까지 "#F7D488", 누르는 글은 "#9FD0F5" 에 밑줄. 이 색들과 이름의 "#E9B872" 는 다른 글에 쓰지 않는다:
#     흰 방에서는 셰이더가 이 색의 글을 그리지 않는다(settings/open 의 두 줄과 같다). 맨 앞의 빈 조각은 남겨 둔다(그 자리의 조각은 제 색을 잃는다)
#   w 그 줄을 읽을 틱: 다음 줄은 그 뒤에 뜬다. 띄어쓰기와 부호를 뺀 아홉 글자에 20틱, 적어도 70. 글을 고치면 함께 고친다
# 누르는 글이 든 줄은 아홉째다: 줄의 차례를 바꾸면 flow/ls/say · flow/tick 의 9 도 바꾼다
data modify storage rlk:flow ls set value [{}]
data modify storage rlk:flow ls append value {w:70,t:[{text:""},{text:"[ SHIFT ]",color:"#F7D488"},{text:" 키로 닷지가 가능하네. 적의 공격을 회피할 수 있지."}]}
data modify storage rlk:flow ls append value {w:70,t:[{text:""},{text:"또 "},{text:"[ F ]",color:"#F7D488"},{text:" 키로는 막기가 가능하네. 적의 공격을 적은 피해로 흘릴 수 있지."}]}
data modify storage rlk:flow ls append value {w:78,t:[{text:""},{text:"적이 공격하는 정확한 타이밍에 키를 입력하면 '퍼펙트 닷지'와 '퍼펙트 패링'이 발동되네."}]}
data modify storage rlk:flow ls append value {w:85,t:[{text:""},{text:"각각 '버스트 에너지'와 '베타 에너지'를 소량 얻을 수 있고, 퍼펙트 패링은 적의 균형치를 하나 깎네."}]}
data modify storage rlk:flow ls append value {w:70,t:[{text:""},{text:"적의 체력 밑에 있는 노란색 마름모가 보일 걸세. 그것이 균형치네."}]}
data modify storage rlk:flow ls append value {w:70,t:[{text:""},{text:"균형치를 다 깎으면 적이 그로기 상태에 빠질 걸세."}]}
data modify storage rlk:flow ls append value {w:92,t:[{text:""},{text:"베타 에너지는 '베타 스킬'을 발동하는 데, 버스트 에너지는 '버스트 스킬'을 발동하는 데 필요한 에너지네."}]}
data modify storage rlk:flow ls append value {w:102,t:[{text:""},{text:"베타 스킬은 "},{text:"[ RIGHT CLICK ]",color:"#F7D488"},{text:" + "},{text:"[ 숫자 키(1, 2, 3, 4) ]",color:"#F7D488"},{text:" 로, 버스트 스킬은 "},{text:"[ ALT ]",color:"#F7D488"},{text:" + "},{text:"[ 숫자 키(1, 2, 3, 4) ]",color:"#F7D488"},{text:" 로 발동 가능하네."}]}
data modify storage rlk:flow ls append value {w:70,t:[{text:""},{text:"스킬에 대한 정보는 "},{text:"[ 여기 ]",color:"#9FD0F5",underlined:true,click_event:{action:"run_command",command:"/trigger rlkSet set 20"}},{text:" 를 눌러 확인할 수 있네."}]}
# lz[n] = 공터 n 에서 하는 말: a 앞 공터까지의 마지막 줄 · g 이 공터의 마지막 줄(a 다음부터 g 까지를 한다) · d 공터의 가운데에서 몇 칸 안에 들어오면 말하기 시작하나(걸어서 공터에 들어설 때는 다 읽은 뒤다).
# 0 은 싸움이 시작된 뒤, 적의 머리 위가 보일 때
data modify storage rlk:flow lz set value [{},{a:0,g:2,d:58},{a:2,g:4,d:62},{a:4,g:6,d:0},{a:6,g:9,d:90}]
