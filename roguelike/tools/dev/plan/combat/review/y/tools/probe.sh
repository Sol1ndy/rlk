#!/bin/bash
# lane YC: the real 26.3 server probe of the hold's veil (a copy of the dev server dir, under the shared loadcheck lock).
#   probe.sh <roguelike dir> <tag>
S=/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad
P=/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad/cb/yc/probe; SRV=/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad/cb/yc/srv; SRC=$(cd "$1" && pwd); TAG=$2
J=$(ls -d $S/jdk/jdk-25* | head -1)/bin/java; JAR=$S/mcjar/server.jar
exec 9>$S/mcsrv/.lock; flock 9
pkill -x java 2>/dev/null; sleep 1
rm -rf $SRV; mkdir -p $SRV
cp -r $S/mcsrv/world $S/mcsrv/libraries $S/mcsrv/versions $S/mcsrv/eula.txt $S/mcsrv/server.properties $SRV/ 2>/dev/null
for f in ops.json whitelist.json banned-ips.json banned-players.json usercache.json; do cp $S/mcsrv/$f $SRV/ 2>/dev/null; done
sed -i 's/^pause-when-empty-seconds=.*/pause-when-empty-seconds=-1/' $SRV/server.properties
rm -rf $SRV/world/datapacks/roguelike; mkdir -p $SRV/world/datapacks/roguelike
cp -r $SRC/pack.mcmeta $SRC/data $SRV/world/datapacks/roguelike/
cd $SRV || exit 2
rm -f in.fifo; mkfifo in.fifo
sleep 100000 9>&- > in.fifo & HOLD=$!
L=$P/$TAG.log
timeout 600 $J -Xmx3G -jar $JAR --nogui 9>&- < in.fifo > $L 2>&1 &
SP=$!
until grep -qE "Done \([0-9.]+s\)|Failed to start|Stopping server" $L || ! kill -0 $SP 2>/dev/null; do sleep 3; done
grep -qE 'Done \([0-9.]+s\)' $L || { echo "probe: server did not start"; kill $HOLD; exit 2; }
send() { echo "$1" > in.fifo; sleep ${2:-0.4}; }
B='@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'; A='@e[type=minecraft:mannequin,tag=rlk_av,limit=1]'
send 'forceload add 0 0 16 16' 3
send 'say Y1 the scene: the framework body summon line, an avatar, a shield shell, a mark, an effect card, the dodge ghost'
send 'summon minecraft:husk 3.5 120 3.5 {Tags:["rlk_room","rlk_mb_body","rlk_probe"],PersistenceRequired:1b,NoAI:1b,NoGravity:1b,Silent:1b,IsBaby:0b,Glowing:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0,show_particles:0b}]}' 0.6
send 'summon minecraft:mannequin 8.5 120 3.5 {Tags:["rlk_view","rlk_av","rlk_body","rlk_probe"],NoGravity:1b,Glowing:1b,hide_description:1b}' 0.6
send 'summon minecraft:text_display 8.5 120 3.5 {Tags:["rlk_shfx","rlk_probe"],text:{text:" "},background:1220905983}'
send 'summon minecraft:block_display 3.5 121 3.5 {Tags:["rlk_armk","rlk_probe"],block_state:{id:"minecraft:red_stained_glass"}}'
send 'summon minecraft:text_display 8.5 121 3.5 {Tags:["rlk_cb_fx","rlk_cb_spark","rlk_probe"],text:{text:"x"}}'
send 'summon minecraft:mannequin 9.5 120 3.5 {Tags:["rlk_cb_fx","rlk_cb_ghost","rlk_pet","rlk_probe"],NoGravity:1b,Glowing:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0,show_particles:0b,ambient:1b}]}' 0.6
send "attribute $B minecraft:scale get"
send "attribute $A minecraft:scale get"
send 'say Y2 veil_in + veil'
send 'function rlk:mboss/cam/veil_in' 0.6
send 'function rlk:mboss/cam/veil' 0.6
send "attribute $B minecraft:scale get"
send "attribute $A minecraft:scale get"
send "attribute $B minecraft:scale base get"
send "data get entity $B Glowing"
send "data get entity $A Glowing"
send "data get entity $B attributes"
send 'data get entity @e[tag=rlk_shfx,limit=1] view_range'
send 'data get entity @e[tag=rlk_armk,limit=1] view_range'
send 'execute if entity @e[tag=rlk_mb_veil]'
send 'execute if entity @e[tag=rlk_cb_fx,type=!minecraft:mannequin]'
send 'execute if entity @e[tag=rlk_cb_ghost]'
send 'data get entity @e[type=minecraft:mannequin,tag=rlk_cb_fx,limit=1] Pos'
send 'say Y3 a second veil tick (nothing new), then unveil'
send 'function rlk:mboss/cam/veil' 0.6
send 'function rlk:mboss/cam/unveil' 0.6
send "attribute $B minecraft:scale get"
send "attribute $A minecraft:scale get"
send "data get entity $B attributes"
send 'execute if entity @e[tag=rlk_shfx]'
send 'data get entity @e[tag=rlk_armk,limit=1] view_range'
send 'execute if entity @e[tag=rlk_mb_veil]'
send 'say Y4 the sequence start lines parse and run without a player'
send "execute as $B at @s run function rlk:boss/scarlet/seq/ending/start" 1
send 'execute if entity @e[tag=rlk_mb_cam]'
send 'kill @e[tag=rlk_probe]'
send 'function rlk:mboss/cam/kill'
sleep 1
send 'stop'
wait $SP; kill $HOLD 2>/dev/null
echo "probe $TAG: $(grep -c 'Failed to load function' $L) function load failure(s), log $L"
