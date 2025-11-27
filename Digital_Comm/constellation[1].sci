clc; clear; close;

No_symbol = 1000;            // Number of QPSK symbols
SNR_dB = 20;
SNR_linear = 10^(SNR_dB/10);
N0 = 1/SNR_linear;

bits = grand(1, 2*No_symbol, "uin", 0, 1)  // 0/1 bits

I = zeros(1, No_symbol);
Q = zeros(1, No_symbol);

for k = 1:No_symbol
    b1 = bits(2*k - 1);
    b2 = bits(2*k);

    if (b1==0 & b2==0) then
        I(k) = +1; Q(k) = +1;
    elseif (b1==0 & b2==1) then
        I(k) = -1; Q(k) = +1;
    elseif (b1==1 & b2==1) then
        I(k) = -1; Q(k) = -1;
    elseif (b1==1 & b2==0) then
        I(k) = +1; Q(k) = -1;
    end
end

const = I + %i*Q;
noise = sqrt(N0/2) * (rand(1, No_symbol, "normal") + %i * rand(1, No_symbol, "normal"));
rx = const + noise;

clf();


subplot(1,2,1);
plot(real(const), imag(const), 'bo', "markersize", 8);
set(gca(), "data_bounds", [-2 -2; 2 2]);
title("QPSK Constellation (No Noise)");
xlabel("I"); ylabel("Q");
xgrid();

subplot(1,2,2);
plot(real(rx), imag(rx), 'r.');
title("QPSK Constellation With Noise (20 dB)");
xlabel("I"); ylabel("Q");
xgrid(); 

