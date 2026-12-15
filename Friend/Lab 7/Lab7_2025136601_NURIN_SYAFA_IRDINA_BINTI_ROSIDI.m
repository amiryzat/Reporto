% Q1: point detection with an 8-neighbour Laplacian mask
f = double(imread('Point_Test_Lab7.tif'));
w = [1 1 1; 1 -8 1; 1 1 1];
g = abs(imfilter(f, w, 'symmetric'));
bw = g > 0.8 * max(g(:));
fprintf('Points found: %d\n', nnz(bw))
figure, subplot(1,3,1), imshow(f, []), title('Input');
subplot(1,3,2), imshow(g, []), title('Mask response');
subplot(1,3,3), imshow(imdilate(bw, strel('disk',4))), title('Detected point');

% Q2: diagonal lines using both diagonal masks
I = im2double(imread('Wirebond.png'));
m1 = [-1 -1 2; -1 2 -1; 2 -1 -1];
m2 = fliplr(m1);
r1 = max(imfilter(I, m1, 'symmetric'), 0);
r2 = max(imfilter(I, m2, 'symmetric'), 0);
R = max(r1, r2);
bw = R > 0.4 * max(R(:));
figure, subplot(1,4,1), imshow(I), title('Input');
subplot(1,4,2), imshow(r1, []), title('+45 mask');
subplot(1,4,3), imshow(r2, []), title('-45 mask');
subplot(1,4,4), imshow(bw), title('Diagonals');

% Q3: Prewitt edges with automatic threshold
I = im2double(imread('Building.tif'));
hp = fspecial('prewitt');
gh = abs(imfilter(I, hp, 'symmetric'));
gv = abs(imfilter(I, hp', 'symmetric'));
bwH = imbinarize(mat2gray(gh), graythresh(mat2gray(gh)));
bwV = imbinarize(mat2gray(gv), graythresh(mat2gray(gv)));
figure, subplot(1,4,1), imshow(I), title('Input');
subplot(1,4,2), imshow(bwH), title('Horizontal');
subplot(1,4,3), imshow(bwV), title('Vertical');
subplot(1,4,4), imshow(bwH | bwV), title('Both');

%% Question 4
P = imread('Point_Test_Lab7.tif');
W = imread('Wirebond.png');
B = imread('Building.tif');
a = edge(P, 'sobel');
b = edge(W, 'canny');
c = edge(B, 'prewitt', [], 'horizontal');
d = edge(B, 'prewitt', [], 'vertical');
figure, subplot(1,4,1), imshow(a), title('Point');
subplot(1,4,2), imshow(b), title('Wire');
subplot(1,4,3), imshow(c), title('Horizontal');
subplot(1,4,4), imshow(d), title('Vertical');
