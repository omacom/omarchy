// Procedural Web Audio synth, noise generator, pentatonic notes, chords, mute state, and audio unlock.

const PENTA = [0, 2, 4, 7, 9];

export function createAudio({ AudioContext: AudioCtor, saved, rand = Math.random }) {
  let _audio = null;
  let _muted = saved.get('muted', false) === true;

  function unlock() {
    try { _audio ??= new AudioCtor(); _audio.resume(); } catch {}
  }

  function sound(freq = 440, seconds = 0.1, type = 'square', slideTo = freq, volume = 0.15) {
    if (_muted || _audio?.state !== 'running') return;
    const t = _audio.currentTime, osc = _audio.createOscillator(), gain = _audio.createGain();
    osc.type = type;
    osc.frequency.setValueAtTime(freq, t);
    osc.frequency.exponentialRampToValueAtTime(Math.max(1, slideTo), t + seconds);
    gain.gain.setValueAtTime(volume, t);
    gain.gain.exponentialRampToValueAtTime(0.0001, t + seconds);
    osc.connect(gain).connect(_audio.destination);
    osc.start(t);
    osc.stop(t + seconds);
  }

  // Noise for knocks, thuds, explosions and mechanical clicks: lower `tone` sounds duller.
  function noise(seconds = 0.15, volume = 0.2, tone = 2000) {
    if (_muted || _audio?.state !== 'running') return;
    const t = _audio.currentTime, buffer = _audio.createBuffer(1, Math.ceil(_audio.sampleRate * seconds), _audio.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < data.length; i++) data[i] = rand() * 2 - 1;
    const source = _audio.createBufferSource(), filter = _audio.createBiquadFilter(), gain = _audio.createGain();
    source.buffer = buffer;
    filter.type = 'lowpass';
    filter.frequency.value = tone;
    gain.gain.setValueAtTime(volume, t);
    gain.gain.exponentialRampToValueAtTime(0.0001, t + seconds);
    source.connect(filter).connect(gain).connect(_audio.destination);
    source.start(t);
  }

  function note(step, seconds = 0.08, type = 'square', volume = 0.07) {
    const f = 392 * 2 ** ((Math.floor(step / 5) * 12 + PENTA[step % 5]) / 12);
    sound(f, seconds, type, f * 1.5, volume);
  }

  function chord(base, type = 'triangle') {
    [0, 4, 7].forEach((s, i) => sound(base * 2 ** (s / 12), 0.25 + i * 0.08, type, base * 2 ** ((s + 12) / 12), 0.09));
  }

  function toggleMute() {
    _muted = !_muted;
    saved.set('muted', _muted);
    return _muted;
  }

  return {
    unlock,
    sound,
    noise,
    note,
    chord,
    toggleMute,
    isMuted: () => _muted,
  };
}
