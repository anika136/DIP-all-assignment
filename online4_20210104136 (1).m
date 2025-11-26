clc; clear; close all;
img = imread('Fruit 2.jpg');

gray = rgb2gray(img);

prewitt_up=[-1 -1 -1; 0 0 0; 1 1 1];

laplacian_neg = [-1 -1 -1; -1 8 -1; -1 -1 -1];

prewitt_edges=imfilter(int(gray),prewitt_up);
laplacian_edges=imfilter(int(gray),laplacian_neg);

enhanced=double(gray)+laplacian_edges;

prewitt_edges=mat2gray(prewitt_edges);
laplacian_edges=mat2gray(laplacian_edges);
enhanced=mat2gray(enhanced);

figure;
subplot(2,2,1);
imshow(gray);

subplot(2,2,2);
imshow(prewitt_edges);

subplot(2,2,3);
imshow(laplacian_edges);

subplot(2,2,4);
imshow(enhanced);



