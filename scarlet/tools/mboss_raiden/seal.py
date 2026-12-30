"""체력 35 %: 봉인이 풀리는 장면 j(#ph 8)와, 그 끝에서 바로 이어지는 한 번(패턴 44, p3_seal). 장면은 이야기의 것이고(story/scene_j.py), 끝나면 flow/op/done_j 가 seal/begin 을 부른다.

장면은 홍련이 검기를 칼로 받치고 있는 그림에서 끝난다. 그 검기(태그 rlk_rd_wv)와 그녀의 몸(표식 rlk_st_hr)을 그대로 이어받는다: 다시 세우면 한 틱 비어 보인다. 검기는 조금씩 밀고 들어오다가 타격의 틱에 뚫고 나온다.
제때 막으면(#res 2..3) 둘이 함께 가른다: 라이덴이 휘청하고 긴 빈틈이 온다. 너무 일찍 막았거나 맞았거나 피했으면 검기가 지나가고, 조금 뒤에 그녀가 혼자 가른다. 한 번뿐이고 스킬도 그로기도 끊지 못한다.
"""
from . import ally, api, api3, p1, p3
from .lib import (OBJ, CY, L, AVATAR, BAL_HID, CLIPS, NEW_DIST, PB, PLAYER, PROTECT, REST_NEW, sset, fn, iff, num, rig3, in_scene, music_from, to_scene)
from .p3 import FLYER, SEAL, WAVE

V, HOLD = api3.WAVE3['seal'], 2.9            # 장면이 남긴 검기는 플레이어 앞 이만큼에 있다
PRESS = (6, 13, 19, 24)                      # 검기가 한 번씩 밀고 들어오는 틱: 다 하면 V['hold'] 칸 앞이다
GIVE = 0.05                                  # 그 가운데 클립 al_seal 이 스스로 물러나는 몫. 나머지는 그녀의 표식이 함께 밀린다
LUNGE, THROUGH = 0.4, 0.45                   # 타격의 틱에 튀어나오는 길, 막지 못했을 때 그 뒤로 한 틱에 가는 길(칸)
LATE = 8                                     # 막지 못했으면 그녀는 이만큼 뒤에 혼자 가른다
FAR = 14.0                                   # 장면 없이 시작할 때 라이덴이 서는 거리: 장면이 끝나는 자리와 같다
SIDE = (1.4, 2.1)                            # 그때 그녀가 서는 자리: 플레이어의 오른쪽, 앞
STAR_Y = 2.3                                 # 검기 위에 뜨는 별의 높이


