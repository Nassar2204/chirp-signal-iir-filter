# Chirp Signal Sampling and IIR Filter Analysis

MATLAB scripts that build a three-part chirp signal, sample it, pass it through a second-order IIR filter and analyse the filter with the Z-transform. Individual assignment for EE017-4-2-SLS Signals and Linear Systems at Asia Pacific University, by Abdelrahman Aly Nassar.

## The signal

Three linear chirps are added together over one second:

| Component | Start (Hz) | Sweep rate (Hz/s) | End (Hz) | Amplitude |
|---|---|---|---|---|
| 1 | 2000 | 8000 | 10000 | 0.5 |
| 2 | 8000 | 32000 | 40000 | -0.5 |
| 3 | 15000 | 60000 | 75000 | 0.9 |

The highest frequency is 75 kHz, so the Nyquist rate is 150 kHz. The signal is sampled at 160 kHz, about 6.7% above that.

![Spectrogram of the combined chirp signal](figures/task_1b_spectrogram.png)

The time axis in this figure is in milliseconds, although its label says seconds.

## The filter

```
y(n) = 0.5 y(n-1) - 0.3 y(n-2) + x(n) + 0.7 x(n-1)

H(z) = (1 + 0.7 z^-1) / (1 - 0.5 z^-1 + 0.3 z^-2)
```

## Results

| Property | Value |
|---|---|
| Poles | 0.25 ± 0.487j, magnitude 0.548 (stable) |
| Gain at 0 Hz | 2.125 (6.55 dB) |
| Peak gain | 7.76 dB at about 22 kHz |
| Gain at 80 kHz | -15.6 dB |
| Impulse response | Peaks at 1.2 at n = 1, close to zero after about 8 samples |
| Step response | Peaks at 2.5 at n = 2, settles at 2.125 |

The filter is low-pass. The poles are complex, so the step response overshoots by about 18% before it settles.

![Magnitude and phase response](figures/task_2e_frequency_response.png)

![Step response](figures/task_2d_step_response.png)

## Files

| Script | What it plots |
|---|---|
| `TASK_1A.m` | The three chirps in the time domain |
| `TASK_1B.m` | Spectrogram of the combined signal |
| `TASK_1C.m` | The signal sampled at 160 kHz |
| `TASK_2A.m` | Filter input and output |
| `TASK_2B.m` | Frequency spectra of input and output |
| `TASK_2C.m` | Impulse response |
| `TASK_2D.m` | Step response |
| `TASK_2E.m` | Magnitude and phase response |

All eight plots are in `figures/`.

## Run it

You need MATLAB with the Signal Processing Toolbox. Run the scripts in order in the same session, because the Task 2 scripts use variables created by `TASK_1C` and `TASK_2A`:

```matlab
TASK_1A
TASK_1B
TASK_1C
TASK_2A
TASK_2B
TASK_2C
TASK_2D
TASK_2E
```

Do not run `clear` between them.
