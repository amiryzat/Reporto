%% Question 1
% Q1: detect the isolated point in Point_Test
f = im2double(imread('Point_Test_Lab7.tif'));
w = [-1 -1 -1; -1 8 -1; -1 -1 -1];
g = abs(imfilter(f, w, 'replicate'));
T = 0.9 * max(g(:));
bw = g >= T;
[r, c] = find(bw);
subplot(1,3,1), imshow(f), title('Original');
subplot(1,3,2), imshow(g, []), title('Point filter response');
subplot(1,3,3), imshow(bw), title('Thresholded point');
hold on, plot(c, r, 'ro', 'MarkerSize', 12), hold off;

%% Question 2
% Q2: detect all diagonal lines in Wirebond
W = im2double(imread('Wirebond.png'));
w45 = [-1 -1 2; -1 2 -1; 2 -1 -1];
wm45 = [2 -1 -1; -1 2 -1; -1 -1 2];
g45 = imfilter(W, w45, 'replicate');
gm45 = imfilter(W, wm45, 'replicate');
bw45 = g45 >= 0.5 * max(g45(:));
bwm45 = gm45 >= 0.5 * max(gm45(:));
subplot(1,4,1), imshow(W), title('Wirebond');
subplot(1,4,2), imshow(bw45), title('+45 lines');
subplot(1,4,3), imshow(bwm45), title('-45 lines');
subplot(1,4,4), imshow(bw45 | bwm45), title('All diagonals');

%% Question 3
% Q3: detect horizontal and vertical edges in Building
B = im2double(imread('Building.tif'));
h = fspecial('sobel');
gh = abs(imfilter(B, h, 'replicate'));
gv = abs(imfilter(B, h', 'replicate'));
bwH = gh > 0.25 * max(gh(:));
bwV = gv > 0.25 * max(gv(:));
subplot(1,4,1), imshow(B), title('Building');
subplot(1,4,2), imshow(bwH), title('Horizontal');
subplot(1,4,3), imshow(bwV), title('Vertical');
subplot(1,4,4), imshow(bwH | bwV), title('Combined');

%% Question 4
% Q4: repeat Exercises 1 to 3 using edge()
P = imread('Point_Test_Lab7.tif');
W = imread('Wirebond.png');
B = imread('Building.tif');
e1 = edge(P, 'log');
e2 = edge(W, 'roberts');
e3 = edge(B, 'sobel', [], 'horizontal');
e4 = edge(B, 'sobel', [], 'vertical');
subplot(1,4,1), imshow(e1), title('Point (LoG)');
subplot(1,4,2), imshow(e2), title('Wire (Roberts)');
subplot(1,4,3), imshow(e3), title('Horizontal');
subplot(1,4,4), imshow(e4), title('Vertical');
