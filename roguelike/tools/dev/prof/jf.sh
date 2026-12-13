#!/bin/bash
# jf.sh start <name> | dump <name>
JD=$(ls -d ${RLK_DEV:?}/jdk/jdk-25*); PID=$($(dirname $0)/srv.sh pid)
case $1 in start) $JD/bin/jcmd $PID JFR.start name=$2 settings=profile ;; dump) $JD/bin/jcmd $PID JFR.dump name=$2 filename=${RLK_PROF_OUT:-.}/$2.jfr; $JD/bin/jcmd $PID JFR.stop name=$2 ;; esac
