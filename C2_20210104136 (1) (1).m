% ===========================================
% Lab Task: Edge Enhancement Combination
% Author: <YOUR NAME>
% ID: 20210104136
% File: C2_20210104136.m
% ===========================================
clc; clear; close all;

% 1) Read an RGB image
img = imread('hello.jpg');   % replace with any image you want
img = imresize(img, [300 300]);  % resize for consistency
R = double(img(:,:,1));
G = double(img(:,:,2));
B = double(img(:,:,3));

% ==================================================
% 2) Define Masks
% Negative Laplacian (8-neighbor)
lap_mask = [ -1 -1 -1;
             -1  8 -1;
             -1 -1 -1 ];

% Sobel
sobel_x = [-1 0 1; -2 0 2; -1 0 1];
sobel_y = [-1 -2 -1; 0 0 0; 1 2 1];

% Prewitt
prewitt_x = [-1 0 1; -1 0 1; -1 0 1];
prewitt_y = [-1 -1 -1; 0 0 0; 1 1 1];

% ==================================================
% 3) Apply operators channel-wise
% B channel → Laplacian
B_lap = imfilter(B, lap_mask);

% R channel → Sobel
Rx = imfilter(R, sobel_x);
Ry = imfilter(R, sobel_y);
R_sobel = sqrt(Rx.^2 + Ry.^2);

% G channel → Prewitt
Gx = imfilter(G, prewitt_x);
Gy = imfilter(G, prewitt_y);
G_prewitt = sqrt(Gx.^2 + Gy.^2);

% ==================================================
% 4) Derivatives
% Forward derivative on G
G_forward = [diff(G,1,2) zeros(size(G,1),1)];

% Backward derivative on R
R_backward = [zeros(size(R,1),1) diff(R,1,2)];

% Central derivative on B
B_central = zeros(size(B));
B_central(:,2:end-1) = (B(:,3:end) - B(:,1:end-2))/2;

% ==================================================
% 5) Merge channels → Edge-enhanced RGB
merged = cat(3, uint8(mat2gray(R_sobel)*255), ...
                uint8(mat2gray(G_prewitt)*255), ...
                uint8(mat2gray(B_lap)*255));

deriv_merged = cat(3, uint8(mat2gray(R_backward)*255), ...
                      uint8(mat2gray(G_forward)*255), ...
                      uint8(mat2gray(B_central)*255));

% ==================================================
% 6) Display results
figure('Name','Edge Enhancement Operators','Position',[100 100 1300 700]);
subplot(2,4,1); imshow(uint8(R)); title('Original Red');
subplot(2,4,2); imshow(uint8(R_sobel)); title('R - Sobel');
subplot(2,4,3); imshow(uint8(G_prewitt)); title('G - Prewitt');
subplot(2,4,4); imshow(uint8(B_lap)); title('B - Laplacian');

subplot(2,4,5); imshow(uint8(R_backward)); title('R - Backward Deriv');
subplot(2,4,6); imshow(uint8(G_forward)); title('G - Forward Deriv');
subplot(2,4,7); imshow(uint8(B_central)); title('B - Central Deriv');
subplot(2,4,8); imshow(merged); title('Merged Edge-Enhanced RGB');

figure;
imshow(deriv_merged); title('Merged RGB (Derivatives)');

% ==================================================
% 7) Save outputs
outFile = 'C2_20210104136.jpg';
imwrite(merged, outFile);
fprintf('Task complete. Saved: %s\n', outFile);
