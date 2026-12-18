clc;
clear;
close all;

% Digital Image Processing - Canny Edge Detection
% Applied to a real-estate property image

% Read the property image (keep this JPG in the Current Folder)
I = imread('real_estate_house.jpg');

% Convert RGB image to grayscale
gray = rgb2gray(I);

% Reduce small details and noise using Gaussian smoothing
blurred = imgaussfilt(gray, 2);

% Detect edges using the Canny method
edges = edge(blurred, 'Canny');

% Display all processing stages
figure('Name', 'Canny Edge Detection - Real Estate');
subplot(2,2,1);
imshow(I);
title('Original Property Image');

subplot(2,2,2);
imshow(gray);
title('Grayscale Image');

subplot(2,2,3);
imshow(blurred);
title('Gaussian Blur');

subplot(2,2,4);
imshow(edges);
title('Canny Edge Detection');

% Save the final edge map
imwrite(edges, 'canny_edges_result.png');
