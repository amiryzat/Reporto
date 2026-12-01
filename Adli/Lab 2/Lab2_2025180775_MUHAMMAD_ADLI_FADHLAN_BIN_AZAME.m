%% Question 1
[Xtrees, maptrees] = imread('trees.tif');
imshow(Xtrees, maptrees);

%% Question 2
[Xtrees, maptrees] = imread('trees.tif');
imshow(Xtrees, maptrees);
hold on
[col, row] = ginput();
plot(col, row, 'r*', 'markersize', 10);

%% Question 3
XtreesRGB = ind2rgb(Xtrees, maptrees);
resized_trees = imresize(XtreesRGB, 2);
trees_16bit = im2uint16(resized_trees);
imwrite(trees_16bit, 'trees_16bit_doubled.tif');
figure;
imshow(trees_16bit);
imfinfo('trees_16bit_doubled.tif')
title('16-bit');
