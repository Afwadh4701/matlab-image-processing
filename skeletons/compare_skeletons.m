close all; clear all; clc;


images = {'hand', 'cat1', 'dog2', 'cow1', 'bagel', 'keyhole', 'mushroom', 'donkey1', 'fox1'};
%given parameters
t    = 0.5;
T_hi = 0.3;
T_lo = 0.2;

for k = 1:length(images)
    name = images{k};
    I = double(imread(['binary_images/' name '.png']));
    I = double(I > 0);

    D = heat_dist(I, t);

    S1 = skeleton(D, T_lo, T_hi);        % heat based method
    S2 = bwskel(logical(I));             
    S3 = ZhangSuen_thinning(logical(I)); 

    figure('Name', name);
    subplot(1,4,1); imshow(I);   title('Original');
    subplot(1,4,2); imshow(S1); title('Our Skeleton');
    subplot(1,4,3); imshow(S2); title('bwskel');
    subplot(1,4,4); imshow(S3); title('Zhang-Suen');
    sgtitle(name);
end
