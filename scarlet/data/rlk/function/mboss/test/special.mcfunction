# /function rlk:mboss/test/special {id:"scarlet"} (= rlk:boss/test/special): start the special fight <id> now as a test
# (#mbTest 1: the end line test/won; test/stop ends it without hooks). {id:"help"}: the special ids (test/help_special).
$data modify storage rlk:tmp hq set value "$(id)"
execute if data storage rlk:tmp {hq:"help"} run return run function rlk:mboss/test/help_special
$function rlk:mboss/sp/start {id:"$(id)"}
# sp/start accepted it (#spOk 1): the fight (or its wait for the arena) is a test; refused: the reason in the chat
execute if score #spOk mb matches 1 run return run scoreboard players set #mbTest mb 1
$function rlk:mboss/test/refused {id:"$(id)"}
