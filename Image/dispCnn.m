clear; clc;

% 输入图像（5x5）
input = [
    0 0 0 0 0;
    0 0 1 0 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      0 0 1 0 0;
    0 0 1 0 0;
    0 0 0 0 0
];

% 目标输出（3x3），可通过Sobel横向卷积先生成一个，然后写死
target = [
    2 0 -2;
    3 0 -3;
    2 0 -2
];  % 对应 Sobel 横向输出

% 初始化可学习卷积核（3x3）
kernel = randn(3,3) * 0.01;

% 超参数
lr = 0.01;
epochs = 10000;
kernel_history = zeros(3,3,epochs);

% 卷积输出尺寸
[H, W] = size(input);
kh = 3; kw = 3;
outH = H - kh + 1;
outW = W - kw + 1;

% 训练循环
for epoch = 1:epochs
    % 前向传播：滑动窗口卷积
    output = zeros(outH, outW);
    for i = 1:outH
        for j = 1:outW
            region = input(i:i+kh-1, j:j+kw-1);
            output(i,j) = sum(sum(region .* kernel));
        end
    end

    % 误差和损失
    error = output - target;
    loss = sum(error(:).^2);

    % 梯度计算：对每个kernel元素求偏导
    grad = zeros(kh, kw);
    for i = 1:outH
        for j = 1:outW
            region = input(i:i+kh-1, j:j+kw-1);
            grad = grad + error(i,j) * region;  % dL/dK = error * input region
        end
    end

    % 梯度下降更新kernel
    kernel = kernel - lr * grad;

    % 保存kernel状态
    kernel_history(:,:,epoch) = kernel;

    % 打印loss
    fprintf("Epoch %d, Loss = %.4f\n", epoch, loss);
end

% 可视化卷积核学习过程
figure;
for i = 1:epochs
    imagesc(kernel_history(:,:,i));
    colorbar;
    title(['Epoch ', num2str(i)]);
    pause(0.3);
end