def build(W):
    w = W.w
    from story import api as ST
    w('seal/start', ['# 35 % 에 닿은 뒤의 첫 빈 틱(@s = 몸, ai3/due): 봉인이 풀리는 장면 j 로', *to_scene('j', SEAL, sset('#due', 0))])
    w('seal/scene', ['# 장면 j 가 도는 한 틱(@s = 몸, p3/hook): 장면의 첫 틱까지만 리그를 돌린다(그 뒤로는 장면이 돌린다). 장면이 시작되지 못했거나 멈췄으면 본 것으로 치고 이어 간다', *in_scene(fn('seal/alone')),
                     f'execute if score #stT st matches ..-1 run {rig3("tick")}', *music_from(ST.LAND_J, L.music(1))])
    at = f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated'
    w('seal/alone', ['# 장면 없이(@s = 몸, #ph 8): 장면이 끝난 것과 같은 자리를 만들고 이어 간다', f'execute unless score #ph {OBJ} matches {SEAL} run return 0', f'kill {ally.SCENE}', f'kill {WAVE}', fn('ally/off'),
                     rig3('init'), f'execute at @s run {rig3("spawn")}', '# 카메라가 보는 쪽부터 돌아가며 설 수 있는 곳', f'execute unless function {api.NS}seal/far run function rlk:mboss/mv/face',
                     f'execute at {AVATAR} positioned ~ {CY} ~ facing entity @s feet rotated ~ 0 run {fn("seal/set")}', fn('seal/begin')])
    w('seal/far', ['# 라이덴이 설 자리(@s = 몸) -> 1, 아니면 실패', *[f'{at} ~{a} 0 positioned ^ ^ ^{num(d)} if function rlk:mboss/mv/ok facing entity {AVATAR} feet rotated ~ 0 run return run tp @s ~ ~ ~ ~ ~' for d in (FAR, 9.0) for a in (0, 30, -30, 60, -60, 90, -90, 130, -130, 180)], 'return fail'])
    w('seal/set', ['# 플레이어의 자리에서 라이덴 쪽을 보고: 검기와 홍련', f'execute positioned ^ ^ ^{num(HOLD)} rotated ~180 0 run {fn("fx/p3/wave")}', f'execute positioned ^{num(-SIDE[0])} ^ ^{num(SIDE[1])} run {fn("ally/make")}'])
    w('seal/begin', [
        '# 장면 j 가 끝났다(@s = 몸, flow/op/done_j · seal/alone): 홍련과 검기를 이어받고 이 틱에 그 한 번이 시작된다', f'execute unless score #ph {OBJ} matches {SEAL} run return 0', sset('#ph', p3.FIGHT), sset('#sld', 1), sset('#due', 0), sset('#sq', 10),
        *[sset(k, 0) for k in ('#fs', '#ow', '#last', '#lf', '#rdy', '#opn', '#rec', '#stg', '#kd', '#kdm', '#kdRe', '#skc', '#skd', '#own')], fn('p3/floor'), f'scoreboard players operation @s mhpC > #mbFloor mb', 'scoreboard players set #mbFloorHit mb 0',
        *[f'tag @s remove {t}' for t in (PROTECT, BAL_HID, 'rlk_bal_pend')], f'tag @s add {api.BODY_TAG}', '# 균형은 새로 찬다: 이 한 번이 깎는 세 칸에 그로기가 겹치지 않는다', *[f'scoreboard players set @s {k} {v}' for k, v in (('balMax', api3.PIPS3), ('bal', api3.PIPS3), ('balT', 0), ('balF', 0))],
        'scoreboard players set #mbBalOff mb 0', 'function rlk:bal/ui/draw', 'scoreboard players set #mbBarOff mb 0', f'execute if score #mbMusPh mb matches 0 run {L.music(1)}', NEW_DIST, sset('#mv', REST_NEW),
        f'execute unless entity {ally.AL} run {fn("ally/take")}', sset('#nx', api3.PAT3['seal'].tid), fn('ai3/start'), '# 틱의 밖이다: 방금 튼 클립의 0틱을 바로 보인다', f'execute at @s run {rig3("tick")}', f'execute as {ally.AL} at @s run {fn("ally/live")}'])
    pattern(W)


