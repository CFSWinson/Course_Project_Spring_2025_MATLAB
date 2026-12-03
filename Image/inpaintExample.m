% 图像修复示例 - 使用 inpaintExemplar 函数

% 读取图像
img = imread('4.jpg');
% 创建掩码，指定需要修复的区域
mask = false(size(img, 1), size(img, 2));
% 在图像中心创建一个矩形区域作为需要修复的部分
mask(500:800, 400:600) = true;

figure;

imshow(img);
title('原始图像');


subplot(1,2,1);
imshow(img.*(1-uint8(mask)));
title('修复掩码');


% 使用 inpaintExemplar 进行图像修复
inpainted_img = inpaintExemplar(img, mask);

% 显示修复结果
subplot(1,2,2);
imshow(inpainted_img);
title('修复后的图像');