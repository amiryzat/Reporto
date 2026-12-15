%% Question 1
% Q1: RGB vector and grayscale value on both sides of the boundary
rgb = zeros(240, 320, 3);
rgb(:, 1:160, 1) = 0.90;
rgb(:, 161:end, 2) = 0.46;
gray = 0.299*rgb(:,:,1) + 0.587*rgb(:,:,2) + 0.114*rgb(:,:,3);
for c = [145 175]
    fprintf('Column %d: RGB = [%.4f %.4f %.4f], gray = %.4f\n', c, rgb(100,c,:), gray(100,c));
end
figure, subplot(1,2,1), imshow(rgb), title('Original RGB');
subplot(1,2,2), imshow(gray), title('Original grayscale');

%% Question 2
% Q2: 3x3 and 15x15 averaging masks on RGB and grayscale
fprintf('Original: RGB = [%.4f %.4f %.4f], gray = %.4f\n', rgb(100,160,:), gray(100,160));
figure, subplot(2,3,1), imshow(rgb), title('RGB original');
subplot(2,3,4), imshow(gray), title('Gray original');
k = 2;
for n = [3 15]
    mask = ones(n)/n^2; r = floor(n/2);
    rows = min(max((1-r):(240+r), 1), 240);
    cols = min(max((1-r):(320+r), 1), 320);
    rgbF = convn(rgb(rows,cols,:), mask, 'valid');
    grayF = conv2(gray(rows,cols), mask, 'valid');
    fprintf('%dx%d: RGB = [%.4f %.4f %.4f], gray = %.4f\n', n, n, rgbF(100,160,:), grayF(100,160));
    subplot(2,3,k), imshow(rgbF), title(sprintf('RGB %dx%d', n, n));
    subplot(2,3,k+3), imshow(grayF), title(sprintf('Gray %dx%d', n, n));
    k = k + 1;
end
set(findobj(gcf,'type','axes'), 'XLim', [140.5 180.5], 'YLim', [80.5 120.5]);

%% Question 3
% Q3: filtering all channels versus the red channel only
P = im2double(imread('peppers.png'));
n = 15; mask = ones(n)/n^2; r = floor(n/2);
rows = min(max((1-r):(size(P,1)+r), 1), size(P,1));
cols = min(max((1-r):(size(P,2)+r), 1), size(P,2));
wholeRGB = convn(P(rows,cols,:), mask, 'valid');
red = conv2(P(rows,cols,1), mask, 'valid');
green = conv2(P(rows,cols,2), mask, 'valid');
blue = conv2(P(rows,cols,3), mask, 'valid');
separate = cat(3, red, green, blue);
redOnly = cat(3, red, P(:,:,2), P(:,:,3));
fprintf('Maximum difference: %.3g\n', max(abs(wholeRGB(:) - separate(:))));
figure, subplot(1,3,1), imshow(P), title('Original');
subplot(1,3,2), imshow(wholeRGB), title('All channels averaged');
subplot(1,3,3), imshow(redOnly), title('Red only averaged');
