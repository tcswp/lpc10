function [a,gain,N0,vuv] = lpc10_encode(s)
  Fs = 8e3; % 8kHz sampling frequency
  frame_duration = 0.0225; % 22.5ms segment
  frame_length = Fs*frame_duration;
  hop_length = frame_length/2;

  num_frames = ceil(length(s)/hop_length);
  padding_length = num_frames*hop_length+frame_length-length(s);

  %zero pad
  s = [s; zeros(padding_length,1)];

  % AR prediction order
  p = 10;
  a = zeros(num_frames,p+1);
  gain = zeros(num_frames,1);
  N0 = zeros(num_frames,1);
  vuv = zeros(num_frames,1);

  for i=1:num_frames
    frame_start = (i-1)*hop_length+1;
    frame_end = (i-1)*hop_length+frame_length;
    frame = s(frame_start:frame_end);

    % Solve Yule-Walker equations with Levinson-Durbin algorithm to get prediction coefficients and signal variance
    [pc,e] = lpc(frame,p);

    a(i,:) = pc;
    gain(i) = sqrt(e);

    %range = [101 400];
    %N0(i) = pitch(frame, Fs, 'WindowLength', frame_length, 'OverlapLength', hop_length, 'Range', range);

    % find the fundamental frequency
    [r,lags] = xcorr(frame,'coeff');
    r = r(lags > 0);
    [~,loc] = max(r(60:end)); % ~60 is the longest correlation time. after which zero-lag region < the fundamental peak value
    N0(i) = Fs/(loc+60);

    vuv(i) = sum(frame == 0)/frame_length < 0.1; %zero crossing rate.
  end
end
