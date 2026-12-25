// WebGL2 drawing of a bundle, with the light the game gives an item display (minecraft_mix_light, light directions of the overworld)
const M4 = {
  mul(a, b) { const o = new Float32Array(16); for (let c = 0; c < 4; c++) for (let r = 0; r < 4; r++) { let s = 0; for (let k = 0; k < 4; k++) s += a[k * 4 + r] * b[c * 4 + k]; o[c * 4 + r] = s; } return o; },
  persp(fov, asp, n, f) { const t = 1 / Math.tan(fov * Math.PI / 360), o = new Float32Array(16); o[0] = t / asp; o[5] = t; o[10] = (f + n) / (n - f); o[11] = -1; o[14] = 2 * f * n / (n - f); return o; },
  look(e, c, u) { const s3 = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]], nn = v => { const l = Math.hypot(...v); return v.map(x => x / l); }, cr = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]], d = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
    const f = nn(s3(c, e)), s = nn(cr(f, u)), v = cr(s, f); return new Float32Array([s[0], v[0], -f[0], 0, s[1], v[1], -f[1], 0, s[2], v[2], -f[2], 0, -d(s, e), -d(v, e), d(f, e), 1]); },
  trs(t, q, s) { const [x, y, z, w] = q, o = new Float32Array(16); const R = [1 - 2 * (y * y + z * z), 2 * (x * y + z * w), 2 * (x * z - y * w), 2 * (x * y - z * w), 1 - 2 * (x * x + z * z), 2 * (y * z + x * w), 2 * (x * z + y * w), 2 * (y * z - x * w), 1 - 2 * (x * x + y * y)];
    for (let c = 0; c < 3; c++) for (let r = 0; r < 3; r++) o[c * 4 + r] = R[c * 3 + r] * s[c]; o[12] = t[0]; o[13] = t[1]; o[14] = t[2]; o[15] = 1; return o; },
};
const VS = `#version 300 es
precision highp float;
layout(location=0) in vec3 aP; layout(location=1) in vec3 aN; layout(location=2) in vec2 aU; layout(location=3) in float aT;
uniform mat4 uVP, uM; uniform vec3 uEye; uniform vec4 uTint; uniform float uBright;
out vec2 vU; out vec3 vW; out vec4 vC; flat out vec3 vN; flat out float vR;
void main(){ vec4 w = uM * vec4(aP,1.); gl_Position = uVP * w; vW = w.xyz - uEye; vU = aU; mat3 m = mat3(uM);
 // the game gives a face the normal of the nearest axis of its model
 vec3 n = abs(aN.x) > max(abs(aN.y), abs(aN.z)) ? vec3(sign(aN.x),0,0) : abs(aN.y) >= abs(aN.z) ? vec3(0,sign(aN.y),0) : vec3(0,0,sign(aN.z));
 vN = normalize(transpose(inverse(m)) * n); vC = aT > .5 ? uTint : vec4(1.); vR = aT > 1.5 ? 1. : 0.; }`;
const FS = `#version 300 es
precision highp float; precision highp int;
in vec2 vU; in vec3 vW; in vec4 vC; flat in vec3 vN; flat in float vR; uniform sampler2D uA; uniform float uBright, uClock, uCharge; uniform int uMode; out vec4 o;
//SHADE
void main(){ vec2 at = vU * vec2(textureSize(uA, 0)), ax = dFdx(at), ay = dFdy(at); vec3 wx = dFdx(vW), wy = dFdy(vW);
 if (vR > .5 && uMode == 0) { vec4 c = rlk_raiden_at(uA, at, vW, ax, ay, wx, wy, vec3(uBright), uCharge, uClock); if (c.a < .5) discard; o = vec4(c.rgb, 1.); return; }
 vec4 t = texelFetch(uA, ivec2(floor(at)), 0); if (t.a < .1) discard;
 vec3 l0 = normalize(vec3(.2,1.,-.7)), l1 = normalize(vec3(-.2,1.,.7));
 float L = min(1., (max(0.,dot(l0,vN)) + max(0.,dot(l1,vN))) * .6 + .4);
 o = vec4(t.rgb * vC.rgb * L * uBright, 1.); }`;
