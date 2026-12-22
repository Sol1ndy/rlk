#!/bin/bash
# flow_copy.sh <pack root> <out dir> [<max HP>] — a copy of the pack for the bot runs (flow walkthrough s_flow_a/b/c/d.txt; with
# <max HP> also the gate-6 smoke runs s_scarlet.txt · s_scarlet_death.txt, README 7절 6 · 7); never commit the copy.
# The copy: every flow step and the parry / dodge results print `say FLOW <function>` (the server log shows the order), and a
# helper tick function flowtest:tick presses F (player/f_key) on a trainer's tick 18 when `#ftPar fl` is 1 (parriable trainers)
# or 2 (any trainer), and right-clicks (combat/rclick_do) on an unparriable trainer's tick 18 when `#ftDg fl` is 1: the bot
# cannot time a key to a hit by itself. <max HP> replaces the fixed stat #stHp tmp 268 of load.mcfunction (gate 6 uses 2680: the
# bot only clicks, it never parries or dodges, and must live through the timed fight section).
set -e; SRC=${1:?pack root}; P=${2:?out dir}; HP=${3:-}; rm -rf $P; mkdir -p $P; cp -r $SRC/pack.mcmeta $SRC/data $P/; F=$P/data/rlk/function
for h in flow/on_join flow/on_field_built flow/on_death flow/on_clear flow/zone/start flow/zone/clear flow/zone/retry flow/arena/enter \
  flow/arena/back flow/arena/look_home flow/intro flow/hold/start flow/hold/end flow/clear/show flow/retry flow/restart flow/hold/cage \
  flow/rebuild_seen flow/tr/ch_stop player/on_respawn player/def/par3 player/def/pd player/def/loose view/spawn; do
  sed -i "1a say FLOW $h" $F/$h.mcfunction; done
if [ -n "$HP" ]; then
  grep -q '^scoreboard players set #stHp tmp 268$' $F/load.mcfunction || { echo "flow_copy: no '#stHp tmp 268' line in load"; exit 1; }
  sed -i "s/^scoreboard players set #stHp tmp 268\$/scoreboard players set #stHp tmp $HP/" $F/load.mcfunction
fi
sed -i '1a $say FLOW say_now $(k)' $F/flow/say_now.mcfunction
mkdir -p $P/data/flowtest/function
cat > $P/data/flowtest/function/tick.mcfunction <<'EOT'
execute if score #ftPar fl matches 1 if entity @e[tag=rlk_fl_tr,tag=!rlk_fl_np,scores={flTk=18}] as @a[tag=player,scores={dead=0}] at @s run function rlk:player/f_key
execute if score #ftPar fl matches 2 if entity @e[tag=rlk_fl_tr,scores={flTk=18}] as @a[tag=player,scores={dead=0}] at @s run function rlk:player/f_key
execute if score #ftDg fl matches 1 if entity @e[tag=rlk_fl_tr,tag=rlk_fl_np,scores={flTk=18}] as @a[tag=player,scores={dead=0}] at @s run function rlk:combat/rclick_do
EOT
python3 -c "
import json, sys; p=sys.argv[1]; d=json.load(open(p)); d['values'].append('flowtest:tick'); json.dump(d, open(p, 'w'))" $P/data/minecraft/tags/function/tick.json
echo "flow copy: $P${HP:+ (#stHp $HP)}"
