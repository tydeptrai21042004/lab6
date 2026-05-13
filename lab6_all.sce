// DSP2425 - Lab 6
// Scilab implementation for amplitude and phase spectra.
// Run in Scilab from the project root or from src/scilab.

clc;
clear;
close;

// ---------- Helper ----------
function draw_mag_phase(w, X, fig_id, title_text)
    scf(fig_id);
    clf(fig_id);
    subplot(2,1,1);
    plot(w/%pi, abs(X));
    xgrid();
    xtitle(title_text + " - Magnitude", "omega / pi", "Magnitude");

    subplot(2,1,2);
    phaseX = atan(imag(X), real(X));
    plot(w/%pi, phaseX);
    xgrid();
    xtitle(title_text + " - Phase", "omega / pi", "Phase (rad)");
endfunction

// Frequency grid for DTFT plots
w = linspace(-%pi, %pi, 4096);

// ===============================================================
// Exercise 3(a): x[n] = 0.1^n u[n]
// X(e^{jw}) = 1 / (1 - 0.1 e^{-jw})
// ===============================================================
X3a = 1 ./ (1 - 0.1 * exp(-%i*w));
draw_mag_phase(w, X3a, 1, "Exercise 3(a): x[n] = 0.1^n u[n]");

// ===============================================================
// Exercise 3(b): x[n] = delta[n]+delta[n-1]+delta[n-2]+delta[n-3]
// X(e^{jw}) = 1 + e^{-jw} + e^{-j2w} + e^{-j3w}
// ===============================================================
X3b = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);
draw_mag_phase(w, X3b, 2, "Exercise 3(b): four-point impulse train");

// ===============================================================
// Exercise 4:
// y[n] + 0.1y[n-1] + 0.2y[n-2] = x[n]
// H(e^{jw}) = 1 / (1 + 0.1e^{-jw} + 0.2e^{-j2w})
// ===============================================================
H4 = 1 ./ (1 + 0.1 * exp(-%i*w) + 0.2 * exp(-%i*2*w));
draw_mag_phase(w, H4, 3, "Exercise 4: H(e^{j omega})");

// ===============================================================
// Exercise 5:
// h[n] = delta[n] + delta[n-1], x[n] = 0.5^n u[n]
// Y(e^{jw}) = (1 + e^{-jw}) / (1 - 0.5e^{-jw})
// ===============================================================
X5 = 1 ./ (1 - 0.5 * exp(-%i*w));
H5 = 1 + exp(-%i*w);
Y5 = H5 .* X5;
draw_mag_phase(w, Y5, 4, "Exercise 5: Y(e^{j omega})");

// Output sequence y[n] = x[n] + x[n-1]
n = -2:17;
y = zeros(n);
for k = 1:length(n)
    if n(k) < 0 then
        y(k) = 0;
    elseif n(k) == 0 then
        y(k) = 1;
    else
        y(k) = 3 * (0.5 ^ n(k));
    end
end
scf(5);
clf(5);
plot2d3(n, y);
xgrid();
xtitle("Exercise 5: output sequence y[n]", "n", "y[n]");

// ===============================================================
// Additional Problem 4.9(a)
// x[n] = u[n] - u[n-6]
// ===============================================================
X49a = zeros(w);
for idx = 1:length(w)
    s = 0;
    for nn = 0:5
        s = s + exp(-%i*w(idx)*nn);
    end
    X49a(idx) = s;
end
draw_mag_phase(w, X49a, 6, "Problem 4.9(a): u[n] - u[n-6]");

// ===============================================================
// Additional Problem 4.9(f)
// x[n] = 2 - n/2, |n| <= 4
// ===============================================================
X49f = zeros(w);
for idx = 1:length(w)
    s = 0;
    for nn = -4:4
        s = s + (2 - nn/2) * exp(-%i*w(idx)*nn);
    end
    X49f(idx) = s;
end
draw_mag_phase(w, X49f, 7, "Problem 4.9(f): finite ramp sequence");

// ===============================================================
// Additional Problem 4.9(g)
// x[n] = {-2,-1,0,1,2}, arrow under 0, so x[n]=n for |n|<=2
// ===============================================================
X49g = zeros(w);
for idx = 1:length(w)
    s = 0;
    for nn = -2:2
        s = s + nn * exp(-%i*w(idx)*nn);
    end
    X49g(idx) = s;
end
draw_mag_phase(w, X49g, 8, "Problem 4.9(g): x[n] = n, |n| <= 2");

// End of Scilab file.
