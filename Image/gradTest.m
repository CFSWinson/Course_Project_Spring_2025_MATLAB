% 读取图像
image = imread('3.jpg'); % 示例图像，可替换为其他图像

% 确保图像是灰度图
if size(image, 3) > 1
    image = rgb2gray(image);
end

cty = edge(image,'Canny');
figure;imshow(cty);
% 定义Sobel算子作为固定滤波器
% 水平梯度滤波器
sobel_x = [-1 0 1;
           -2 0 2;
           -1 0 1];

% 垂直梯度滤波器
sobel_y = [-1 -2 -1;
            0  0  0;
            1  2  1];

% 计算梯度
gradient_x = imfilter(double(image), sobel_x, 'replicate');
gradient_y = imfilter(double(image), sobel_y, 'replicate');

% 计算梯度幅值
gradient_magnitude = sqrt(gradient_x.^2 + gradient_y.^2);
% 归一化到0-255范围
gradient_magnitude = uint8(255 * mat2gray(gradient_magnitude));

% 计算梯度方向（弧度）
gradient_direction = atan2(gradient_y, gradient_x);

% 显示结果
figure('Position', [100, 100, 1200, 800]);

subplot(2, 2, 1);
imshow(image);
title('原始图像');

subplot(2, 2, 2);
imshow(uint8(abs(gradient_x)));
title('垂直梯度 (Sobel X)');

subplot(2, 2, 3);
imshow(uint8(abs(gradient_y)));
title('水平梯度 (Sobel Y)');

subplot(2, 2, 4);
imshow(gradient_magnitude);
title('梯度幅值');

% 保存结果（可选）
% imwrite(uint8(abs(gradient_x)), 'horizontal_gradient.jpg');
% imwrite(uint8(abs(gradient_y)), 'vertical_gradient.jpg');
% imwrite(gradient_magnitude, 'gradient_magnitude.jpg');    