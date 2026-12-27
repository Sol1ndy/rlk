// p3_idle: she stands and breathes. One breath in 56 ticks: the chest goes first, then the head, the hands and the sword, the disc last; her weight goes over to the other foot and back with it. Nothing goes further than two hundredths of a block,
// the point of the sword three. At tick 0 every channel is at rest, so that every other clip can begin and end there
export default ({REST, add, angles, way}) => {
  const l = [.463, -.522, .104], r = [-.465, -.498, .150], tip = angles(REST.dir), lean = (y, p) => way(tip[0] + y, tip[1] + p), at = d => add(REST.at, d);
  const row = (k, a, up, b, down) => [[0, {[k]: REST[k]}], [a, {[k]: up}], [b, {[k]: down}]].map(q => [...q, {lead: 0}]);
  return {p3_idle: {keys: [
    ...row('chest', 13, [.5, .3, .15], 40, [-.5, 2.6, -.15]), ...row('hip', 17, [.5, 1, .25], 45, [-.5, 1, -.25]), ...row('w', 16, .525, 44, .475), ...row('low', 13, -.027, 41, .012),
    ...row('nod', 19, [-.8, -.9, .2], 47, [.8, .8, -.2]), ...row('at', 17, at([.004, .010, 0]), 45, at([-.004, -.010, .002])), ...row('dir', 20, lean(3, .22), 48, lean(-3, -.22)), ...row('disc_off', 18, [0, .009, 0], 46, [0, -.009, 0]),
    [0, {l, r}], [18, {l: add(l, [.010, .008, .006]), r: add(r, [-.010, .008, .008])}], [46, {l: add(l, [-.006, -.006, -.004]), r: add(r, [.006, -.006, -.006])}],
  ]}};
};
