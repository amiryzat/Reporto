%% Question 1
% Q1: average filter on pattern.tif with different boundary options
I = imread('pattern.tif');
h = fspecial('average', [15 15]);
J1 = imfilter(I, h);
J2 = imfilter(I, h, 'symmetric');
J3 = imfilter(I, h, 'replicate');
J4 = imfilter(I, h, 'circular');
subplot(2,3,1), imshow(I), title('Original');
subplot(2,3,2), imshow(J1), title('Zero padding (default)');
subplot(2,3,3), imshow(J2), title('Symmetric');
subplot(2,3,4), imshow(J3), title('Replicate');
subplot(2,3,5), imshow(J4), title('Circular');

%% Question 2
% Q2: remove noise from Noisy 1 and Noisy 2
A = imread('Noisy 1.jpg');
if size(A,3) == 3, A = rgb2gray(A); end
B = imread('Noisy 2.jpg');
A2 = imfilter(A, fspecial('average', [3 3]));
B2 = medfilt2(B, [5 5]);
subplot(2,2,1), imshow(A), title('Noisy 1');
subplot(2,2,2), imshow(A2), title('Noisy 1 (average filter)');
subplot(2,2,3), imshow(B), title('Noisy 2');
subplot(2,2,4), imshow(B2), title('Noisy 2 (median filter)');

%% Question 3
% Q3: remove the small blobs in Blob.jpg
I = imread('Blob.jpg');
if size(I,3) == 3, I = rgb2gray(I); end
J = medfilt2(I, [9 9]);
K = imopen(I, strel('disk', 4));
subplot(1,3,1), imshow(I), title('Original');
subplot(1,3,2), imshow(J), title('Median filter 9x9');
subplot(1,3,3), imshow(K), title('Opening (disk 4)');
