clc; clear; close;

Nbits = 100000;                 // number of bits
EbN0_dB = 0:1:12;               // SNR range (dB)
BER_sim = [];                   // simulated BER
BER_theory = [];                // theoretical BER

bits = grand(1, Nbits, "bin", 0, 1);
symbols = 2*bits - 1;           // 0→-1, 1→+1  (BPSK)

for k = 1:length(EbN0_dB)

    EbN0 = 10^(EbN0_dB(k)/10);

    N0 = 1 / EbN0;
    noise = sqrt(N0/2) * rand(1, Nbits, "normal");
    rx = symbols + noise;
    bits_hat = rx > 0;              
    BER_sim(k) = sum(bits_hat <> bits) / Nbits;
    BER_theory(k) = 0.5 * erfc(sqrt(EbN0));   
end

figure;


semilogy(EbN0_dB, BER_theory, 'b*-');
xlabel("Eb/N0 (dB)");
ylabel("Bit Error Rate (BER)");
title("BER vs Eb/N0 for BPSK (AWGN)");
legend("Simulated BER", "Theoretical BER");
grid on;
