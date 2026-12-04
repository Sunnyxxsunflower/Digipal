"""Digi's party sound (sounds/party.wav): two party-horn toots and a few confetti pops.
Made from scratch (no recordings), so it's free to share like the rest of her sounds."""
import numpy as np, wave, sys
from scipy import signal

OUT = sys.argv[1] if len(sys.argv) > 1 else "party.wav"
SR = 22050
rng = np.random.default_rng(7)


def horn(start, dur, f0, f1, n):
    """A buzzy paper party horn: a sawtooth that bends up in pitch, with a little wobble."""
    t = np.arange(int(dur * SR)) / SR
    f = f0 + (f1 - f0) * (t / dur) ** 0.6 + 6 * np.sin(2 * np.pi * 7 * t)
    ph = 2 * np.pi * np.cumsum(f) / SR
    x = signal.sawtooth(ph) + 0.4 * signal.square(ph * 2, 0.3)
    b, a = signal.butter(2, [500 / (SR / 2), 3200 / (SR / 2)], "band")
    x = signal.lfilter(b, a, x)
    env = np.minimum(1, t / 0.03) * np.minimum(1, (dur - t) / 0.08)
    out = np.zeros(n)
    i = int(start * SR)
    out[i:i + len(x)] += x * env
    return out


def pop(start, n, bright):
    """A soft confetti pop with a little sparkle after it."""
    out = np.zeros(n)
    i = int(start * SR)
    m = int(0.25 * SR)
    t = np.arange(m) / SR
    noise = rng.standard_normal(m)
    b, a = signal.butter(2, [600 / (SR / 2), 4000 / (SR / 2)], "band")
    burst = signal.lfilter(b, a, noise) * np.exp(-t * 38)
    sparkle = sum(np.sin(2 * np.pi * f * t) * np.exp(-t * 14) * 0.05
                  for f in (bright, bright * 1.5, bright * 2.01))
    out[i:i + m] += 1.4 * burst + sparkle
    return out


N = int(2.0 * SR)
x = horn(0.0, 0.32, 330, 380, N) + horn(0.42, 0.62, 330, 470, N)
for st, br in ((1.08, 1568), (1.22, 1976), (1.33, 2349), (1.47, 1760)):
    x += pop(st, N, br)
x /= np.max(np.abs(x))
x *= 0.6
fade = np.ones(N)
fade[-int(0.1 * SR):] = np.linspace(1, 0, int(0.1 * SR))
x *= fade
with wave.open(OUT, "wb") as w:
    w.setnchannels(1)
    w.setsampwidth(2)
    w.setframerate(SR)
    w.writeframes((x * 32767).astype("<i2").tobytes())
print("wrote", OUT)
