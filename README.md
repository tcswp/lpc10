# LPC-10 Vocoder

A toy 10th order LPC codec implementation (no pun intended) in MATLAB

## Overview

I decided to implement this as an exercise when I was learning about source-filter models. Linear predictive coding (LPC) is a parametric speech processing technique that models the glottis as a pulse train generator and the vocal tract as an all-pole filter. This representation allows you to effectively compress each segment of a speech signal into a relatively small number of parameters. LPC10 was developed by the DoD and was used for military communications, achieving a bitrate of 2.4 kbps. Texas Instruments also developed a chip that implemented 10th order LPC that was used in the *Speak & Spell* educational toy.

## Demo

This demo uses List 28 of the [Harvard sentences](https://www.voiptroubleshooter.com/open_speech/american.html):

[Original audio](https://github.com/user-attachments/files/27595458/OSR_us_000_0060_8k.wav)
-> [Reconstructed audio](https://github.com/user-attachments/files/27595509/OSR_us_000_0060_8k_reconstructed.wav)


## Areas of improvement:
- Quantize the parameters to the exact bit allotment to better simulate the encoder in the FIPS 137 standard or the TI chip
