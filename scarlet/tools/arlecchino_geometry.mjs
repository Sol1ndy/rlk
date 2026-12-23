// 홍련의 몸이 쓰는 상자(scarlet_geometry.mjs): tools/build_player_rig.mjs 의 bodyModels() 와 같은 아바타의 상자다. 팔은 3픽셀(slim).
// 파일 이름은 이 상자를 처음 베껴 온 옛 리그의 것이다.
//
// Model frame (item_display, display context none): the joint pivot is model [8, 8, 8]; the client turns the model 180
// degrees about Y and the rig writes z-mirrored transforms, so in the rig's authoring frame (+X her left, +Y up, -Z forward)
// a model point (x, y, z) px sits at ((8 - x), (y - 8), (z - 8)) / 16: model -X is authored +X.
export const P1_SPECS = {
  head: {from: [4, 8, 4], to: [12, 16, 12], uv: [0, 0, 8, 8, 8], over: [32, 0, 8, 8, 8], start: 0, end: 8, inflate: .5},
  body: {from: [4, -4, 6], to: [12, 8, 10], uv: [16, 16, 8, 12, 4], over: [16, 32, 8, 12, 4], start: 0, end: 12, inflate: .25},
  right_arm: {from: [6.5, 4, 6], to: [9.5, 10, 10], uv: [40, 16, 3, 12, 4], over: [40, 32, 3, 12, 4], start: 0, end: 6, inflate: .25},
  right_forearm: {from: [6.5, 2, 6], to: [9.5, 8, 10], uv: [40, 16, 3, 12, 4], over: [40, 32, 3, 12, 4], start: 6, end: 12, inflate: .25},
  left_arm: {from: [6.5, 4, 6], to: [9.5, 10, 10], uv: [32, 48, 3, 12, 4], over: [48, 48, 3, 12, 4], start: 0, end: 6, inflate: .25},
  left_forearm: {from: [6.5, 2, 6], to: [9.5, 8, 10], uv: [32, 48, 3, 12, 4], over: [48, 48, 3, 12, 4], start: 6, end: 12, inflate: .25},
  right_leg: {from: [6, 2, 6], to: [10, 8, 10], uv: [0, 16, 4, 12, 4], over: [0, 32, 4, 12, 4], start: 0, end: 6, inflate: .25},
  right_shin: {from: [6, 2, 6], to: [10, 8, 10], uv: [0, 16, 4, 12, 4], over: [0, 32, 4, 12, 4], start: 6, end: 12, inflate: .25},
  left_leg: {from: [6, 2, 6], to: [10, 8, 10], uv: [16, 48, 4, 12, 4], over: [0, 48, 4, 12, 4], start: 0, end: 6, inflate: .25},
  left_shin: {from: [6, 2, 6], to: [10, 8, 10], uv: [16, 48, 4, 12, 4], over: [0, 48, 4, 12, 4], start: 6, end: 12, inflate: .25},
};

// tools/build_player_rig.mjs skinFaces / skinBox, copied (the avatar's UV layout: u, v, w, h, d of a skin box, rows
// start..end of its height)
function skinFaces(u, v, w, h, d, start = 0, end = h) {
  const face = (a, b, c, e) => ({uv: [a / 4, b / 4, c / 4, e / 4], texture: '#skin'});
  return {east: face(u, v + d + start, u + d, v + d + end), north: face(u + d, v + d + start, u + d + w, v + d + end), west: face(u + d + w, v + d + start, u + 2 * d + w, v + d + end),
    south: face(u + 2 * d + w, v + d + start, u + 2 * d + 2 * w, v + d + end), up: face(u + d, v, u + d + w, v + d), down: face(u + d + w, v + d, u + d + 2 * w, v)};
}
const skinBox = (from, to, uv, start, end, inflate = 0) => ({from: from.map(x => x - inflate), to: to.map(x => x + inflate), faces: skinFaces(...uv, start, end)});
export const bodyElements = s => [skinBox(s.from, s.to, s.uv, s.start, s.end), skinBox(s.from, s.to, s.over, s.start, s.end, s.inflate)];
