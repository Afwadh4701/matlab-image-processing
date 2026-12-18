close all; clear all; clc;

I = double(imread('binary_images/hand.png'));
se = ones(3,3);
Ie = imerode(I,se);
Id = imdilate(I,se);
Ib = Id&~I; % boundary

t = 0.5;
T_hi = 0.3;
T_lo = 0.2;

D = heat_dist(I,t);
S = skeleton(D, T_lo, T_hi);%heat based method

figure, imshow([I, Ib, D./max(D(:)), S]);
title('Shape | Boundary | Distance Function | Our Skeleton');
