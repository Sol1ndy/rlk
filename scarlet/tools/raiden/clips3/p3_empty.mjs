// p3_empty: her sword and her empty hands by turns. A black hand that opens beside her is the whole signal; as long as it stands there the sword rests low, and while the sword strikes both black hands lie on the disc
export default ({cut, palm, give, home}) => ({
  p3_empty: {
    feet: [['r', 0, 6.5, [-.30, -.20, -16]], ['l', 10, 15, [.22, .22, 4], {lift: .10}], ['r', 21, 28, [-.26, .12, -6], {lift: .10}], ['l', 34, 40.5, [.30, -.04, 12], {lift: .10}], ['l', 46, 53.5, [.22, .24, 4], {lift: .12}], ['r', 62, 68, 'rest'], ['l', 66, 72, 'rest']],
    keys: [
      give(4), cut('h1', 'high', {past: [{at: [0, 1.42, .74], dir: [78, -11]}], on: {at: [.30, 1.18, .42], dir: [122, -12], by: 'h1+6'}}),
      // it has run out to her left: her left hand takes it there and lets it hang behind her, its point low over the water, while the black hand comes. Her empty hands stay near her: a hand that is stretched out is the signal
      [18, {in: [['r', -.60, undefined, {slide: [16.5, 19]}]]}], [21, {in: [['r', -.60], ['l', 0]]}], [22.5, {in: [['l', 0]]}], [26, {at: [.58, .95, .05], dir: [146, -12]}, {lead: 0, until: 30, drift: .05}],
      palm('h2', 'a3'), [23, {r: [-.42, -.12, .48]}], [30, {r: [-.84, -.22, -.08], disc_off: [0, 0, .12]}, {snap: true}], [37, {disc_off: [0, 0, 0]}],
      // it comes back the way it went, in her right hand
      [32, {at: [.50, 1.12, .52], dir: [134, -8]}, {lead: 0}], [34, {in: [['r', 0], ['l', .35, undefined, {slide: [30, 33]}]]}], cut('h3', 'side', {from: 'left', up: 7.5, take: 36}),
      // and there it stays, low and still at her right, while the other black hand comes from that side
      palm('h4', 'a2'), [52, {at: [-.80, .88, -.28], dir: [-80, -4]}, {lead: 0}], [56, {at: [-.78, .88, -.10], dir: [-70, -4]}, {lead: 0}], [60, {at: [-.74, .90, .02], dir: [-62, -3]}, {lead: 0}], [48, {l: [.42, -.10, .50]}], [56, {l: [.82, -.22, -.04]}], [60, {l: [.72, -.28, .16]}],
      home('end', 12),
    ],
  },
});
