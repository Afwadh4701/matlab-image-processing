% Task 2: Image Segmentation
clear all; close all; clc;
%image loading
Peppers_image  = imread('peppers.png');
Peppers_gray = rgb2gray(Peppers_image); % RGB image converted to grayscale 
figure;
subplot(1,2,1);
imshow('peppers.png');
title('Original')
subplot(1,2,2);
imshow(Peppers_gray);
title('Grayscale Image');
%k-means segmentation
[rows, cols] = size(Peppers_gray);
pixels = double(Peppers_gray(:)); %2d image is flattened to 1D coulmn vector

%to avoid poor local minima algorithm run 5 time (replicates 5)
rng(0);
idx3 = kmeans(pixels, 3, 'Replicates', 5); 
seg3 = reshape(idx3, rows, cols); %flat index rehaped to 2D image

rng(0);
idx6 = kmeans(pixels, 6, 'Replicates', 5);
seg6 = reshape(idx6, rows, cols);

%capture binary foreground mask
cluster_means = zeros(3,1);
for i = 1:3
    cluster_means(i) = mean(pixels(idx3 == i));
end
[~, fg_label]  = max(cluster_means); %to find high mean intensity
seg3_binary    = uint8(seg3 == fg_label);

figure;
subplot(1,3,1);
imshow(Peppers_gray);
title('Grayscale peppers');

subplot(1,3,2);
imagesc(seg3); colormap(gca, jet); axis image off;
title('K-means K=3');

subplot(1,3,3);
imagesc(seg6); colormap(gca, jet); axis image off;
title('K-means K=6');

sgtitle('K-means Segmentation on peppers.png');

%detection of canny edges

pepper_edge = edge(Peppers_gray, 'Canny');

figure;
imshow(pepper_edge);
title('Canny Edge Detection - peppers.png');

%Hough transform

[H, theta, rho] = hough(pepper_edge);
P = houghpeaks(H, 10, 'Threshold', 0.3 * max(H(:)));% strongest peaks found
lines = houghlines(pepper_edge, theta, rho, P, ...
                   'FillGap', 10, 'MinLength', 30);

figure;
imshow(Peppers_gray); hold on;
title('Hough Lines on peppers (at least 5 lines)');
for k = 1:length(lines)
    xy = [lines(k).point1; lines(k).point2];
    plot(xy(:,1), xy(:,2), 'r-', 'LineWidth', 2);
end
hold off;
fprintf('Lines detected: %d\n', length(lines));

%morphological operatoin

se             = strel('disk', 3);% disk shaped elemnt created of radius 3
opened_peppers = imopen(seg3_binary, se);
cleaned_peppers = bwareaopen(opened_peppers, 50);

figure;
subplot(1,3,1); imshow(seg3_binary,   []); title('K=3 binary mask');
subplot(1,3,2); imshow(opened_peppers,[]); title('After opening (disk r=3)');
subplot(1,3,3); imshow(cleaned_peppers,[]); title('After bwareaopen (50 px)');
sgtitle('Morphological Processing on peppers.png');

%all image plot

figure;
subplot(2,3,1); imshow(Peppers_gray);        title('Original (gray)');
subplot(2,3,2); imagesc(seg3); colormap(gca, jet); axis image off; title('K-means K=3');
subplot(2,3,3); imagesc(seg6); colormap(gca, jet); axis image off; title('K-means K=6');
subplot(2,3,4); imshow(pepper_edge);       title('Canny edges');
subplot(2,3,5); imshow(opened_peppers,  []); title('Morphological opening');
subplot(2,3,6); imshow(cleaned_peppers, []); title('Cleaned (bwareaopen)');
sgtitle('Task 2 Summary - peppers.png');