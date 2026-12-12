# tools/dev/prof — measuring the datapack on a real 26.3 server (round Z)

Nobody can run the game client here, but the dedicated server can be made to carry a player: `bot.py` is a headless protocol-777
client (offline mode, no compression) that logs in, answers keep-alives and teleports, and plays a script of inputs (move keys,
look, attack, use, chat commands, console commands). With a player on it the server runs the whole pack, so its real tick time,
a Java flight recording and a full command trace of one tick can be taken per scenario.

Setup (once per container, after README 0-8 "loadcheck 서버 준비"; `DEV` = that folder, `export RLK_DEV=$DEV`):

```bash
mkdir -p $DEV/mcprof && cd $DEV/mcprof && cp -a $DEV/mcsrv/libraries $DEV/mcsrv/versions $DEV/mcsrv/eula.txt $DEV/mcsrv/server.properties .
sed -i 's/^online-mode=.*/online-mode=false/; s/^network-compression-threshold=.*/network-compression-threshold=-1/; s/^enforce-secure-profile=.*/enforce-secure-profile=false/; s/^spawn-protection=.*/spawn-protection=0/; s/^pause-when-empty-seconds=.*/pause-when-empty-seconds=-1/; s/^max-tick-time=.*/max-tick-time=-1/' server.properties
echo '[{"uuid":"bb19ef2f-2f95-39a8-8bad-bda3ed373847","name":"Bot","level":4,"bypassesPlayerLimit":false}]' > ops.json   # the offline uuid of "Bot"
```

Use (from the datapack root; the server takes the same lock as loadcheck — `$DEV/mcsrv/.lock` — so keep a session to a few
minutes, other agents' loadchecks queue behind it; `PROF_MAX` seconds is the hard stop, default 900):

```bash
PROF_MAX=600 bash tools/dev/prof/srv.sh start .            # copies the pack into mcprof/world/datapacks/roguelike, waits for "Done ("
python3 tools/dev/prof/bot.py 25565 Bot tools/dev/prof/s_fight.txt /tmp/st.json   # one session = one script (rejoining resets the pack's state)
grep -E "SEC |Average|Percentiles|Test passed" $RLK_DEV/mcprof/run.log               # tick query per section
python3 tools/dev/prof/trace.py $(ls -t $RLK_DEV/mcprof/debug/debug-trace-* | head -1)   # the last traced tick: commands by kind / function
python3 tools/dev/prof/agg.py fight8.jfr                    # where the Server thread's samples go (jf.sh start|dump <name>)
bash tools/dev/prof/srv.sh stop
```

- `srv.sh start <pack> | cmd <console command> | log [n] | pid | stop`; a fresh world is made when `mcprof/world` is missing.
- Bot script lines: see the docstring of `bot.py` (`wait`, `input`, `look`, `turn`, `attack`, `use`, `cmd` = chat command as the
  op player, `con` = server console, `sh` = shell, `mark`). `con debug function rlk:tick` writes a full trace of one extra run
  of the tick function (every command that ran, nested) to `mcprof/debug/`.
- `tick query` reports the last 100 server ticks: wait at least 110 ticks in a section before asking; when ticks are longer
  than 50 ms the window reaches back further in wall time.
- Mobs for a fight without a run: `con execute as Bot at @s run function rlk:cm/test {t:"sw"}` (5 blocks ahead). A run needs
  `cmd function rlk:room/setup`, 160 ticks, `use 2 1` (the blank map), then `cmd function rlk:run/start`; the node map after
  that is not scripted yet.
- `mkbench.py` writes a second pack of K-copies-of-one-command functions and `s_bench.txt`: unit costs (µs per command).
- Packet formats were read from the 26.3 server jar with `javap` (accept_teleportation carries the position in 26.3; attack
  is its own packet). `st.json` counts clientbound packets by id per `mark` section (ids: `--reports` → `packets.json`).
