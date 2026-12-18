clc; clear; close all;

% Read corrupted image
img = imread('eye-hand.png');
if size(img,3)==3
    img = rgb2gray(img);
end
img = im2double(img);

% Show original image
figure; imshow(img); title('Original Corrupted Image');

% Fourier Transform
F = fft2(img);
Fshift = fftshift(F);

% Visualize spectrum
figure;
imshow(log(1+abs(Fshift)),[]);
title('Fourier Spectrum of Corrupted Image');
impixelinfo; 
[M,N] = size(img);
H = ones(M,N);

noise_points = [129 156; 387 105; 127 414; 387 359];
D = 10;

for k = 1:size(noise_points,1)
    u0 = noise_points(k,1);
    v0 = noise_points(k,2);
    
    for u = 1:M
        for v = 1:N
            if sqrt((u-u0)^2 + (v-v0)^2) <= D
                H(u,v) = 0;
            end
        end
    end
end

% Show notch filter
figure;
imshow(H,[]);
title('Notch Filter in Frequency Domain');

% Apply filter
G = Fshift .* H;
img_filtered = real(ifft2(ifftshift(G)));

% Show result
figure;
imshow(img_filtered,[]);
title('Reconstructed Image After Periodic Noise Removal');