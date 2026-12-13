#!/bin/bash
# usage: RLK_DEV=<dev dir> bash zcbench.sh [seconds per test]  -> the cost table on stdout (zcbench.py).
# Own server dir $RLK_DEV/zcbsrv (made on first use from $RLK_DEV/mcsrv: eula.txt = the user's recorded agreement, README 0-8),
# port 25599, flat world, never paused. Queues on the loadcheck lock; does not kill other java processes.
D=${RLK_DEV:?set RLK_DEV}; B=$D/zcbsrv; HERE=$(cd "$(dirname "$0")" && pwd)
J=$(ls -d $D/jdk/jdk-25*/bin/java | head -1)
if [ ! -d $B ]; then
  mkdir -p $B && cp $D/mcsrv/eula.txt $B/ && grep -qx 'eula=true' $B/eula.txt || { echo "no eula=true in $D/mcsrv"; exit 2; }
  printf '%s\n' 'level-type=minecraft\:flat' generate-structures=false online-mode=false view-distance=4 simulation-distance=4 \
    max-players=2 white-list=true spawn-protection=0 difficulty=easy server-port=25599 pause-when-empty-seconds=-1 \
    spawn-monsters=false spawn-animals=false spawn-npcs=false > $B/server.properties
fi
exec 9>$D/mcsrv/.lock; flock 9
python3 $HERE/zcbench.py $B $J $D/mcjar/server.jar ${1:-9} 9>&-
