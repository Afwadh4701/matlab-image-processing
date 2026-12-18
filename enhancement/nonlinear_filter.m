clc; clear; close all;

% Loading Grayscale image
img = im2double(imread('trui.tif'));
t = img;

k = 0.2;
iterations = 50;

[M,N] = size(img);

for n = 1:iterations
    T = t;
    
    for i = 2:M-1
        for j = 2:N-1
            
            neigh = t(i-1:i+1, j-1:j+1);
            center = t(i,j);
            
            [X,Y] = meshgrid(-1:1,-1:1);
            spatial_w = exp(-(X.^2 + Y.^2)/(2*(1+n/10)^2));
            
            intensity_w = exp(-(neigh - center).^2/(k^2));
            
            w = spatial_w .* intensity_w;
            
            T(i,j) = sum(sum(w .* neigh)) / sum(sum(w));
        end
    end
    
    t = T;
end

% Show results with parameters
figure;
imshowpair(img, t, 'montage');
title(sprintf('Original vs Nonlinear Filtered Image (k = %.2f, Iterations = %d)', ...
              k, iterations));