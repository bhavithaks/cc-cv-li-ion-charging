clc; clear; close all;

dt = 1;
t = 0:dt:300;

% limits for a 1s li-ion cell
i_cc = 1.0;
v_cv = 4.2;
i_cut = 0.05;
v_max = 4.25;
t_max = 45;

v = zeros(size(t));
i_chg = zeros(size(t));
temp = 25 + 0.06 * t;

v_now = 3.0;
mode = 1; % 1 = cc, 2 = cv, 3 = done, 4 = fault

for k = 1:length(t)
    % safety check
    if v_now >= v_max || temp(k) >= t_max
        mode = 4;
    end

    if mode == 1
        % constant current
        i_chg(k) = i_cc;
        v_now = v_now + (v_cv - v_now) * (1 - exp(-dt/40));
        v(k) = v_now;

        if v_now >= 4.19
            mode = 2;
        end

    elseif mode == 2
        % constant voltage
        v(k) = v_cv;
        i_chg(k) = i_chg(k-1) * exp(-dt/40);

        if i_chg(k) <= i_cut
            mode = 3;
        end

    elseif mode == 3
        % finished charging
        v(k) = v_cv;
        i_chg(k) = 0;

    else
        % tripped fault
        v(k) = v_now;
        i_chg(k) = 0;
    end
end

figure;
yyaxis left
plot(t, v, 'linewidth', 2)
ylabel('voltage (v)')
ylim([2.8 4.4])

yyaxis right
plot(t, i_chg, 'linewidth', 2)
ylabel('current (a)')
ylim([-0.1 1.2])

xlabel('time (s)')
title('li-ion cc-cv charging')
grid on

