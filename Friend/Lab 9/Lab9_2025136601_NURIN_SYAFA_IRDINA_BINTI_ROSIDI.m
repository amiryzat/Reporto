%% Question 1
% Q1: pixel values on the two sides of the colour boundary
red = [0.90*ones(240,160) zeros(240,160)];
green = [zeros(240,160) 0.46*ones(240,160)];
test = cat(3, red, green, zeros(240,320));
gray = 0.299*red + 0.587*green;
col = [145; 175];
values = [col squeeze(test(100,col,:)) gray(100,col)'];
disp(array2table(values, 'VariableNames', {'Column','R','G','B','Gray'}))
figure, montage({test, repmat(gray,[1 1 3])}, 'BorderSize', 10, 'BackgroundColor', 'w')
title('RGB (left) and grayscale (right)')

%% Question 2
% Q2: averaging with fspecial and imfilter, mask sizes 3 and 15
fprintf('original RGB: %.4f %.4f %.4f  gray: %.4f\n', test(100,160,:), gray(100,160))
sizes = [3 15];
figure
for k = 1:2
    n = sizes(k); h = fspecial('average', n);
    C = imfilter(test, h, 'replicate');
    G = imfilter(gray, h, 'replicate');
    fprintf('n = %2d  RGB: %.4f %.4f %.4f  gray: %.4f\n', n, C(100,160,:), G(100,160))
    subplot(2,2,k), imshow(C(81:120,141:180,:)), title(sprintf('RGB %dx%d', n, n))
    subplot(2,2,k+2), imshow(G(81:120,141:180)), title(sprintf('Grayscale %dx%d', n, n))
end

%% Question 3
% Q3: all three channels versus red only, 11x11 average
P = im2double(imread('peppers.png'));
h = fspecial('average', 11);
whole = imfilter(P, h, 'replicate');
byPlane = P;
for k = 1:3
    byPlane(:,:,k) = imfilter(P(:,:,k), h, 'replicate');
end
fprintf('max difference = %g\n', max(abs(whole - byPlane), [], 'all'))
redOnly = P;
redOnly(:,:,1) = byPlane(:,:,1);
figure, montage({whole, redOnly}, 'BorderSize', 10, 'BackgroundColor', 'w')
title('All channels filtered (left) and red only (right)')
