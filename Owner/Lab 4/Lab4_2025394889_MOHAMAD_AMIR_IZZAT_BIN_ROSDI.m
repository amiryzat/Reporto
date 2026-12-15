%% Question 1
% Q1: extract one coin from eight.tif
I = imread('eight.tif');
BW = bwareaopen(imfill(~imbinarize(I, graythresh(I)), 'holes'), 200);
L = bwlabel(BW);
s = regionprops(L, 'Area', 'BoundingBox');
[~, k] = max([s.Area]);
m = uint8(L == k);
coin = imcrop(immultiply(I, m), s(k).BoundingBox);
subplot(1,3,1), imshow(I), title('eight.tif');
subplot(1,3,2), imshow(m, []), title('Coin mask');
subplot(1,3,3), imshow(coin), title('Extracted coin');

%% Question 2
% Q2: difference between mask.jpg and angio.JPG, then enhance
M = imread('mask.jpg');
A = imread('angio.JPG');
D = imabsdiff(A, M);
E = immultiply(imadjust(D, stretchlim(D), []), 1.5);
H = histeq(D);
subplot(2,3,1), imshow(M), title('mask.jpg');
subplot(2,3,2), imshow(A), title('angio.JPG');
subplot(2,3,3), imshow(D), title('Difference');
subplot(2,3,4), imshow(E), title('Enhanced (stretch x1.5)');
subplot(2,3,5), imshow(H), title('Enhanced (histeq)');
