%% Question 1
% Q1: average filter on pattern.tif with different boundary options
X = imread('pattern.tif');
H = ones(11) / 121;
R0 = imfilter(X, H);
R1 = imfilter(X, H, 'symmetric');
R2 = imfilter(X, H, 'replicate');
R3 = imfilter(X, H, 'circular');
subplot(2,3,1), imshow(X), title('Input image');
subplot(2,3,2), imshow(R0), title('Default (zero fill)');
subplot(2,3,3), imshow(R1), title('symmetric');
subplot(2,3,4), imshow(R2), title('replicate');
subplot(2,3,5), imshow(R3), title('circular');

%% Question 2
% Q2: remove noise from Noisy 1 and Noisy 2
P = rgb2gray(imread('Noisy 1.jpg'));
Q = imread('Noisy 2.jpg');
G = fspecial('gaussian', [5 5], 1.2);
P2 = imfilter(P, G, 'replicate');
Q2 = medfilt2(medfilt2(Q, [3 3]), [5 5]);
subplot(2,2,1), imshow(P), title('Noisy 1');
subplot(2,2,2), imshow(P2), title('Noisy 1 (Gaussian filter)');
subplot(2,2,3), imshow(Q), title('Noisy 2');
subplot(2,2,4), imshow(Q2), title('Noisy 2 (median filter)');

%% Question 3
% Q3: remove the small blobs in Blob.jpg
S = imread('Blob.jpg');
M = medfilt2(S, [11 11]);
D = imfilter(S, fspecial('disk', 5), 'replicate');
subplot(1,3,1), imshow(S), title('Original');
subplot(1,3,2), imshow(M), title('Median filter 11x11');
subplot(1,3,3), imshow(D), title('Disk averaging filter');
