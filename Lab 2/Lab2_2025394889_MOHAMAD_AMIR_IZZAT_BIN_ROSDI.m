%% Question 1
clc; clear all; close all;
[treesIndexed, treesMap] = imread('trees.tif');
figure; imshow(treesIndexed, treesMap);
title('trees.tif (indexed image)');

%% Question 2
clc; close all;
figure; imshow(treesIndexed, treesMap);
title('Click each red leaf, then press Enter');
hold on;
[leafX, leafY] = ginput;
plot(leafX, leafY, 'y*', 'MarkerSize', 12, 'LineWidth', 2);
title('Red leaves marked');
numLeaves = numel(leafX);

%% Question 3
clc; close all;
treesRGB = ind2rgb(treesIndexed, treesMap);
treesDoubled = imresize(treesRGB, 2);
trees16bit = im2uint16(treesDoubled);
figure; imshow(trees16bit); title('Doubled size, 16-bit');
imwrite(trees16bit, 'trees_doubled_16bit.png');
imfinfo('trees_doubled_16bit.png')