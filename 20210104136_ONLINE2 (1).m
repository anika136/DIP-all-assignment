clc; clear; close all;


img = imread('Flower.jpg');
assert(size(img,3)==3, 'Image must be RGB.');
img = imresize(img, [300 300]);

noisy = imnoise(img, 'salt & pepper', 0.10);


gray  = rgb2gray(noisy);


red = noisy(:,:,1);

figure('Name','Task 2 – Bit-Planes, Noise, and 3x3 Average Filter');
subplot(2,3,1);imshow(img);
subplot(2,3,2);imshow(noisy);
subplot(2,3,3); imshow(gray);
subplot(2,3,4);imshow(red);