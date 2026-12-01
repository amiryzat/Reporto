%% Question 1
% Q1: sharpen moon.tif using Laplacian filter and unsharp mask
img = imread('moon.tif');
d = double(img);
lapH = fspecial('laplacian', 0.5);
lapRes = imfilter(d, lapH, 'symmetric');
sharpL = uint8(d - lapRes);
uh = fspecial('unsharp', 0.5);
sharpU = imfilter(img, uh, 'symmetric');
subplot(1,3,1), imshow(img), title('Original');
subplot(1,3,2), imshow(sharpL), title('Laplacian sharpened');
subplot(1,3,3), imshow(sharpU), title('Unsharp mask');

%% Question 2
% Q2: enhance Skeleton.tif step by step
A = im2double(imread('Skeleton.tif'));
lapA = imfilter(A, fspecial('laplacian', 0.2), 'symmetric');
shA = A - lapA;
sob = fspecial('sobel');
gx = imfilter(A, sob', 'symmetric');
gy = imfilter(A, sob, 'symmetric');
mag = sqrt(gx.^2 + gy.^2);
smo = imfilter(mag, fspecial('average', 5), 'symmetric');
msk = shA .* (smo ./ max(smo(:)));
enh = A + msk;
pw = mat2gray(enh) .^ 0.6;
steps = {A, lapA, shA, mag, smo, msk, enh, pw};
labels = {'Original', '(a) Laplacian', '(b) Sharpened', '(c) Sobel', '(d) Smoothed', '(e) Mask', '(f) Enhanced', '(g) Power-law'};
figure
for n = 1:4
subplot(1,4,n), imshow(steps{n}, []), title(labels{n});
end
figure
for n = 5:8
subplot(1,4,n-4), imshow(steps{n}, []), title(labels{n});
end
