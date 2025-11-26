clc; clear;

% 1) Load RGB image (must exist in current folder)
img = imread('hello.jpg');
assert(size(img,3)==3, 'Image must be RGB.');

[rows, cols, ~] = size(img);
stripeWidth = floor(cols/5);
finalImage = uint8(255*ones(rows, cols, 3));   % white canvas

% ---------- 2) Process each of the 5 stripes ----------
for i = 1:5
    % Reserve a 1-px black border after stripes 1..4
    colStart = (i-1)*stripeWidth + 1;
    colEnd   = i*stripeWidth;

    if i < 5
        placeCols = colStart:(colEnd-1);  % stripe goes here
        borderCol = colEnd;               % single column used as the black border
    else
        placeCols = colStart:cols;        % last stripe takes the remainder
        borderCol = [];
    end

    % Extract this stripe (exact columns to paste back)
    stripe = img(:, placeCols, :);

    switch i
        case 1
            % a) Stripe 1: Red channel → threshold at 0.4 (binary), zero G,B
            stripe(:,:,2) = 0;                         % zero Green
            stripe(:,:,3) = 0;                         % zero Blue
            r = stripe(:,:,1);
            rMask = im2double(r) >= 0.4;               % threshold in [0,1]
            r(~rMask) = 0;
            r( rMask) = 255;                           % binary thresholding
            stripe(:,:,1) = r;

        case 2
            % b) Stripe 2: Green channel → inverse + Rotation 180°, zero R,B
            stripe(:,:,1) = 0;                         % zero Red
            stripe(:,:,3) = 0;                         % zero Blue
            stripe(:,:,2) = 255 - stripe(:,:,2);       % inverse Green
            stripe = rot90(stripe, 2);                 % rotate 180°

        case 3
            % c) Stripe 3: Swap Red and Green channels
            tmp = stripe(:,:,1);
            stripe(:,:,1) = stripe(:,:,2);
            stripe(:,:,2) = tmp;

        case 4
            % d) Stripe 4: nth Root (n = 2.5) to all channels
            n = 2.5;
            d = im2double(stripe);
            d = d .^ (1/n);
            stripe = im2uint8(d);

        case 5
            % e) Stripe 5: Flip vertically + power law (γ = 1.8) to all channels
            gamma = 1.8;
            stripe = flipud(stripe);
            d = im2double(stripe);
            d = d .^ gamma;
            stripe = im2uint8(d);
    end

    % ---------- 3) Reassemble with 1-px black border ----------
    finalImage(:, placeCols, :) = stripe;
    if ~isempty(borderCol)
        finalImage(:, borderCol, :) = 0;  % black border
    end
end

% ---------- 4) Save & show ----------
imwrite(finalImage, '/Users/israt123/Downloads/C2_20210104136.jpg');
imshow(finalImage); title('Final Image with Transformed Stripes');