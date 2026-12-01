%% Question 1
% Q1: sharpen moon.tif with Laplacian filter and unsharp mask
I = im2double(imread('moon.tif'));
hl = fspecial('laplacian', 0);
L = imfilter(I, hl, 'replicate');
S1 = I - L;
hu = fspecial('unsharp');
S2 = imfilter(I, hu, 'replicate');
subplot(1,3,1), imshow(I), title('Original');
subplot(1,3,2), imshow(S1), title('Laplacian sharpened');
subplot(1,3,3), imshow(S2), title('Unsharp mask');

%% Question 2
% Q2: enhance Skeleton.tif
f = im2double(imread('Skeleton.tif'));
L = imfilter(f, fspecial('laplacian', 0), 'replicate');
S = f - L;
h = fspecial('sobel');
G = abs(imfilter(f, h, 'replicate')) + abs(imfilter(f, h', 'replicate'));
Gs = imfilter(G, fspecial('average', [5 5]), 'replicate');
M = S .* mat2gray(Gs);
E = f + M;
P = imadjust(mat2gray(E), [], [], 0.5);
imgs = {f, L, S, G, Gs, M, E, P};
names = {'Original', '(a) Laplacian', '(b) Sharpened', '(c) Sobel gradient', '(d) Smoothed Sobel', '(e) Mask', '(f) Enhanced', '(g) Power-law'};
figure
for k = 1:4
subplot(1,4,k), imshow(imgs{k}, []), title(names{k});
end
figure
for k = 5:8
subplot(1,4,k-4), imshow(imgs{k}, []), title(names{k});
end
