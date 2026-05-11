function r = lpc10_decode(a,gain,N0,vuv)
  Fs = 8e3; % 8kHz sampling frequency
  frame_duration = 0.0225; % 22.5ms segment
  frame_length = Fs*frame_duration;
  hop_length = frame_length/2;
  num_frames = length(a);

  r = zeros(length(a)*frame_length/2+frame_length,1);
  for i=1:num_frames
    if gain(i) < 0.00001 % silence
      y = zeros(frame_length,1);
    elseif vuv(i)
      exc = zeros(frame_length,1);
      exc(1:round(Fs/N0(i)):end) = 1; % pulse train
      exc = gain(i)*exc/sqrt(mean(exc.^2));
      y = filter(1,a(i,:),exc);
    else
      y = gain(i)*randn(frame_length,1); % WGN
    end

    y = filter([0.5 0.5], 1, y);
    y = y .* hann(frame_length);

    frame_start = (i-1)*hop_length+1;
    frame_end = (i-1)*hop_length+frame_length;
    r(frame_start:frame_end) = r(frame_start:frame_end) + y;
  end
end
