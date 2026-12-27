// p3_pass: five hands, five blows, one sword that never stops. Its way is a figure of eight lying on its side: from her right shoulder down to her left, there a3 has it and sends it back level, a2 meets it low over the water and lifts it, her left hand brings it down again; from there it goes once round behind her until it stands over her head, and a1 lets it fall
export default ({cut, give, home, step}) => ({p3_pass: {
  // one foot to every blow, always the one on the side the sword comes to; both go home when it is over
  feet: [['r', 0, 7, [-.30, -.20, -16]], step('h1', 'l', [.22, .22, 4]), step('h2', 'r', [-.28, .06, -4]), step('h3', 'l', [.30, .06, 12]), step('h4', 'r', [-.26, -.10, -10]), step('h5', 'l', [.20, .46, 4], {lift: .14}), ['r', 60, 66, 'rest'], ['l', 63, 69, 'rest']],
  // she turns home two ticks before the end of the row: a1 needs eight ticks to let go of the sword and lie on the disc again
  keys: [give(4), cut('h1', 'high'), cut('h2', 'side'), cut('h3', 'low'), cut('h4', 'high'), cut('h5', 'top'), home('end-2', 14)],
}});
