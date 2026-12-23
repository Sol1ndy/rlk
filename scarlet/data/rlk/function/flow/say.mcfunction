# (매크로 k) 흐름 글 txt.<k> 를 띄울 차례로 둔다(rlk:flow pk). flow/tick 이 플레이어의 큰 제목(vBig)이 비면 flow/say_now 로 띄운다
# (사망 연출이 밝아지는 동안 · 다른 큰 제목 위에 덮지 않음). 새 글이 오면 기다리던 글은 버린다. 표(flow/text)에 없는 키면 아무것도 띄우지 않는다.
data remove storage rlk:flow pk
$execute if data storage rlk:flow txt.$(k) run data modify storage rlk:flow pk set value {k:"$(k)"}