function makeGL(cv, head, buf, img, opt = {}) {
  const gl = cv.getContext('webgl2', {antialias: true, preserveDrawingBuffer: true, alpha: false});
  const sh = (t, s) => { const x = gl.createShader(t); gl.shaderSource(x, s); gl.compileShader(x); if (!gl.getShaderParameter(x, gl.COMPILE_STATUS)) throw new Error(gl.getShaderInfoLog(x)); return x; };
  const prog = (v, f) => { const p = gl.createProgram(); gl.attachShader(p, sh(gl.VERTEX_SHADER, v)); gl.attachShader(p, sh(gl.FRAGMENT_SHADER, f)); gl.linkProgram(p); if (!gl.getProgramParameter(p, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(p)); return p; };
  const P = prog(opt.vs || VS, (opt.fs || FS).replace('//SHADE', opt.shade || 'vec4 rlk_raiden_at(sampler2D s, vec2 a, vec3 p, vec2 x, vec2 y, vec3 u, vec3 v, vec3 l, float c, float k){ return texelFetch(s, ivec2(floor(a)), 0); }')), U = n => gl.getUniformLocation(P, n);
  const tex = gl.createTexture(); gl.bindTexture(gl.TEXTURE_2D, tex); gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false); gl.pixelStorei(gl.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl.NONE);
  gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, img); gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.NEAREST); gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.NEAREST);
  const max = Math.max(1, ...head.models.flatMap(m => m.parts.map(p => p.n))), idx = new Uint32Array(max * 6); for (let i = 0; i < max; i++) idx.set([0, 1, 2, 0, 2, 3].map(k => k + i * 4), i * 6);
  const ib = gl.createBuffer(); gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, ib); gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, idx, gl.STATIC_DRAW);
  for (const m of head.models) for (const p of m.parts) {
    p.vao = gl.createVertexArray(); gl.bindVertexArray(p.vao); const b = gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER, b); gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(buf, p.off, p.n * 36), gl.STATIC_DRAW); gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, ib);
    [[0, 3, 0], [1, 3, 12], [2, 2, 24], [3, 1, 32]].forEach(([l, n, o]) => { gl.enableVertexAttribArray(l); gl.vertexAttribPointer(l, n, gl.FLOAT, false, 36, o); });
  }
  gl.bindVertexArray(null);
  return {gl, P, U, draw(model, cam, {w, h, bg = [.5, .5, .5], mode = 0, poses = null, clear = true, x = 0, y = 0, clock = 3.7, charge = 1} = {}) {
    gl.viewport(x, y, w, h); gl.enable(gl.SCISSOR_TEST); gl.scissor(x, y, w, h); gl.enable(gl.DEPTH_TEST); gl.enable(gl.CULL_FACE); gl.cullFace(gl.BACK); gl.frontFace(gl.CCW); gl.clearColor(...bg, 1); if (clear) gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    gl.useProgram(P); const VP = M4.mul(M4.persp(cam.fov || 40, w / h, .05, 200), M4.look(cam.eye, cam.at, [0, 1, 0]));
    gl.uniformMatrix4fv(U('uVP'), false, VP); gl.uniform3fv(U('uEye'), cam.eye); gl.uniform1i(U('uA'), 0); gl.uniform1i(U('uMode'), mode); gl.uniform1f(U('uClock'), clock); gl.uniform1f(U('uCharge'), charge); gl.activeTexture(gl.TEXTURE0); gl.bindTexture(gl.TEXTURE_2D, tex); if (opt.uniforms) opt.uniforms(gl, U, cam);
    model.parts.forEach((p, i) => { const k = poses ? poses[i] : p; if (!k) return; gl.uniformMatrix4fv(U('uM'), false, M4.trs(k.t, k.q, k.s)); const c = p.tint || [255, 255, 255]; gl.uniform4f(U('uTint'), c[0] / 255, c[1] / 255, c[2] / 255, 1); gl.uniform1f(U('uBright'), opt.bright ? opt.bright(p.bright) : 1);
      gl.bindVertexArray(p.vao); gl.drawElements(gl.TRIANGLES, p.n * 6, gl.UNSIGNED_INT, 0); }); gl.bindVertexArray(null); }};
}
