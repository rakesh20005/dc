clc; clear; close;
N  = 10;  Tb = 1; n  = 100; Fs = 5/Tb;

t_bit   = Tb*(0:n-1)/n;
t_data  = Tb*(0:N*n-1)/n;
data = round(rand(1, N));
data_expanded = kron(data, ones(1, n));

function [I,Q] = gray_map(b1,b2)
    if b1==0 & b2==0 then I=+1; Q=+1;
    elseif b1==0 & b2==1 then I=-1; Q=+1;
    elseif b1==1 & b2==1 then I=-1; Q=-1;
    elseif b1==1 & b2==0 then I=+1; Q=-1;
    end
endfunction
function [b1,b2] = gray_demod(I,Q)
    if  I>0 & Q>0  then b1=0; b2=0;
    elseif I<0 & Q>0 then b1=0; b2=1;
    elseif I<0 & Q<0 then b1=1; b2=1;
    elseif I>0 & Q<0 then b1=1; b2=0;
    end
endfunction
Tx = [];  Rx_bits = [];
for k = 1:2:N
    b1 = data(k);
    b2 = data(k+1);
    [I,Q] = gray_map(b1,b2);
    symbol = I*cos(2*%pi*Fs*t_bit) + Q*sin(2*%pi*Fs*t_bit);
    Tx = [Tx symbol];
end

t_total = Tb*(0:length(Tx)-1)/n;
for k = 1:N/2
    seg = Tx((k-1)*n+1 : k*n);
    I_dem = inttrap(t_bit, seg .* cos(2*%pi*Fs*t_bit)) * (2/Tb);
    Q_dem = inttrap(t_bit, seg .* sin(2*%pi*Fs*t_bit)) * (2/Tb);
    [b1,b2] = gray_demod(I_dem, Q_dem);
    Rx_bits = [Rx_bits b1 b2];
end

Rx_expanded = kron(Rx_bits, ones(1, n));
scf(0); clf();
subplot(3,1,1);
plot(t_data, data_expanded, 'LineWidth', 3);
title("Input Binary Data"); xlabel("Time (s)"); ylabel("Bit"); xgrid;
a = gca(); a.font_size = 4; 

subplot(3,1,2);
plot(t_total, Tx,  'LineWidth', 3);
title("QPSK Modulated Wave (Gray Coded)");
xlabel("Time (s)"); ylabel("Amplitude"); xgrid;
a = gca(); a.font_size = 4; 

subplot(3,1,3);
plot(t_data, Rx_expanded, 'LineWidth', 3);
title("Demodulated Binary Data (Expanded)");
xlabel("Time (s)"); ylabel("Bit"); xgrid;
a = gca(); a.font_size = 4; ;
