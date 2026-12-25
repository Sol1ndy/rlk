# {title,sub,color}: the fight's title (sp/win_title) and sub. The name over the bar is a picture of the registry's name (tools/build_bossbar.py).
$data modify storage rlk:mboss cur.title set value {text:"$(title)",color:"$(color)",bold:true}
$data modify storage rlk:mboss cur.sub set value "$(sub)"
