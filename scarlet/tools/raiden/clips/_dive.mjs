// flash 와 cast 가 함께 쓰는 것: 순간이동으로 나타나 오른어깨 위에서 온몸으로 내리 베는 한 타, 그리고 날의 방향을 적는 두 함수.
const D = Math.PI / 180, s = x => Math.sin(x * D), c = x => Math.cos(x * D);
// roll(yaw, pitch, a): 창이 [yaw, pitch] 를 가리킬 때 날이 선 쪽의 방향. a 0 = 가리키는 쪽에서 보아 왼쪽, 90 = 위, 180 = 오른쪽, -90 = 아래
export const roll = (y, p, a) => [c(a) * c(y) - s(a) * s(y) * s(p), s(a) * c(p), -c(a) * s(y) - s(a) * c(y) * s(p)];
// to(틱, yaw, pitch, a): 창만 적는 키. 앞당기지 않고 그 틱에 둔다
export const to = (t, y, p, a, ch = {}, o = {}) => [t, {dir: [y, p], ...(a === undefined ? {} : {edge: typeof a === 'number' ? roll(y, p, a) : a}), ...ch}, {lead: 0, ...o}];
// dive(h, guard): 틱 h 에 위에서 내리 베는 토막. h-12 에 나타나고 별은 h-7, 클립은 h+12 에 끝난다. 나타날 때 날은 이미 올라가는 중이다.
// line: 카메라의 줄 위에 나타날 때(cast). 감는 동안 오른쪽으로 비켜 서서 얼굴과 어깨가 아바타 옆으로 보이고, 날의 넓은 면이 플레이어를 본다. 뒷발을 끌어 모으며 줄 안으로 들어와 벤다. 닿는 틱의 자세는 둘이 같다.
export const dive = (h, guard, line) => {
  const E = line ? [.92, -.2, .35] : 'fwd', UP = {low: .18, w: .60, hip: [-26, 4, -2], chest: [-14, 4, -4], at: [-.15, .13, .44], dir: [-52, 55], edge: E, r: -.83, l: -1.24}, still = {lead: 0};
  return {
    from: {...UP, foot_l: line ? [-.17, .24, 4] : [.17, .24, 4], foot_r: line ? [-.52, -.28, -46] : [-.19, -.28, -46]},
    feet: [...line ? [['r', h - 11, h - 6, [-.56, -.34, -40], {lift: .06}], ['r', h - 4.6, h - 2.8, [-.19, -.32, -36], {lift: .04}], ['l', h - 2.8, h - 1, [.17, .46, 6], {lift: .08}]] : [['r', h - 11, h - 6, [-.19, -.32, -36], {lift: .06}], ['l', h - 5, h - 1, [.17, .46, 6], {lift: .09}]], ['l', h + 6, h + 11, 'guard', {lift: .06}], ['r', h + 5, h + 10, 'guard', {lift: .06}]],
    keys: [
      [h - 14, UP, still],
      [h - 7.2, {low: .06, hip: [-30, -1, -4], chest: [-16, -3, -6], w: .70, at: [-.23, .37, .25], dir: [-122, 77], edge: E, r: -.88, l: -1.30}, still],
      [h - 3.2, {low: .08, hip: [-32, -2, -4], chest: [-20, -4, -6], w: .72, dir: [-130, 72], edge: E}, still], [h - 3.6, {at: [-.24, .37, .23]}, still], [h - 1.8, {at: [-.25, .20, .41]}, still],
      ...line ? [[h - 5.2, {off: [0, 0]}, still], [h - 4, {off: [-.11, -.09]}, still], [h - 3, {off: [-.27, -.07]}, still], [h - 2, {off: [-.18, .05]}, still], [h - 1, {off: [-.10, 0]}, still], [h, {off: [0, 0]}, still]] : [],
      [h - 2, {hip: [-8, 2, -2], chest: [-6, 0, -2]}, still], [h - .8, {hip: [9, 6, 1], w: .44, low: .16}, still], [h - .4, {chest: [24, 7, 3]}, still],
      [h, {at: [-.14, -.10, .56], dir: [-4, 1], edge: [.1, -1, 0], r: -1.06, l: -1.44}, {lead: 0, snap: 'dir'}],
      [h + 2.5, {low: .20, hip: [15, 7, 2], chest: [32, 8, 5], at: [-.10, -.08, .55], dir: [22, -20], edge: 'down', r: -1.12, l: -1.48}, still],
      [h + 4.6, {hip: [11, 5, 2], chest: [23, 6, 3], at: [-.10, -.02, .56], dir: [25, -9], edge: 'down', r: -1.14, l: -1.48}, still],
      [h + 6.2, {hip: [2, 5, 2], chest: [12, 5, 1], dir: [20, 18]}, still],
      [h + 7.7, {low: .13, hip: [-8, 4, 1], chest: [1, 4, 0], at: [-.07, .05, .55], dir: [6, 50], r: -.98, l: -1.34}, still],
      [h + 9.5, {hip: [-22, 3, 0], chest: [-10, 3, -2], at: [-.08, .04, .45], dir: [-70, 77], r: -.58, l: -.96}, still],
      guard(h + 11.3, {}, still),
    ],
  };
};
