%task 3c
clear all; close all; clc;

Raw_image = imread('cameraman.tif');

%converiosn to grayscale if required
if size(Raw_image,3) == 3
    im = double(rgb2gray(Raw_image));
else
    im = double(Raw_image);
end

im_u = uint8(im);
N    = 4; %level of wavelet decomposition

imFFT            = fft2(im);                
imDCT            = dct2(im);                
[C_haar, S_haar] = wavedec2(im, N, 'haar');
[C_db4,  S_db4]  = wavedec2(im, N, 'db4'); 

Compression_val  = [0.005, 0.01, 0.05, 0.10, 0.20, 0.50];
percentage_val   = Compression_val * 100;
comparison_val = [0.01, 0.20, 0.50]; %rates for the comparison
methods    = {'FFT', 'DCT', 'Haar', 'db4'};
styles     = {'b-o', 'r-s', 'g-^', 'm-d'};

all_psnr = zeros(4, length(Compression_val));
all_ssim = zeros(4, length(Compression_val));
T        = {imFFT, imDCT, C_haar, C_db4};

fprintf('keep%%    FFT      DCT     Haar      db4\n');

for k = 1:length(Compression_val)
    keep = Compression_val(k);

    for m = 1:4
        c      = T{m};
        cs     = sort(abs(c(:)));
        thresh = cs(floor((1-keep)*length(cs)));
        cf     = c .* (abs(c) > thresh);

        if     m == 1; rec = real(ifft2(cf));
        elseif m == 2; rec = idct2(cf);
        elseif m == 3; rec = waverec2(cf, S_haar, 'haar');
        else;          rec = waverec2(cf, S_db4,  'db4');
        end

        rec = uint8(min(max(rec,0),255));
        all_psnr(m,k) = psnr(rec, im_u);
        all_ssim(m,k) = ssim(rec, im_u);
    end

    fprintf('%.1f%%   %.2f   %.2f   %.2f   %.2f dB\n', keep*100, ...
        all_psnr(1,k), all_psnr(2,k), all_psnr(3,k), all_psnr(4,k));
end

figure;
num_rows = length(comparison_val);
num_cols = 4;

for r = 1:num_rows
    keep = comparison_val(r);

    for m = 1:4
        c      = T{m};
        cs     = sort(abs(c(:)));
        thresh = cs(floor((1-keep)*length(cs)));
        cf     = c .* (abs(c) > thresh);

        if     m == 1; rec = real(ifft2(cf));
        elseif m == 2; rec = idct2(cf);
        elseif m == 3; rec = waverec2(cf, S_haar, 'haar');
        else;          rec = waverec2(cf, S_db4,  'db4');
        end

        rec = uint8(min(max(rec,0),255));
        subplot(num_rows, num_cols, (r-1)*num_cols + m);
        imshow(rec);
        title(sprintf('%s  %.0f%%', methods{m}, keep*100));
    end
end
sgtitle('Visual Comparison: 1%, 20%, 50% Kept Coefficients');
figure;
subplot(1,2,1); hold on;
for m = 1:4
    plot(percentage_val, all_psnr(m,:), styles{m}, 'LineWidth', 1.5);
end
legend(methods, 'Location', 'northwest');
xlabel('Coefficients kept (%)');
ylabel('PSNR (dB)');
title('PSNR');
grid on;

subplot(1,2,2); hold on;
for m = 1:4
    plot(percentage_val, all_ssim(m,:), styles{m}, 'LineWidth', 1.5);
end
legend(methods, 'Location', 'northwest');
xlabel('Coefficients kept (%)');
ylabel('SSIM');
title('SSIM');
grid on;
sgtitle('Compression Comparison: All Four Methods');