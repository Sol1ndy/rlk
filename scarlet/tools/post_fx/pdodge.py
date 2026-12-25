"""퍼펙트 닷지의 화면 효과: 한 프레임에 어두운 잿빛이 된 세계에서 진홍으로 물든 플레이어만 떠오르고, 그 몸에서 붉은 안개가 갈래갈래 흘러나온다(실제 틱 0~17).

몸을 아는 법: 진홍으로 물든 몸과 칼은 화면의 알파에 26/255 를, 그 둘레의 조각과 불티는 13/255 를 남긴다(tools/scarlet_item.fsh). 다른 것은 1 이거나 무늬의 알파
(128/255 이상)이고, 하늘은 깊이가 0 이다. 빛의 카드가 몸 앞을 지나면 그 자리의 알파가 올라가므로, 그만큼만 몸이다.
같은 효과가 둘(pdodge · pdodge2)인 까닭: 효과가 걸려 있는 동안 다시 퍼펙트 닷지를 하면 처음부터 다시 가야 하는데, 한 틱 안에 뺐다 건 효과는 이어서 간다.
둘을 번갈아 걸면 그 틱의 프레임부터 새 시계로 그려지고, 맨 화면이 비치는 프레임이 없다(거는 곳: view/post/pdodge).
"""


def marks():
    return '''// the marks in the picture's alpha (tools/scarlet_item.fsh), nearer than 14 blocks: how much of this texel is she, and is it a shred, spark or thread about her
float rlk_her(float a, float depth) { return depth > 0.0035 && a > 0.075 && a < 0.5 ? min((1.0 - a) / 0.89, 1.0) : 0.0; }
float rlk_bits(float a, float depth) { return depth > 0.0035 && a > 0.03 && a <= 0.075 ? 1.0 : 0.0; }
// a colour as a grey: a strong colour counts for more than its luminance, or the red field and the blue night would both be black
float rlk_grey(vec3 c) { return mix(rlk_luma(c), max(c.r, max(c.g, c.b)), 0.32); }

'''


HALF = (960, 540)
PRE = [
    dict(frag='pdodge_at', out='pd_at', size=(2, 1), common=True),
    dict(frag='pdodge_seen', out='pd_seen_new', size=HALF, more={'Old': 'pd_seen', 'At': 'pd_at'}, keep='pd_seen', common=True),
    dict(frag='pdodge_haze', out='pd_haze', size=HALF, more={'At': 'pd_at', 'Seen': 'pd_seen_new'}, common=True),
]
_fx = dict(src='pdodge', depth=True, clock=40, catch=8, head=marks, pre=PRE, more={'At': 'pd_at', 'Haze': 'pd_haze'})
EFFECTS = {
    'pdodge': dict(_fx, note='퍼펙트 닷지: 잿빛 세계와 붉은 안개(17틱에 다 걷힌다)'),
    'pdodge2': dict(_fx, note='같은 것: 앞의 것이 걸려 있을 때 번갈아 건다'),
}
