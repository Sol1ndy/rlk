# tools/dev/prof — measuring the datapack on a real 26.3 server (round Z)

A server has to carry a player before it runs the whole pack. The real client runs here too (`../client/`), but slowly; for load and logic use this: `bot.py` is a headless protocol-777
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
python3 tools/dev/prof/bot.py 25565 Bot tools/dev/prof/s_scarlet.txt /tmp/st.json  # one session = one script (rejoining resets the pack's state)
grep -E "SEC |Average|Percentiles|Test passed" $RLK_DEV/mcprof/run.log               # tick query per section
python3 tools/dev/prof/trace.py $(ls -t $RLK_DEV/mcprof/debug/debug-trace-* | head -1)   # the last traced tick: commands by kind / function
python3 tools/dev/prof/agg.py fight8.jfr                    # where the Server thread's samples go (jf.sh start|dump <name>)
bash tools/dev/prof/srv.sh stop
```

- `srv.sh start <pack> | cmd <console command> | log [n] | pid | stop`; a fresh world is made when `mcprof/world` is missing.
- Bot script lines: see the docstring of `bot.py` (`wait`, `input`, `look`, `turn`, `attack`, `use`, `cmd` = chat command as the
  op player, `con` = server console, `sh` = shell, `mark`, `until <ticks> <execute condition>` = wait until the server says the
  condition holds, e.g. `until 2400 if score #fieldBuilt field matches 1`). `con debug function rlk:tick` writes a full trace of one
  extra run of the tick function (every command that ran, nested) to `mcprof/debug/`. The bot answers a vanilla death at once with
  the respawn request, as a client does under the pack's gamerule `immediate_respawn` (prints `DIED` / `RESPAWN`); `BOT_TEXT=1`
  also prints the titles, subtitles and chat lines it receives.
- `tick query` reports the last 100 server ticks: wait at least 110 ticks in a section before asking; when ticks are longer
  than 50 ms the window reaches back further in wall time.
- scarlet/ pack scripts (gate 6, `scarlet/README.md` 7절): `s_scarlet.txt` (join, the 홍련 test fight with CS0 skipped by the jump key, a timed
  fight section, `boss/test/kill` through the ending to `flow/on_clear`, then a second start and a vanilla death in it) and
  `s_scarlet_death.txt` (a death in the fight, the death room, 「돌아가기」, `/reload`). Pack copy: `bash tools/dev/prof/flow_copy.sh . <copy> 2680`
  (the flow markers and ten times the HP: the bot never parries or dodges). Fresh or built world: both scripts first wait for the map
  (`until … #fieldBuilt field 1`; the engine refuses a fight while the map is being built). The fight starts with
  `con function rlk:boss/test/special {id:"scarlet"}`. Pass: no error in the log, and after each death (「돌아가기」, the vanilla
  respawn, `/reload`) `dthP 0` (no value at all after a vanilla death on a fresh world) · `dead 0` · `curHealth` = `maxHealth` ·
  `Count: 1` avatar · the fight folded. There are no custom mobs,
  rooms or runs in this pack (roguelike/'s s_fight / s_zone / s_zrun scripts and the zone benches were removed).
- scarlet/ flow walkthrough (the game flow of `flow/**`, `scarlet/README.md` 11절): `bash tools/dev/prof/flow_copy.sh . <copy>`
  makes a copy whose flow steps print `say FLOW <function>` and whose helper tick parries / dodges (`player/def/key_dodge`) on the strike of a road enemy
  (flags `#ftPar` · `#ftDg fl`). Then, with `rm -rf $RLK_DEV/mcprof/world` first, one server session per script on the same world:
  `s_flow_a.txt` (fresh world: the build wait with a refused test start, the spawn, zones 1-4, the enemies' told strikes, parry ·
  dodge, a zone death), `s_flow_b.txt` (the arena entry, a death in the fight, re-entry, `boss/test/kill` to the clear event, the
  two retry triggers), `s_flow_c.txt` (the test commands, a rebuild, `/reload`), `s_flow_d.txt` (vanilla deaths in a zone and in the
  fight, the raw `rlk:field/build/start` in a zone fight and in the fight). Each fits in `PROF_MAX=360`. The log must show no error
  and no `Serialization errors`. A new world begins with the settings and the opening: the scripts go past them with `rlk:flow/test/story {s:4}`
  (`s_flow_b.txt` past 라이덴's fight with `rlk:flow/test/arena`). `s_flow_a.txt` touches no movement key until 100 ticks after the map is built and then walks: on
  the first join of a fresh world the avatar once could not walk at all (12-22b; what an older note here called "the bot's
  walking is unreliable right after a teleport"). The zone steps go to each zone's entry with `rlk:flow/go` only to save time.
- `swapf` (the F key) sends player_action 7 = SWAP_ITEM_WITH_OFFHAND: 26.3 added CHANGE_DESTROY_DIRECTION at 1, so the
  old 6 was RELEASE_USE_ITEM and swapped nothing.
- `mkbench.py` writes a second pack of K-copies-of-one-command functions and `s_bench.txt`: unit costs (µs per command).
- Packet formats were read from the 26.3 server jar with `javap` (accept_teleportation carries the position in 26.3; attack
  is its own packet). `st.json` counts clientbound packets by id per `mark` section (ids: `--reports` → `packets.json`).