def pattern(W):
    w, p = W.w, api3.PAT3['seal']
    pb, (h,), (t,), e = PB('p3_seal', W, p, ()), api3.HITS3['seal'], api3.hit_ticks('seal'), CLIPS[p.clip][2]
    go = lambda d: f'execute as {FLYER} at @s run {fn("p3/fly")} {{d:{num(d)}}}'      # noqa: E731
    pb.at(0, fn('p/p3_seal/own'), fn('ally/seal'))
    w('p/p3_seal/own', ['# 서 있는 검기를 이어받는다(@s = 몸): 그 자리에 옮길 표식을 세우고 수명을 늘린다. 없으면(시험) 플레이어 앞에 세운다', f'execute unless entity {WAVE} at {AVATAR} positioned ~ {CY} ~ facing entity @s feet rotated ~ 0 positioned ^ ^ ^{num(HOLD)} rotated ~180 0 run {fn("fx/p3/wave")}',
                        *p3.launch(f'at {WAVE}', ''), f'scoreboard players set {WAVE} {OBJ} {pb.len + 20}',
                        '# 방금 세운 것(시험, 장면을 건너뛴 틱)은 첫 모습에 머물러 있다: 그대로 두면 갈라진 뒤에 다음 모습으로 넘어가며 90틱을 더 산다', f'execute as {WAVE} run data modify entity @s {{}} merge from entity @s data.n'])
    for i, k in enumerate(PRESS):
        pb.at(k, go((HOLD - V['hold']) / len(PRESS)), f'execute as {ally.AL} at @s run {fn("ally/pushed")} {{d:{num((HOLD - V["hold"] - GIVE) / len(PRESS), 4)}}}', f'execute at {FLYER} positioned ~ ~1.3 ~ run {api.snd("zap")}', f'execute at {FLYER} positioned ~ ~1.3 ~ run {api.fx("arc", r=p1.ARC)}')
    w('p/p3_seal/press', ['# 검기에 눌려 발이 무겁다(player/def/slow): 걸어서 검기의 폭을 벗어나 버리면 둘이 함께 가르지 못한다. 닷지는 그대로 나간다', 'scoreboard players set #gdA view 1', 'scoreboard players operation #rootT view = #now cb', 'scoreboard players add #rootT view 2'])
    pb.at(0, fn('p/p3_seal/press'))
    pb.rng(1, t - 1, fn('p/p3_seal/press'))
    pb.at(2, f'execute at {FLYER} run {fn("fx/snd/p3/wave_run")}')
    pb.at(e['s1'], *[f'execute at {FLYER} positioned ^ ^ ^0.4 positioned ~ ~{num(STAR_Y)} ~ run {c}' for c in (api.STAR, api.STAR_SND)])
    side = round(V['half'] * 1000) + 300
    pb.at(t - 1, f'execute as {FLYER} run function rlk:mboss/mv/local', *p1.lay(pb.key, h, where=f'as {FLYER} if score #mbLs mb matches -{side}..{side} if score #mbLf mb matches -1500..5000 at {AVATAR} rotated as @s positioned ~ {CY} ~', kbdir=1), 'function rlk:mboss/opts_reset')
    pb.at(t, go(LUNGE), f'execute at {FLYER} positioned ~ ~1.2 ~ run {api.snd("zap_big")}', f'execute at {FLYER} run {fn("fx/snd/p3/wave_run")}')
    pb.before(t + 1, fn('core/ev'), iff('#res', '1..2', fn(f'p/{pb.key}/met/1')), iff('#res', '2..3', f'return run {fn("p/p3_seal/split")}'), fn('p/p3_seal/late'))
    p1.met(pb, W, 1, 0, True, p3.STRUCK, f'at {AVATAR} rotated as {FLYER} rotated ~180 0 positioned ^ ^1.2 ^{num(p1.MET)}')
    cut = [f'execute at {FLYER} run {fn("fx/snd/p3/wave_split")}', f'execute at {FLYER} run {fn("fx/p3/wave_split")}']
    w('p/p3_seal/split', [
        '# 둘이 함께 갈랐다(@s = 몸, 타격 다음 틱): 검기가 갈라지고 라이덴이 멀리서 휘청한다', *cut, iff('#res', 3, fn(f'p/{pb.key}/met/1')), fn('p3/opn/seal'), f'# 퍼펙트 패링 하나는 스스로 한 칸을 깎는다: 모두 {api3.SEAL3["pips"]}칸', iff('#res', 3, f'function rlk:bal/hit {{n:{api3.SEAL3["pips"] - 1}}}')])
    w('p/p3_seal/late', ['# 막지 못했다(@s = 몸): 검기가 뚫고 지나가고, 그녀는 조금 뒤에 혼자 가른다', f'scoreboard players remove {ally.AL} hrRigT {LATE}'])
    pb.rng(t + 1, t + 3, go(THROUGH))
    pb.at(t + LATE + 1, *cut, f'kill {FLYER}')
    p1.water(pb)
    pb.at(pb.len, f'kill {p3.PAT_M}', fn('p3/end'))
    pb.write()
