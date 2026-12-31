// A small version of default/screensaver.qml for Studio. The server supplies
// only a shader shipped with Omarchy. Its drawing code stays as written.
export async function drawShader(canvas, { source, options, images }, signal, missingImage) {
  // Fit the 640 by 360 preview. Keep the theme's logical coordinates unless
  // it needs to look up every pixel in the previous frame.
  const rows = Math.max(16, Math.min(options.feedback ? 360 : 1080, options.rows || 360));
  canvas.height = Math.min(rows, 360);
  canvas.width = Math.ceil(canvas.height * 16 / 9);
  if (!options.smooth) canvas.style.imageRendering = 'pixelated';
  // Row zero is at the top in Qt. Turn the finished picture over, leaving the
  // texture coordinates of the images and of the previous frame unchanged.
  canvas.style.transform = 'scaleY(-1)';
  const gl = canvas.getContext('webgl2', { antialias: false, depth: false });
  if (!gl) throw new Error('WebGL 2 is unavailable');
  let next;
  signal.addEventListener('abort', () => {
    cancelAnimationFrame(next);
    gl.getExtension('WEBGL_lose_context')?.loseContext();
  }, { once: true });

  const program = gl.createProgram();
  function attach(type, text) {
    const shader = gl.createShader(type);
    gl.shaderSource(shader, text);
    gl.compileShader(shader);
    if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) throw new Error(gl.getShaderInfoLog(shader));
    gl.attachShader(program, shader);
    gl.deleteShader(shader);
  }
  attach(gl.VERTEX_SHADER, `#version 300 es
    out vec2 qt_TexCoord0;
    void main() {
      qt_TexCoord0 = vec2(gl_VertexID == 1 ? 2.0 : 0.0, gl_VertexID == 2 ? 2.0 : 0.0);
      gl_Position = vec4(qt_TexCoord0 * 2.0 - 1.0, 0.0, 1.0);
    }`);
  // In WebGL the Qt uniform block becomes individual uniforms.
  attach(gl.FRAGMENT_SHADER, source.replace(/^#version .*/, '#version 300 es\nprecision highp float;')
    .replace(/layout\([^)]+\)\s*/g, '')
    .replace(/uniform buf\s*\{([^}]+)\};/, (_, fields) => fields.replace(/\b(mat4|vec[24]|float) /g, 'uniform $1 ')));
  gl.linkProgram(program);
  if (!gl.getProgramParameter(program, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(program));
  gl.useProgram(program);
  const uniform = name => gl.getUniformLocation(program, name);
  gl.uniform1f(uniform('qt_Opacity'), 1);
  gl.uniform1f(uniform('seed'), Math.random());
  gl.uniform2f(uniform('size'), Math.ceil(rows * 16 / 9), rows);
  gl.disable(gl.DITHER);
  gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, true);
  for (let index = 4; index >= 0; index--) {
    const sampler = uniform(index ? 'image' + index : 'last');
    if (!sampler) continue;
    gl.activeTexture(gl.TEXTURE0 + index);
    gl.bindTexture(gl.TEXTURE_2D, gl.createTexture());
    gl.uniform1i(sampler, index);
    for (const key of [gl.TEXTURE_MIN_FILTER, gl.TEXTURE_MAG_FILTER]) gl.texParameteri(gl.TEXTURE_2D, key, options.smooth ? gl.LINEAR : gl.NEAREST);
    for (const key of [gl.TEXTURE_WRAP_S, gl.TEXTURE_WRAP_T]) gl.texParameteri(gl.TEXTURE_2D, key, gl.CLAMP_TO_EDGE);
    if (index) {
      if (!images[index]) return missingImage(index);
      const image = new Image();
      image.src = images[index];
      try { await image.decode(); } catch { return missingImage(index); }
      if (signal.aborted) return;
      if (image.naturalWidth > 4096 || image.naturalHeight > 4096) return missingImage(index);
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, image);
    } else {
      // Only the previous frame starts transparent.
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, canvas.width, canvas.height, 0, gl.RGBA, gl.UNSIGNED_BYTE, null);
    }
  }

  const time = uniform('time');
  const feedback = options.feedback && uniform('last');
  const interval = 1000 / Math.max(1, Math.min(options.fps || 30, 30));
  const began = performance.now();
  let due = began;
  function frame(now) {
    if (gl.isContextLost() || signal.aborted) return;
    if (now >= due) {
      gl.uniform1f(time, (now - began) / 1000);
      gl.drawArrays(gl.TRIANGLES, 0, 3);
      // Texture zero, bound last, remembers the pixels between frames.
      if (feedback) gl.copyTexSubImage2D(gl.TEXTURE_2D, 0, 0, 0, 0, 0, canvas.width, canvas.height);
      due = now + interval - ((now - due) % interval);
    }
    next = requestAnimationFrame(frame);
  }
  frame(began);
}
