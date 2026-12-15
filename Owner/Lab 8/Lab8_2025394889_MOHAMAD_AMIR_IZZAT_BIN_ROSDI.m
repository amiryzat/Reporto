%% Question 1
% Q1: threshold bacteria using its histogram
I = imread('bacteria.tiff');
T = 100;
bw = I < T;
subplot(1,3,1), imshow(I), title('Original');
subplot(1,3,2), imhist(I), title('Histogram');
subplot(1,3,3), imshow(bw), title('Threshold T = 100');

%% Question 2
% Q2: double thresholding on the spine image
[X, map] = imread('spine.tif');
I = im2uint8(ind2gray(X, map));
T1 = 80;
T2 = 160;
bw = I > T1 & I < T2;
subplot(1,3,1), imshow(I), title('Grayscale spine');
subplot(1,3,2), imhist(I), ylim([0 5000]), title('Histogram');
subplot(1,3,3), imshow(bw), title('80 < I < 160');

%% Question 3
% Q3: Otsu thresholding on bacteria and spine
I = imread('bacteria.tiff');
[X, map] = imread('spine.tif');
S = im2uint8(ind2gray(X, map));
t1 = graythresh(I);
t2 = graythresh(S);
B1 = ~imbinarize(I, t1);
B2 = imbinarize(S, t2);
fprintf('Otsu: bacteria %.0f, spine %.0f\n', 255*t1, 255*t2);
subplot(1,4,1), imshow(I), title('Bacteria');
subplot(1,4,2), imshow(B1), title('Bacteria Otsu');
subplot(1,4,3), imshow(S), title('Spine');
subplot(1,4,4), imshow(B2), title('Spine Otsu');

%% Question 4
% Q4: adaptive thresholding on rice.png
I = imread('rice.png');
G = imbinarize(I, graythresh(I));
A = [];
for k = 1:4
    p = I((k-1)*64+1:k*64, :);
    A = [A; imbinarize(p, graythresh(p))];
end
subplot(1,3,1), imshow(I), title('Original');
subplot(1,3,2), imshow(G), title('Global (Otsu)');
subplot(1,3,3), imshow(A), title('Adaptive (4 strips)');
