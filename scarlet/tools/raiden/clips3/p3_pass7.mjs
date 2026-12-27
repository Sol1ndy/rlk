// p3_pass7: the row of p3_pass, tighter and two blows longer. Behind her left hand the sword does not go round behind her: her right one catches it low at her side and throws it up again, a3 sends it back, and only then a1 lets it fall.
export default ({cut, give, home, step}) => ({p3_pass7: {
  feet: [['r', 0, 7, [-.30, -.20, -16]], step('h1', 'l', [.22, .22, 4]), step('h2', 'r', [-.28, .06, -4]), step('h3', 'l', [.30, .06, 12]), step('h4', 'r', [-.26, -.10, -10]), step('h5', 'l', [.24, .20, 6]), step('h6', 'r', [-.28, .10, -4]), step('h7', 'l', [.20, .40, 4], {lift: .14}), ['r', 68, 74, 'rest'], ['l', 71, 77, 'rest']],
  // h4: from a2 the blade goes up through her right side with room for her arms. h7: there are only six ticks to get over her head, so it goes the shorter way
  keys: [give(4), cut('h1', 'high'), cut('h2', 'side'), cut('h3', 'low'), cut('h4', 'high', {over: [{at: [-.35, 1.02, .75], dir: [-96, -10]}]}), cut('h5', 'low'), cut('h6', 'side'), cut('h7', 'top', {tight: .8}), home('end-2', 14)],
}});
