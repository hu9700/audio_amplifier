fs = 48000;
t = 0:1/fs:1;

% Generate two audio signals
x1 = sin(2*pi*1000*t);
x2 = 0.5*sin(2*pi*5000*t);

% Mix signals
x = x1 + x2;

% FFT
N = length(x);
X = fft(x);

f = (0:N-1)*(fs/N);

plot(f(1:N/2), abs(X(1:N/2)));
xlabel('Frequency (Hz)');
ylabel('Magnitude');