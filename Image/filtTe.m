image = imread('1.jpg');
% 确保图像是灰度图
if size(image, 3) > 1
    image = rgb2gray(image);
end

% 均值滤波
h = fspecial('average', [5 5]); % 5×5均值滤波器
blurred = imfilter(image, h, 'replicate');

% 简单锐化核
sharpen = [0 -1 0; -1 5 -1; 0 -1 0];
sharpened = imfilter(double(image), sharpen, 'replicate');

imshow([image,blurred,uint8(sharpened)]);