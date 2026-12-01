%% Question 1
% Q1: boundary options for the average filter
img = imread('pattern.tif');
avg = fspecial('average', 9);
b0 = imfilter(img, avg, 0);
b255 = imfilter(img, avg, 255);
bsym = imfilter(img, avg, 'symmetric');
brep = imfilter(img, avg, 'replicate');
bcir = imfilter(img, avg, 'circular');
subplot(2,3,1), imshow(img), title('Original');
subplot(2,3,2), imshow(b0), title('Constant 0');
subplot(2,3,3), imshow(b255), title('Constant 255');
subplot(2,3,4), imshow(bsym), title('Symmetric');
subplot(2,3,5), imshow(brep), title('Replicate');
subplot(2,3,6), imshow(bcir), title('Circular');

%% Question 2
% Q2: remove the noise in Noisy 1 and Noisy 2
n1 = rgb2gray(imread('Noisy 1.jpg'));
n2 = imread('Noisy 2.jpg');
f1 = imfilter(n1, fspecial('average', [5 5]), 'symmetric');
f2 = medfilt2(n2, [5 5], 'symmetric');
f2 = medfilt2(f2, [3 3], 'symmetric');
subplot(2,2,1), imshow(n1), title('Noisy 1');
subplot(2,2,2), imshow(f1), title('Noisy 1 - average 5x5');
subplot(2,2,3), imshow(n2), title('Noisy 2');
subplot(2,2,4), imshow(f2), title('Noisy 2 - median 5x5 then 3x3');

%% Question 3
% Q3: remove the small blobs in Blob.jpg
sky = imread('Blob.jpg');
m1 = medfilt2(sky, [7 7]);
m2 = medfilt2(m1, [7 7]);
subplot(1,3,1), imshow(sky), title('Original');
subplot(1,3,2), imshow(m1), title('Median 7x7 (1 pass)');
subplot(1,3,3), imshow(m2), title('Median 7x7 (2 passes)');
