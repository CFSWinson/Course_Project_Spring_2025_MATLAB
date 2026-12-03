function result = multiplication_table()
    correct_answers = 0;
    total_rounds = 5;
    
    result_lines = ["🧠 歡迎來到乘法表問答挑戰！"];

    for i = 1:total_rounds
        num1 = randi([1, 9]);
        num2 = randi([1, 9]);
        correct_result = num1 * num2;
        
        % 透過 inputdlg 提問
        prompt = {sprintf('第 %d/%d 題: %d × %d = ?', i, total_rounds, num1, num2)};
        answer_str = inputdlg(prompt, '乘法挑戰', [1 50]);

        % 檢查使用者是否取消
        if isempty(answer_str)
            result_lines(end+1) = "⚠️ 您中途退出了遊戲。";
            result = result_lines;
            return;
        end

        answer = str2double(answer_str{1});
        
        if answer == correct_result
            result_lines(end+1) = sprintf("✅ 第 %d 題回答正確！", i);
            correct_answers = correct_answers + 1;
        else
            result_lines(end+1) = sprintf("❌ 第 %d 題回答錯誤，正確答案是 %d。", i, correct_result);
        end
    end
    
    result_lines(end+1) = "--------------------";
    result_lines(end+1) = sprintf("遊戲結束！您在 %d 題中答對了 %d 題。", total_rounds, correct_answers);

    % 根據答對的題目數量給出評價
    if correct_answers == total_rounds
        final_comment = "太厲害了，你全部答對，簡直是乘法表小能手！";
    elseif correct_answers >= 3
        final_comment = "表現不錯，答對了不少題目，繼續加油！";
    else
        final_comment = "還需要繼續努力哦，多練習乘法表會有進步的。";
    end
    
    result = [result_lines; "🏆 " + final_comment];
end
