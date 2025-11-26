% =======================================================
% Task 2 – Bit-Plane Slicing + Noise + 3x3 Average Filter
% =======================================================

clear; clc; close all;

% ---- Input image (same as Task 1 for consistency) ----
inFile = 'Input_20210104136.jpg';   % ← keep this name consistent with Task 1 (rename with your ID)
if ~isfile(inFile)
    sample = imread('cameraman.tif'); % grayscale sample available in MATLAB
    imwrite(sample, inFile);
end
I0 = imread(inFile);
if ndims(I0) == 3
    I = rgb2gray(I0);      % allowed built-in
else
    I = I0;
end
I = uint8(I);

% ---- Bit-plane slicing (all 8 planes) ----
planes = cell(1,8);           % store logical images for display
for k = 0:7
    planes{k+1} = bitand(I, uint8(2^k)) > 0;   % allowed built-in bitand
end

% ---- Reconstruct using odd-numbered planes (1,3,5,7) ----
% Interpretation: "odd-numbered planes" = planes 1,3,5,7 (1-based).
% Those correspond to bit indices k = 0,2,4,6 (LSB=bit1).
I_recon = zeros(size(I), 'uint16');  % use wider type during accumulation
odd_bits = [0, 2, 4, 6];
for idx = 1:numel(odd_bits)
    k = odd_bits(idx);
    % Recover numeric contribution of this bit:
    % Convert logical plane -> multiply by 2^k
    I_recon = I_recon + uint16(planes{k+1}) * uint16(2^k);
end
I_recon = uint8(I_recon);    % back to 8-bit

% ---- Add salt & pepper noise (density = 0.04) ----
I_noisy = imnoise(I_recon, 'salt & pepper', 0.04);   % allowed built-in

% ---- Manual 3x3 Average Filter (mean filter) ----
% zero-padding
[rows, cols] = size(I_noisy);
P = zeros(rows+2, cols+2, 'uint8');
P(2:end-1, 2:end-1) = I_noisy;

I_filt = zeros(rows, cols, 'uint8');
for r = 1:rows
    for c = 1:cols
        s = 0;
        % Sum 3x3 neighborhood manually
        for dr = -1:1
            for dc = -1:1
                s = s + double(P(r+1+dr, c+1+dc));
            end
        end
        % Average (rounded)
        I_filt(r,c) = uint8(round(s / 9));
    end
end

% ---- Display results using subplots ----
figure('Name','Task 2 – Bit-Planes, Noise, and 3x3 Average Filter');

% Row 1: original + reconstructed
subplot(3,4,1);  imshow(I);        title('Original (Gray)');
subplot(3,4,2);  imshow(I_recon);  title('Reconstructed (Odd Planes: 1,3,5,7)');

% Row 1 continued: noisy + filtered
subplot(3,4,3);  imshow(I_noisy);  title('Salt & Pepper (d=0.04)');
subplot(3,4,4);  imshow(I_filt);   title('After 3x3 Average Filter');

% Rows 2–3: all 8 bit-planes (LSB→MSB)
for k = 1:8
    subplot(3,4,4+k); imshow(planes{k}); title(sprintf('Bit-Plane %d', k)); % 1=LSB, 8=MSB
end

% ---- Save required outputs ----
out2 = 'Output_Task2_20210104136.jpg';  % ← rename with your ID
imwrite(I_filt, out2);

fprintf('Task 2 complete.\nSaved: %s (filtered image)\n', out2);
