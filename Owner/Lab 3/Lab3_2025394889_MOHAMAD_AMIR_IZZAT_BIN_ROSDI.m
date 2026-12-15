%% Question 1
clc; clear all; close all;
cameraman = imread('cameraman.tif');
figure;
for k = 0:7
    bitPlane = mod(floor(double(cameraman) / 2^k), 2);
    subplot(2, 4, k + 1);
    imshow(bitPlane, []);
    title(['Bit plane ', num2str(k)]);
end
sgtitle('Bit-plane slicing of cameraman.tif');

%% Question 2
clc; close all;
grayRock = imread('grayrock.jpg');
if size(grayRock, 3) == 3
    grayRock = rgb2gray(grayRock);
end
level = graythresh(grayRock);
rockMask = ~imbinarize(grayRock, level);
rockMask = imclose(rockMask, strel('disk', 7));
rockMask = imfill(rockMask, 'holes');
rockMask = bwareafilt(rockMask, 1);
rockOnly = grayRock;
rockOnly(~rockMask) = 0;
figure;
subplot(1, 3, 1); imshow(grayRock); title('Original');
subplot(1, 3, 2); imshow(rockMask); title('Rock mask');
subplot(1, 3, 3); imshow(rockOnly); title('Rock extracted');

%% Question 3
clc; close all;
darkBean = imread('darkbean.jpg');
if size(darkBean, 3) == 3
    darkBean = rgb2gray(darkBean);
end
brightened = imadjust(darkBean, [], [], 0.5);
enhanced = adapthisteq(brightened);
figure;
subplot(2, 2, 1); imshow(darkBean); title('Original');
subplot(2, 2, 2); imshow(enhanced); title('Enhanced');
subplot(2, 2, 3); imhist(darkBean); title('Original histogram');
subplot(2, 2, 4); imhist(enhanced); title('Enhanced histogram');