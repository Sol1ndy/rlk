# Round Y, lane YC (cutscenes: the purple shape, the approaches) — progress

Branch `wip/y-cam` (from `origin/wip/y` 9d1447fb8), worktree `<S>/cb/wt_yc`, pack copy `<S>/rp_yc` (from `<S>/rp_rel5`, the 11-16
release pack); `<S>` = the scratchpad of `y_brief.md`. Contract: `y_brief.md` §2 "YC" 1-2, §3. Scratch `<S>/cb/yc/`
(`mksim.sh` = a fresh copy of `tools/dev/sim` with the paths rewritten -> `sim/`; `dbg.sh <her clips> <actor clips> <dir>` = debug
frames; `shots.sh <seq> <ticks> <out.jpg>` = a sheet through the built cameras at FOV 90; `tools/` = `stbz.py` (a port of
stb_image's inflate), `geo.py`, `dump_real.py`, `leftovers.py` (the whole fight with a watch on every held tick); `out/`).

## Steps
- [x] 1a the purple shape: evidence (screenshots measured, the client's render path, the pack against the jar, the fight in the
      simulator with a watch on every held tick)
- [x] 1b the hold no longer relies on the pack: both living bodies shrunk and unlit, the fight's furniture out of view
      (`mboss/cam/veil*`), her rig's looks and the trail cards at a locked start; test_cam `veil`, test_seq R15
- [ ] 2 the approaches: the table (ticks, distance, peak speed), the rebuild, sheets
- [ ] gates, docs, push
