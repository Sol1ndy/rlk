#!/bin/bash
# srv.sh start <pack root> | cmd <console command> | stop | log [n]     — the profiling server ($S/mcprof), one at a time with loadcheck (same lock)
S=${RLK_DEV:?set RLK_DEV to the dev folder (README 0-8)}; P=$S/mcprof; J=$(ls -d $S/jdk/jdk-25*)/bin
case $1 in
start)
  cd $P; rm -rf world/datapacks/roguelike; mkdir -p world/datapacks/roguelike; cp -r $2/pack.mcmeta $2/data world/datapacks/roguelike/
  rm -f in.fifo run.log; mkfifo in.fifo
  ( flock 9; sleep 100000 9>&- > in.fifo & H=$!; timeout ${PROF_MAX:-900} $J/java -Xmx${PROF_HEAP:-4G} -XX:+UnlockDiagnosticVMOptions -XX:+DebugNonSafepoints -jar $S/mcjar/server.jar --nogui 9>&- < in.fifo > run.log 2>&1; kill $H ) 9>$S/mcsrv/.lock > /dev/null 2>&1 &
  until grep -qE "Done \([0-9.]+s\)|Failed to start" run.log 2>/dev/null; do sleep 2; done; grep -E "Done \(|Failed to start" run.log | sed 's/.*\]: //' ;;
cmd) shift; echo "$*" > $P/in.fifo ;;
stop) P0=$($0 pid); [ -n "$P0" ] && { timeout 5 bash -c "echo stop > $P/in.fifo"; for i in $(seq 60); do kill -0 $P0 2>/dev/null || break; sleep 1; done; kill $P0 2>/dev/null; }; echo stopped ;;   # a server whose console pipe is gone never reads "stop": killed after a minute
log) tail -n ${2:-20} $P/run.log | sed 's/^\[[0-9:]*\] \[[^]]*\]: //' | cut -c1-${3:-300} ;;
pid) for p in $(pgrep -f "Xmx[0-9]+[GM] -XX:.UnlockDiagnosticVMOptions.*$S/mcjar/server.jar"); do [ "$(cat /proc/$p/comm)" = java ] && echo $p; done | head -1 ;;
esac
