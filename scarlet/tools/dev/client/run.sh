#!/bin/bash
# run.sh start [W H] | stop | shot <png> | probe — 진짜 클라이언트를 가상 화면(RLK_DISPLAY, 기본 77)에서 켠다(소프트웨어 Vulkan). 접속 이름은 Bot(오프라인).
# 환경: RLK_CLIENT(get.py 가 받은 폴더), RLK_DEV(jdk 가 있는 dev 폴더), PORT(서버 포트), AGENT(probe.jar 를 붙일 때의 -javaagent)
C=${RLK_CLIENT:-$HOME/dev_client}; M=$C/mc; G=$C/game; D=:${RLK_DISPLAY:-77}; J=$(ls -d ${RLK_DEV:?RLK_DEV}/jdk/jdk-25*)/bin; H=$(cd "$(dirname "$0")" && pwd)
cp_() { python3 -I -c "import json;print(':'.join('$M/libraries/'+p for p in json.load(open('$M/libs.json'))['libs'])+':$M/client.jar')"; }
case $1 in
start) W=${2:-1280}; T=${3:-720}; mkdir -p $C/natives/{java,jna,lwjgl,netty} $C/run
  { [ -f $C/run/xvfb.pid ] && kill -0 $(cat $C/run/xvfb.pid) 2>/dev/null; } || { Xvfb $D -screen 0 ${W}x${T}x24 +extension XTEST -noreset > $C/run/xvfb.log 2>&1 & echo $! > $C/run/xvfb.pid; sleep 1; }
  X=$(python3 -I -c "import json;j=json.load(open('$M/libs.json'));print(j['version'],j['index'])"); set -- $X; I=/usr/share/vulkan/icd.d/lvp_icd.json; CP=$(cp_); cd $G
  # 로그인 서버를 부르지 않게 막는다(가짜 토큰). OpenGL 은 가상 화면에서 창을 못 만들어 Vulkan(lavapipe)으로 넘어간다
  DISPLAY=$D XDG_RUNTIME_DIR=$C/run VK_ICD_FILENAMES=$I VK_DRIVER_FILES=$I SDL_AUDIODRIVER=dummy ALSOFT_DRIVERS=null nice -n 5 $J/java $AGENT -Xms1G -Xmx3G -XX:StackShadowPages=32 \
   --enable-native-access=ALL-UNNAMED --add-exports java.base/jdk.internal.misc=ALL-UNNAMED -Djava.library.path=$C/natives/java -Djna.tmpdir=$C/natives/jna \
   -Dorg.lwjgl.system.SharedLibraryExtractPath=$C/natives/lwjgl -Dio.netty.native.workdir=$C/natives/netty -Dminecraft.api.env=custom -Dminecraft.api.session.host=http://127.0.0.1:9 \
   -Dminecraft.api.services.host=http://127.0.0.1:9 -Dminecraft.api.profiles.host=http://127.0.0.1:9 -cp "$CP" net.minecraft.client.main.Main --username Bot --version $1 --gameDir $G \
   --assetsDir $M/assets --assetIndex $2 --uuid bb19ef2f2f9539a88badbda3ed373847 --accessToken 0 --versionType release --width $W --height $T \
   ${PORT:+--quickPlayMultiplayer localhost:$PORT} > $C/run/client.log 2>&1 &
  echo $! > $C/run/client.pid; echo "client pid $!" ;;
stop) for f in client xvfb; do [ -f $C/run/$f.pid ] && kill $(cat $C/run/$f.pid) 2>/dev/null; rm -f $C/run/$f.pid; done; echo stopped ;;
shot) DISPLAY=$D import -window root "$2" ;;
probe) mkdir -p $C/probe; $J/javac -cp "$(cp_)" -d $C/probe/out $H/Probe.java && printf 'Premain-Class: Probe\n' > $C/probe/man.txt && $J/jar cfm $C/probe/probe.jar $C/probe/man.txt -C $C/probe/out . && ls -la $C/probe/probe.jar ;;
esac
