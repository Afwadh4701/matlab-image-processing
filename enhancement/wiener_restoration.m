clc; clear; close all;

% Read image
img = imread('cameraman.tif');   % or use your own image
img = im2double(img);

% Create blur kernel (Gaussian)
h = fspecial('gaussian', 15, 3);

% Blur the image
g = imfilter(img, h, 'circular');

% Add noise
g = imnoise(g, 'gaussian', 0, 0.001);

% Fourier transforms
G = fft2(g);
H = psf2otf(h, size(g));

% Wiener parameter (noise-to-signal ratio)
K = 0.01;

% Custom Wiener Filter formula
F_hat = conj(H) ./ (abs(H).^2 + K) .* G;

% Reconstruct image
f_hat = real(ifft2(F_hat));

% Display results
figure; imshow(img); title('Original Image');
figure; imshow(g); title('Blurred + Noisy Image');
figure; imshow(f_hat,[]); title('Wiener Restored Image');
