"""The event logic of 홍련 (Scarlet) after the clear: ev/{roll,apply,reset} and the FN-b reward hook F:boss/scarlet/reward
(PLAN §7.3, §7.1.4; OWNER: S3).

scarlet/ pack (the split from roguelike/): there are no items, buffs, levels or chat records any more. The coda keeps its two
branches as pictures only (item = she throws her sword to the player, buff = the moonlight orb); nothing is granted.
- ev/roll (death_start; the hook when the ending never reached it): #hrEv hr 1 item / 2 buff (the picture), #hrEvDone 0.
  Order: the test override storage rlk:hr ev.force "item" | "buff" (tests 91 / 92) -> `random value 1..1000` <=
  api.EVENT['item_pm'] (a literal: regenerate to change) -> item, else buff.
- ev/apply (seq/event at E56 through api.ev_apply(), or the hook for a cut coda): the grant hook, once per kill
  (#hrEvDone). roguelike/ gave the item / the buff here; this pack grants nothing.
- reward (FN-b; @s = the player, not positioned; once per kill after the clear title, before F:flow/on_clear): a missing
  roll / grant (a /reload while dying), then ev/reset (#hrEv* 0, ev.force removed).
The scores api.EV_FP live in objective hr and are never touched by the module cleanup; spawn and uninstall clear them.
"""
from . import api
from . import s3lib as S
from .s3lib import sset, fn

OBJ = api.OBJ


def build(W):
    w = W.w
    pm = int(api.EVENT['item_pm'])
    assert 0 <= pm <= 1000
    w('ev/roll', [
        '# The coda branch roll (PLAN §7.3.1; death_start, or the reward hook when the ending never reached it): #hrEv 1 item /',
        '# 2 buff - which gift she shows in the coda (a picture only: nothing is granted in this pack).',
        sset('#hrEv', 0), sset('#hrEvDone', 0), sset('#hrEvDrop', 0),
        f'execute if data storage {api.STORAGE} {{ev:{{force:"item"}}}} run return run {sset("#hrEv", api.EV_BRANCH["item"])}',
        f'execute if data storage {api.STORAGE} {{ev:{{force:"buff"}}}} run return run {sset("#hrEv", api.EV_BRANCH["buff"])}',
        f'execute store result score #t {OBJ} run random value 1..1000',
        f'execute if score #t {OBJ} matches ..{pm} run return run {sset("#hrEv", api.EV_BRANCH["item"])}',
        sset('#hrEv', api.EV_BRANCH['buff'])])
    w('ev/apply', [
        '# The grant hook (seq/event at E56, or the reward hook for a cut coda; @s any): once per kill. roguelike/ gave the item /',
        '# the buff here; the scarlet/ pack grants nothing (no items, no buffs).',
        f'execute if score #hrEvDone {OBJ} matches 1 run return 0',
        f'execute unless score #hrEv {OBJ} matches 1..2 run {fn("ev/roll")}',
        sset('#hrEvDone', 1)])
    w('ev/reset', ['# The event state gone (the end of the reward hook): #hrEv / #hrEvDone / #hrEvDrop 0, the test override removed.']
      + [sset(k, 0) for k in api.EV_FP] + [f'data remove storage {api.STORAGE} {api.EV_FORCE}'])
    w(api.REWARD_HOOK, [
        '# FN-b reward hook (mboss/sp/reward: @s = the player, not positioned; once per kill after the clear title, before',
        '# F:flow/on_clear; no fight tick any more): the roll / the grant hook the coda did not reach (a /reload while dying), the',
        '# reset. Nothing is given (no items, buffs or levels in this pack).',
        f'execute unless score #hrEv {OBJ} matches 1..2 run {fn("ev/roll")}',
        f'execute unless score #hrEvDone {OBJ} matches 1 run {fn("ev/apply")}',
        fn('ev/reset')])


SERVICES = [api.Service('ev', api.EV_CLIPS, build)]
