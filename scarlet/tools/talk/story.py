"""The spoken lines of the opening: id -> (who, text, ticks on the screen). {p} = the player's name. The text is the user's, letter by letter.
A cutscene (or any function) starts one with `function rlk:view/talk/l/<id>`; when, is the caller's business (the ticks here count from there)."""
WHO = {'hr': '홍련', 'q': '???', 'sg': '라이덴 쇼군', 'me': None}          # None: the player's own name, spelled at run time (view/talk/name/get)
LINES = {
    101: ('me', '윽... 여긴...?', 60),
    102: ('q', '특이한 일이군. 어떻게 들어온 거지?', 90),
    103: ('q', '....', 40),
    104: ('q', '넌, 「예외」구나.', 56),
    105: ('q', '예외는... 영원의 적.', 62),
    106: ('q', '널... 신상에 묻겠다.', 62),
    111: ('q', '휴, 아찔했네... 낭자, 괜찮은가?', 78),
    112: ('q', '아, 다행일세.', 48),
    113: ('hr', '나는 홍련이라고 하네.', 58),
    114: ('me', '... 나는 {p}(이)야.', 84),
    115: ('hr', '{p}(이)라고? 어째 익숙한 이름이구만.', 112),
    116: ('hr', '어쨌든 어딘지도 모를 데 떨어져서 얼떨결에 구해준 사람이 검사라니, 퍽 반갑네.', 164),
    117: ('me', '... 떨어져? 우연이네, 그런데...', 80),
    118: ('hr', '그걸 어떻게 알았냐고? 낭자 머리에 그거, 그 비녀, 보아하니 검이잖나.', 150),
    119: ('hr', '비녀가 검이라니 특이하네만 검은 검이지.', 94),
    120: ('hr', '아무튼, 방금 전의 그 번개를 사용하는 낭자 말일세.', 112),
    121: ('hr', '아무래도 큰 오해가 있는 모양이네만.', 84),
    122: ('hr', '이 길의 끝에서 기다리고 있는 것 같네.', 84),
    123: ('me', '일단 이동해야겠어.', 54),
    124: ('hr', '그러세. 그런데...', 56),
    125: ('hr', '앞에 방해물이 있는 듯 하네.', 66),
    126: ('hr', '잠시 기다리시게. 빨리 처리할 테니.', 80),
    127: ('hr', '윽...? 이건...', 58),
    128: ('me', '홍련! 괜찮아?', 46),
    129: ('hr', '하, 아무래도 방금의 그 낭자가 화가 많이 난 모양일세.', 114),
    130: ('hr', '이래서는 싸울 수 없겠구만. ... 신세를 지게 되었어.', 112),
    131: ('me', '괜찮아. 나한테 맡겨.', 54),
    141: ('hr', '여길세.', 36),
    142: ('me', '아까 그 공간으로 들어가는 문인 건가?', 82),
    143: ('hr', '그런 것 같군.', 44),
    144: ('hr', '... 마음 단단히 먹게.', 62),
    151: ('q', '기다리고 있었다.', 50),
    152: ('sg', '「라이덴 쇼군」의 이름으로...', 76),
    153: ('sg', '「영원」의 적을 베겠다.', 64),
    161: ('hr', '낭자... 분위기가 바뀌고 있네...!', 74),
    162: ('sg', '...', 40),
    163: ('sg', '번개는... 영원히 빛나리...!', 64),
    164: ('hr', '낭자, 조심하게!', 46)}
# {id: ((text, ticks), ...)}: the typing waits so long before that text (what was said until then stands still). Letters come one a tick, blanks do not count.
PAUSE = {
    101: (('여긴', 56),),                             # 60 ticks after 「윽」 began
    102: (('어떻게', 12),),
    106: (('신상', 34),),                             # 38 ticks after 「널」 began
    111: (('낭자', 14),),
    130: (('...', 18), ('신세', 14)),
    161: (('분위기', 10),),
    163: (('영원히', 14),)}
PAGES = {}                      # {id: (page, page, ...)} for a line wider than build_dialogue.WIDEST
KEYS = {}                       # {id: 'space'}: the picture of a key under the line


def hold(i):
    """how many ticks line i is on the screen: the number of its row and its pauses"""
    return LINES[i][2] + sum(n for _text, n in PAUSE.get(i, ()))
