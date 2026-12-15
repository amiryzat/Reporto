% Q1: threshold value read from the histogram
I = im2double(imread('bacteria.tiff'));
T = 0.37;
bw = imcomplement(im2bw(I, T));
figure, subplot(1,3,1), imshow(I), title('Input');
subplot(1,3,2), imhist(I), xline(T, 'r', 'LineWidth', 2), title('Histogram');
subplot(1,3,3), imshow(bw), title('T = 0.37');

% Q2: two thresholds give three grey levels
[X, map] = imread('spine.tif');
S = im2uint8(ind2gray(X, map));
low = 70; high = 170;
out = zeros(size(S), 'uint8');
out(S > low) = 128;
out(S > high) = 255;
figure, subplot(1,3,1), imshow(S), title('Grayscale');
subplot(1,3,2), imhist(S), ylim([0 5000]), xline([low high], 'r'), title('Histogram');
subplot(1,3,3), imshow(out), title('3 levels');

% Q3: Otsu threshold computed from each histogram
I = imread('bacteria.tiff');
[X, map] = imread('spine.tif');
S = im2uint8(ind2gray(X, map));
t1 = otsuthresh(imhist(I));
t2 = otsuthresh(imhist(S));
fprintf('bacteria T = %.3f, spine T = %.3f\n', t1, t2)
figure, subplot(1,4,1), imshow(I), title('Bacteria');
subplot(1,4,2), imshow(~im2bw(I, t1)), title('Otsu result');
subplot(1,4,3), imshow(S), title('Spine');
subplot(1,4,4), imshow(im2bw(S, t2)), title('Otsu result');

% Q4: adaptive thresholding, one Otsu value per 64x64 block
I = imread('rice.png');
fun = @(b) imbinarize(b.data, graythresh(b.data));
A = blockproc(I, [64 64], fun);
G = im2bw(I, graythresh(I));
figure, subplot(1,3,1), imshow(I), title('Input');
subplot(1,3,2), imshow(G), title('One threshold');
subplot(1,3,3), imshow(A), title('Block adaptive');
