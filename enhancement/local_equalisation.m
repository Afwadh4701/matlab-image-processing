close all;
clear;
clc;

% Read unevenly illuminated image
img = imread('tun.jpg');
if size(img,3)==3
    img = rgb2gray(img);
end
img = im2double(img);

% Window size (local region)
win = 15;   % you can change (7, 15, 31 for experiments)
pad = floor(win/2);

% Pad image
padded = padarray(img,[pad pad],'symmetric');

% Output image
out = zeros(size(img));

% Local Histogram Equalization
for i = 1:size(img,1)
    for j = 1:size(img,2)
        
        % Extract local window
        local = padded(i:i+win-1 , j:j+win-1);
        
        % Compute histogram
        [counts, bins] = imhist(local);
        cdf = cumsum(counts) / numel(local);
        
        % Find pixel value position
        pixel = img(i,j);
        idx = find(bins >= pixel,1);
        
        % Map using CDF
        out(i,j) = cdf(idx);
    end
end

% Display results
figure;
imshow(img);
title('Original Uneven Image');

figure;
imshow(out);
title('Local Histogram Equalized Image');

% Compare with global histogram equalization
global_eq = histeq(img);
figure;
imshow(global_eq);
title('Global Histogram Equalization');
