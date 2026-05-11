file = 'demo/OSR_us_000_0060_8k.wav';
outfile = 'demo/OSR_us_000_0060_8k_reconstructed.wav';

audio = audioread(file);
sinfo = audioinfo(file);

[a,gain,N0,vuv] = lpc10_encode(audio);
out = lpc10_decode(a,gain,N0,vuv);

audiowrite(outfile,out,8e3)
