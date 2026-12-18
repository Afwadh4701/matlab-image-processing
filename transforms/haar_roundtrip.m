% Task 3a

clear all; close all; clc;

h8 = [1  1  0  0  0  0  0  0; ...
      0  0  1  1  0  0  0  0; ...
      0  0  0  0  1  1  0  0; ...
      0  0  0  0  0  0  1  1; ...
      1 -1  0  0  0  0  0  0; ...
      0  0  1 -1  0  0  0  0; ...
      0  0  0  0  1 -1  0  0; ...
      0  0  0  0  0  0  1 -1] / 2;

h4 = [1  1  0  0; ...
      0  0  1  1; ...
      1 -1  0  0; ...
      0  0  1 -1] / 2;

h2 = [1  1; ...
      1 -1] / 2;

%Forward transform 

v = [71 67 24 26 36 32 14 18];

d1 = v * h8';
d2 = d1;
d2(1:4) = d1(1:4) * h4';
d3 = d2;
d3(1:2) = d2(1:2) * h2';

fprintf('Original signal v:\n');
disp(v);
fprintf('Forward transform d3:\n');
disp(d3);

% Inverse transform

H2_inverse = 2 * h2';
H4_inverse = 2 * h4';
H8_inverse = 2 * h8';

%Undo h2 transform for 1st two elements
r2 = d3;
r2(1:2) = d3(1:2) * H2_inverse';

% Undo h4 transform for 1st 4 elements
r1 = r2;
r1(1:4) = r2(1:4) * H4_inverse';

% Undo h8 transform of all 8 elements
v_recovered = r1 * H8_inverse';

fprintf('Recovered signal v_recovered:\n');
disp(v_recovered);

err = max(abs(v - v_recovered)); %checks reconstruction error
fprintf('Max reconstruction error: %.6f\n', err);

if err < 1e-8
    fprintf('Inverse transform is correct. Signal recovered exactly.\n');
else
    fprintf('Warning: reconstruction error is above threshold.\n');
end

% second signal

v2 = [20 38 6 25 30 29 21 32];

d1b = v2 * h8';
d2b = d1b;
d2b(1:4) = d1b(1:4) * h4';
d3b = d2b;
d3b(1:2) = d2b(1:2) * h2';

r2b = d3b;
r2b(1:2) = d3b(1:2) * H2_inverse';
r1b = r2b;
r1b(1:4) = r2b(1:4) * H4_inverse';
v2_recovered = r1b * H8_inverse';

fprintf('\nSecond test signal v2:\n');
disp(v2);
fprintf('Recovered v2:\n');
disp(v2_recovered);

err2 = max(abs(v2 - v2_recovered));
fprintf('Max reconstruction error (v2): %.6f\n', err2);
