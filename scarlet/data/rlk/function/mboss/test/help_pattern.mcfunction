# {id:"help"} of test/pattern and test/lock (also the rlk:boss/test aliases): the running boss's own numbers.
execute if entity @e[tag=rlk_mb_body,limit=1] run return run function rlk:mboss/d/test_help
function rlk:help/head {cmd:"/function rlk:mboss/test/pattern {id:…}",what:"번호는 보스마다 다릅니다(진행 중인 보스 없음) · 보스를 누르면 그 번호 목록"}
tellraw @s [{text:"",click_event:{action:"suggest_command",command:'/function rlk:boss/scarlet/test/help'},hover_event:{action:"show_text",value:'/function rlk:boss/scarlet/test/help'}},{text:"  scarlet",color:"yellow"},{text:" — ",color:"dark_gray"},{text:"홍련",color:"white"}]
tellraw @s [{text:"",click_event:{action:"suggest_command",command:'/function rlk:boss/raiden/test/help'},hover_event:{action:"show_text",value:'/function rlk:boss/raiden/test/help'}},{text:"  raiden",color:"yellow"},{text:" — ",color:"dark_gray"},{text:"라이덴 쇼군",color:"white"}]
