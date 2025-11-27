clc;clear;close;
bits = [1 0 1 1 0 0 1 0 1 0 1 1 0 0];
Tb = 1;
n = 100;
f1 = 5;
f2 = 2;
t = 0:Tb/n : Tb*length(bits)-(Tb/n);
baseband = kron(bits, ones(1, n));
fsk_signal = zeros(1, length(t));
for i = 1:length(bits)
    if bits(i) == 1 then
        fsk_signal((i-1)*n+1:i*n) = cos(2*%pi*f1*t((i-1)*n+1:i*n));
    else
        fsk_signal((i-1)*n+1:i*n) = cos(2*%pi*f2*t((i-1)*n+1:i*n));
    end
end
demod_bits = zeros(1, length(bits));
for i = 1:length(bits)
    s = fsk_signal((i-1)*n+1:i*n);
    c = cos(2*%pi*f1*t((i-1)*n+1:i*n));
    m = s .* c;
    demod_bits(i) = mean(m);
end
threshold = max(demod_bits)/2;
received_bits = (demod_bits > threshold);
demodulated_signal = kron(received_bits, ones(1, n));
scf(1);clf();
f = gcf();
f.figure_size = [1600, 1200];
f.axes_size   = [1500, 1100];
subplot(4,1,1);
plot(t, baseband, 'LineWidth', 3);
title("Unipolar NRZ Baseband Signal");
xlabel("Time");ylabel("Amplitude");xgrid();
a=gca();a.font_size=4;
subplot(4,1,2);
plot(t, cos(2*%pi*f1*t), 'LineWidth', 3);
title("Carrier (Bit=1 Frequency)");
xlabel("Time");ylabel("Amplitude");xgrid();
a=gca();a.font_size=4;
subplot(4,1,3);
plot(t, fsk_signal, 'LineWidth', 3);
title("Binary FSK Modulated Signal");
xlabel("Time");ylabel("Amplitude");xgrid();
a=gca();a.font_size=4;
subplot(4,1,4);
plot(t, demodulated_signal, 'LineWidth', 3);
title("FSK Demodulated Signal");
xlabel("Time");ylabel("Amplitude");xgrid();
a=gca();a.font_size=4;
