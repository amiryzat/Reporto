%% CSC566 | Full-Color Image Processing
% Name: MOHAMAD AMIR IZZAT BIN ROSDI | Student ID: 2025394889 | Class: CDCS230 6B
% Lab 9 submission. Edited setting: maskSize (line 52). Based on the lecturer script.
%
% Save this file to your MATLAB Current Folder and run it once. Then change
% the settings in each activity, rerun, and record what happens. The script
% uses base MATLAB and includes a generated test image.

%% 1. Read an RGB pixel vector (20 minutes)
% MATLAB addresses a pixel as (row, column), corresponding to (y, x)
% on the slide. The vector contains red, green and blue in that order.
% Run once with "photo", then with "test". Change row and column to sample
% both sides of the vertical color boundary in the test image. Record the
% two RGB vectors and grayscale values. Predict what the filter will do
% at the boundary in the grayscale image and in the RGB image.

imageChoice = 'photo';             % 'photo' or 'test'
row = 100;
column = 160;                      % Try 145 and 175 in the test image

if strcmp(imageChoice, 'photo') && exist('peppers.png', 'file') == 2
    rgb = double(imread('peppers.png')) / 255;
    imageLabel = 'peppers.png';
else
    % The two halves have almost equal weighted grayscale values.
    rgb = zeros(240, 320, 3);
    rgb(:, 1:160, 1) = 0.90;
    rgb(:, 161:end, 2) = 0.46;
    imageLabel = 'two-color test image';
end

red = rgb(:, :, 1);
green = rgb(:, :, 2);
blue = rgb(:, :, 3);
gray = 0.299 * red + 0.587 * green + 0.114 * blue;
[height, width, ~] = size(rgb);
assert(row >= 1 && row <= height && column >= 1 && column <= width, ...
    'Choose a row and column inside the image.');

pixel = reshape(rgb(row, column, :), 3, 1);
fprintf('\n%s | row %d, column %d\n', imageLabel, row, column);
fprintf('RGB vector: [%.4f; %.4f; %.4f]\n', pixel(1), pixel(2), pixel(3));
fprintf('Grayscale value: %.4f\n', gray(row, column));

%% 2. Apply the same spatial mask to grayscale and RGB (35 minutes)
% Compare mask sizes 3 and 15. Keep the pixel coordinates the same, near
% an edge. Record the filtered RGB vector for each size and describe what
% changes at the edge. For the test image, inspect column 160.
% The mask averages a square neighborhood. At the image borders, the
% nearest edge pixel is repeated to keep the output the same size.

maskSize = 15;                       % Try 15 for the second run
assert(maskSize >= 1 && mod(maskSize, 2) == 1, ...
    'Choose a positive odd mask size.');
mask = ones(maskSize, maskSize) / maskSize^2;
radius = floor(maskSize / 2);
rows = min(max((1 - radius):(height + radius), 1), height);
columns = min(max((1 - radius):(width + radius), 1), width);

graySmoothed = conv2(gray(rows, columns), mask, 'valid');
rgbSmoothed = convn(rgb(rows, columns, :), mask, 'valid');

filteredPixel = reshape(rgbSmoothed(row, column, :), 3, 1);
fprintf('%d-by-%d mask\n', maskSize, maskSize);
fprintf('Filtered RGB: [%.4f; %.4f; %.4f]\n', ...
    filteredPixel(1), filteredPixel(2), filteredPixel(3));
fprintf('Filtered grayscale value: %.4f\n', graySmoothed(row, column));

figure(1);
clf;
subplot(2, 2, 1);
showLabImage(rgb, ['Original RGB | ' imageLabel]);
hold on;
plot(column, row, 'w+', 'MarkerSize', 12, 'LineWidth', 1.5);
hold off;
subplot(2, 2, 2);
showLabImage(rgbSmoothed, sprintf('RGB averaged | %d x %d', maskSize, maskSize));
subplot(2, 2, 3);
showLabImage(gray, 'Original grayscale');
subplot(2, 2, 4);
showLabImage(graySmoothed, 'Grayscale averaged');

%% 3. Compare two ways of filtering the RGB image (35 minutes)
% The RGB mask on slide 37 spans the three color planes. The same 2-D
% coefficients act on each plane independently. Verify this by applying
% the 2-D mask separately to red, green and blue, then stacking the planes.
% Next, use the red-only result to explain what happens when the channels
% are treated differently. Inspect the boundary of the test image and one
% visible edge in the photo. Save the comparison for your submission.

redSmoothed = conv2(red(rows, columns), mask, 'valid');
greenSmoothed = conv2(green(rows, columns), mask, 'valid');
blueSmoothed = conv2(blue(rows, columns), mask, 'valid');
rgbFromPlanes = cat(3, redSmoothed, greenSmoothed, blueSmoothed);
redOnly = cat(3, redSmoothed, green, blue);
maxDifference = max(abs(rgbSmoothed(:) - rgbFromPlanes(:)));
fprintf('Maximum difference, whole RGB vs. separate planes: %.3g\n', maxDifference);

figure(2);
clf;
subplot(1, 3, 1);
showLabImage(rgb, 'Original RGB');
subplot(1, 3, 2);
showLabImage(rgbFromPlanes, 'All three channels averaged');
subplot(1, 3, 3);
showLabImage(redOnly, 'Red channel averaged');

%% 4. Submit your evidence (30 minutes)
% Submit your edited script and two labelled figures. Use Figure 1 with
% the test image and Figure 2 with the photo, or use the test image for
% both figures if peppers.png is unavailable. Include a short response:
%   1. Record the RGB and grayscale values for one pixel on each side of
%      the test boundary. Explain why that boundary looks different in RGB
%      and grayscale.
%   2. At row 100, column 160 of the test image, compare the original RGB
%      vector with the results from the 3-by-3 and 15-by-15 masks.
%   3. Report the maximum difference between the two all-channel
%      implementations. Explain why it should be close to zero, then
%      describe one visible effect of averaging the red channel alone.

function showLabImage(values, caption)
    if ismatrix(values)
        values = repmat(values, [1, 1, 3]);
    end
    image(min(max(values, 0), 1));
    axis image off;
    title(caption, 'Interpreter', 'none');
end
