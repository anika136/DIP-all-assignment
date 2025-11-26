% -------- Load Images --------
img1 = imread('image1.jpeg'); 
img2 = imread('image2.jpeg');

% -------- Ensure Images are Same Size --------
[rows1, cols1, ~] = size(img1);
[rows2, cols2, ~] = size(img2);
rows = min(rows1, rows2);
cols = min(cols1, cols2);
img1 = imresize(img1, [rows cols]);
img2 = imresize(img2, [rows cols]);

% Split each image into 4 equal squares
half_r = floor(rows/2);
half_c = floor(cols/2);

% Red channel only from img1
img1_red = img1;
img1_red(:, :, 2:3) = 0;

% Green channel only from img2
img2_green = img2;
img2_green(:, :, [1 3]) = 0;

% Extract squares
part1 = img1_red(1:half_r, 1:half_c, :);          % Top-left
part6 = img2_green(1:half_r, half_c+1:end, :);   % Top-right
part7 = img2_green(half_r+1:end, 1:half_c, :);   % Bottom-left
part4 = img1_red(half_r+1:end, half_c+1:end, :); % Bottom-right

% Combine them
top_row = [part1, part6];
bottom_row = [part7, part4];
setA_output = [top_row; bottom_row];

% Show and save Set A output
figure, imshow(setA_output), title('SET A Output');
imwrite(setA_output, '/Users/israt123/Downloads/C2_20210104136.jpeg');

