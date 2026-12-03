function result = guessNum()
    secret_num = randi([1, 10]);
    guess_count = 0;
    max_guesses = 5;
    result_lines = ["🎮 欢迎来到猜数字游戏！", ...
                    "我已经想好了一个 1 到 10 之间的数字，你有 5 次机会来猜它。"];

    while guess_count < max_guesses
        % 弹窗输入
        user_input = inputdlg(sprintf("第 %d 次猜测：请输入一个 1~10 的数字", guess_count + 1), ...
                              "猜数字游戏", [1 50]);
        % 用户取消或关闭窗口
        if isempty(user_input)
            result_lines(end+1) = "⚠️ 你取消了游戏。";
            result = result_lines;
            return;
        end

        guess = str2double(user_input{1});
        if isnan(guess) || guess < 1 || guess > 10
            result_lines(end+1) = "❌ 输入无效，请输入 1 到 10 之间的数字。";
            continue;
        end

        guess_count = guess_count + 1;

        if guess == secret_num
            result_lines(end+1) = sprintf("🎉 恭喜你，猜对了！你用了 %d 次猜出了数字 %d。", ...
                                          guess_count, secret_num);
            result = result_lines;
            return;
        elseif guess < secret_num
            result_lines(end+1) = sprintf("第 %d 次：猜的数字太小了。", guess_count);
        else
            result_lines(end+1) = sprintf("第 %d 次：猜的数字太大了。", guess_count);
        end
    end

    result_lines(end+1) = sprintf("😢 很遗憾，你已经用完了所有机会，正确答案是 %d。", secret_num);
    result = result_lines;
end
