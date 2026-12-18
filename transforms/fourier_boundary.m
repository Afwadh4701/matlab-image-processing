% Task 3b
clear; clc; close all;

%defines the shape and computes the boundary

a = zeros(14,14);
a(6:9, 2:13) = 1;
a(2:13, 6:9) = 1;

b = boundary4(a); % Trace 4 connected boundary
c = complex(b(:,1), b(:,2));%x and y boundary coordinate combined
N = length(c);

%Fourier descriptor computation

f = fft(c);

%Reconstruction using largest k

K = [2, 4, 6, 10];

figure;
subplot(2,3,1);
plot(c, 'o');
axis([1 14 1 14]); axis square;
title('Original boundary');

for i = 1:length(K)
    k = K(i);

    % discriptors sorted 
    [~, sort_idx] = sort(abs(f), 'descend');

    large_f = zeros(N, 1);
    large_f(sort_idx(1:k)) = f(sort_idx(1:k)); %the largest magnitude k is kept

    % From the selected descriptor boundary is reconstructed
    c_approx = ifft(large_f);

    subplot(2,3,i+1);
    plot(c_approx, 'o');
    axis([1 14 1 14]); axis square;
    title(['k = ' num2str(k) ' largest descriptors']);
end

sgtitle('Fourier Descriptor Compression: k largest magnitude');


%Boundary tracing function

function out = boundary4(image)

n = [0 1; -1 0; 0 -1; 1 0];

flag = 1;
cc   = [];
[x, y] = find(image == 1);
x = min(x);
imx = image(x,:);
y = min(find(imx == 1));
first = [x, y];
dir = 3;

while flag == 1
    tt = zeros(1,4);
    newdir = mod(dir+3, 4);
    for i = 0:3
        j = mod(newdir+i, 4) + 1;
        tt(i+1) = image(x+n(j,1), y+n(j,2));
    end
    d = min(find(tt == 1));
    dir = mod(newdir+d-1, 4);

    x = x + n(dir+1,1);
    y = y + n(dir+1,2);
    cc = [cc; x y];

    if x == first(1) && y == first(2)
        flag = 0;
    end
end

out = cc;
end
