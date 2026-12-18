close all;
clear;
clc;

% Read image
img = imread('8.bmp');

% Convert to HSV
hsv = rgb2hsv(img);
V = hsv(:,:,3);  

% Initialize U
U = V;

% Iterative filtering
for k = 1:10   
    U = imgaussfilt(U, 1);  
end

% Parameters
p = 0.3;  
r = 0.01;

% Enhancement formula
E = V ./ (U.^p + r);

% Normalize brightness
E = mat2gray(E);

% Replace V channel
hsv_enhanced = hsv;
hsv_enhanced(:,:,3) = E;

% Convert back to RGB
enhancedRGB = hsv2rgb(hsv_enhanced);

% Show images separately
figure; imshow(img); title('Original Low-Light Image');

figure; imshow(V); title('Original V Channel');

figure; imshow(enhancedRGB); title('Enhanced Image');