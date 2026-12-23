---
title: "Example post: syntax reference"
description: A reference draft showing every feature. It lives in _drafts/, so it is never published.
project: fmcw-radar
tags: [radar, dsp, reference]
---

This draft is a cheat sheet. It is only visible in local preview (`docker compose up` runs
Jekyll with `--drafts`). The first paragraph becomes the excerpt on the home page, unless
`description:` is set in the front matter.

## Math

Write math between double dollar signs. For inline math, keep it inside a sentence:
the beat frequency is $$f_b = \frac{2 R S}{c}$$, where $$S = B / T_c$$ is the chirp slope.

For a display equation, give `$$ ... $$` its own paragraph, with blank lines before and after:

$$
R = \frac{c \, f_b \, T_c}{2B}, \qquad \Delta R = \frac{c}{2B}
$$

A single `$` is just a dollar sign, so prices like $5 are safe.

## Diagrams (Mermaid)

```mermaid
flowchart LR
    VCO[VCO / PLL] --> PA[PA] --> TX((TX antenna))
    VCO --> MIX[Mixer]
    RX((RX antenna)) --> LNA[LNA] --> MIX
    MIX --> IF[IF amp + LPF] --> ADC[ADC] --> FFT[Range FFT]
```

## Code

```python
import numpy as np

def range_fft(beat, fs, slope, c=3e8):
    spectrum = np.abs(np.fft.rfft(beat * np.hanning(len(beat))))
    freqs = np.fft.rfftfreq(len(beat), 1 / fs)
    return freqs * c / (2 * slope), spectrum
```

```c
// start ADC sampling into a DMA buffer
HAL_ADC_Start_DMA(&hadc1, (uint32_t *)buf, N_SAMPLES);
```

## Images

Put images in `assets/img/<post-slug>/` (`scripts/new-post.sh` creates the folder) and link to them like this:

![Chirp waveform]({{ "/assets/img/example-post/chirp.svg" | relative_url }})
*An italic line right under an image is rendered as its caption.*

## Tables

| Parameter     | Value   |
|---------------|---------|
| Bandwidth $$B$$ | 250 MHz |
| Chirp $$T_c$$   | 1 ms    |
| Range res.    | 0.6 m   |

> Blockquotes work too.
