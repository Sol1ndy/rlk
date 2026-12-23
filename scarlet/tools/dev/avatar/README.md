# tools/dev/avatar — seeing the avatar without a client

The server sends a headless client everything a real one draws from (the real client itself, slower and without numbers: `../client/`). `record.py` plays a short
script on a real 26.3 server and keeps every packet; `replay.py` plays the packets back the way the 26.3 client does (display
interpolation, riders, the stepped movement of living entities) and draws what the player would see, frame by frame.

```bash
export RLK_DEV=/home/user/dev                                   # the dev folder (README 0-8; server set up as in tools/dev/prof/README.md)
python3 tools/dev/avatar/record.py . /tmp/a.pkl                 # stand, combo, run, dodge, turn, stop, perfect parry, perfect dodge, jump (the first run also builds the map: a minute)
python3 tools/dev/avatar/replay.py /tmp/a.pkl --marks           # which tick each part starts on
python3 tools/dev/avatar/replay.py /tmp/a.pkl /tmp/combo.jpg 902 925 --rp <resource pack folder> --cols 8
python3 tools/dev/avatar/replay.py /tmp/a.pkl /tmp/combo.gif 902 940 --rp <resource pack folder> --sub 2 --caption "4타 콤보"
python3 tools/dev/avatar/replay.py /tmp/a.pkl --path 960 990    # the server's position of the body, the position shown, how far behind
```

- The label of a picture is `t<game time>  clip <CLIPS id>:<tick>` (`tools/build_player_runtime.mjs`). Clip 0 is the gait.
- `--path` is the test of the movement code: `behind` must stay near 0 while the avatar walks, turns, stops, dodges and steps in. The
  reasons it can grow are in `tools/dev/plan/split/avatar.md` section 3.
- Python with numpy and Pillow. The resource pack is the unpacked release zip (12-23 or later; not in git, see `README.md` 6 of the pack).
- Numbers of protocol 777 (26.3) are constants at the top of `replay.py`: another game version needs new ones.
