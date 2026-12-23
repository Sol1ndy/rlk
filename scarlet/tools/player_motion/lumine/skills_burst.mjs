// The burst skills (tools/dev/plan/split/skills.md §10.3): 퍼니싱 엣지 (bu1), 라이징 브레이크 (bu2), 오버 드라이브 (bu3), 템페스트 (bu4).
import {Tracks, CHANNELS} from '../cine/lib.mjs';
import {READY, back} from './moves.mjs';

const stand = L => () => { const tr = new Tracks(L, {...READY}); tr.hold(1, ...CHANNELS); return {L, tr: back(tr, L)}; };

export const clips = [
  {name: 'bu1', make: stand(46), hit_ticks: [13]},
  {name: 'bu2', make: stand(60), hit_ticks: [34]},
  {name: 'bu3', make: stand(34), hit_ticks: [4]},
  {name: 'bu4', make: stand(96), hit_ticks: [28, 31, 34, 37, 40, 43, 46, 49, 52, 55, 64]},
];
