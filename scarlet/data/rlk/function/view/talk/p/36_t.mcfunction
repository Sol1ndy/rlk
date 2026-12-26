# (매크로 n 이름, lh · lb · le 이름의 폭만큼의 빈칸)
$data modify storage rlk:talk l set value {t:"$(n)(이)라고? 어째 익숙한 이름이구만.",q:[]}
$data modify storage rlk:talk d.extra[5].text set value "$(lh)"
$data modify storage rlk:talk d.extra[10].text set value "$(lb)"
$data modify storage rlk:talk d.extra[15].text set value "$(le)"
