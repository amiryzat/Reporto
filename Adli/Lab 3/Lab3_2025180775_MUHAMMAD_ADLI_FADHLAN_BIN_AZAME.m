%% Question 1
clc; clear all; close all;
I = imread('cameraman.tif');
figure;
for k = 0:7
    bitPlane = mod(floor(double(I) / 2^k), 2);
    subplot(2, 4, k+1);
    imshow(bitPlane);
    title(['Bit Plane ', num2str(k)]);
end
sgtitle('Bit Plane Slicing');

%% Question 2
I = imread('coin.jpg');
if size(I,3) == 3
    I = rgb2gray(I);
end
T = adaptthresh(I, 0.55, 'ForegroundPolarity', 'bright');
BW = imbinarize(I, T);
BW = bwareaopen(BW, 500);
BW = imclose(BW, strel('disk', 8));
BW = imfill(BW, 'holes');
figure;
subplot(1,2,1);
imshow(I);
title('Original Image');
subplot(1,2,2);
imshow(BW);
title('Extracted Coins');

%% Question 3
I = imread('sky.jpg');
if size(I,3) == 3
    I = rgb2gray(I);
end
J1 = histeq(I);
J2 = imadjust(I);
J3 = imadjust(I, [], [], 0.5);
figure;
subplot(2,2,1);
imshow(I);
title('Original Image');
subplot(2,2,2);
imshow(J1);
title('Histogram Equalization');
subplot(2,2,3);
imshow(J2);
title('Histogram Adjustment');
subplot(2,2,4);
imshow(J3);
title('Gamma Correction');
