% ================================
% Task 1 – Histogram Equalization
% ================================

clear; clc; close all;

% ---- Choose your input image (any image). ----
% Put your chosen image next to this .m file and set the filename below.
inFile = 'Input_20210104136.jpg';  % ← rename the file to match your ID
if ~isfile(inFile)
    % If the named input is missing, load any sample and save it as the required name.
    sample = imread('peppers.png'); % any RGB image available in MATLAB
    imwrite(sample, inFile);
end

I0 = imread(inFile);
if ndims(I0) == 3
    I = rgb2gray(I0);        % allowed built-in
else
    I = I0;
end
I = uint8(I);

% ---- Manually compute histogram h (0..255) ----
h = zeros(1,256);
[rows, cols] = size(I);
for r = 1:rows
    for c = 1:cols
        h(double(I(r,c)) + 1) = h(double(I(r,c)) + 1) + 1;
    end
end
N = rows*cols;

% ---- PDF and CDF (manual) ----
pdf = h / N;

cdf = zeros(1,256);
acc = 0;
for k = 1:256
    acc = acc + pdf(k);
    cdf(k) = acc;
end

% ---- Mapping: s = round((L-1)*CDF) ----
L = 256;
s = zeros(1,256,'uint8');
for k = 1:256
    s(k) = uint8(round((L-1) * cdf(k)));
end

% ---- Create equalized image using s ----
Ie = zeros(rows, cols, 'uint8');
for r = 1:rows
    for c = 1:cols
        Ie(r,c) = s(double(I(r,c)) + 1);
    end
end

% ---- Manually compute histogram H of output ----
H = zeros(1,256);
for r = 1:rows
    for c = 1:cols
        H(double(Ie(r,c)) + 1) = H(double(Ie(r,c)) + 1) + 1;
    end
end

% ---- Display with subplots ----
figure('Name','Task 1 – Histogram Equalization (Manual)');
subplot(2,2,1); imshow(I); title('Input (Grayscale)');
subplot(2,2,2); bar(0:255, h, 'BarWidth', 1); xlim([0 255]); title('Histogram of Input'); set(gca,'XTick',0:51:255);

subplot(2,2,3); imshow(Ie); title('Equalized Image');
subplot(2,2,4); bar(0:255, H, 'BarWidth', 1); xlim([0 255]); title('Histogram of Equalized'); set(gca,'XTick',0:51:255);

% ---- Save outputs ----
outFile = 'Output_Task1_20210104136.jpg';  % ← rename with your ID
imwrite(Ie, outFile);

fprintf('Task 1 complete.\nSaved: %s (equalized image)\n', outFile);
