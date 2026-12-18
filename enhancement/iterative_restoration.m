clc; clear; close all;

% Load image
image = imread('cameraman.tif');
image = im2double(image);

% Blur kernel
h = fspecial('gaussian', 15, 3);
H = psf2otf(h, size(image));

% Blur image
g = imfilter(image, h, 'circular');
g = imnoise(g, 'gaussian', 0, 0.001);

% Initial guess
f = ones(size(image));

% ISRA iterations
numIter = 30;
psnr_vals = zeros(numIter,1);

for k = 1:numIter
    
    % Forward blur
    Hf = real(ifft2(H .* fft2(f)));
    
    % Ratio
    ratio = g ./ (Hf + 1e-6);
    
    % Backprojection
    back = real(ifft2(conj(H) .* fft2(ratio)));
    
    % Update
    f = f .* back;
    
    % PSNR
    psnr_vals(k) = psnr(f, image);
end

% Show results
figure; imshow(g); title('Blurred Image');
figure; imshow(f,[]); title('ISRA Restored Image');

% PSNR graph
figure;
plot(psnr_vals,'LineWidth',2);
xlabel('Iteration');
ylabel('PSNR (dB)');
title('ISRA PSNR vs Iterations');
