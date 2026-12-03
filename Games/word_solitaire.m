function result = word_solitaire()
    result_lines = ["✍️ 歡迎來到詞語接龍遊戲！", "請輸入一個詞語開始遊戲。"];

    % 獲取第一個詞語
    answer = inputdlg({'請輸入一個詞語開始：'}, '詞語接龍', [1 50]);

    if isempty(answer)
        result = [result_lines; "⚠️ 您取消了遊戲。"];
        return;
    end
    
    word = strtrim(answer{1});
    if isempty(word)
        result = [result_lines; "❌ 輸入為空，遊戲結束。"];
        return;
    end

    result_lines(end+1) = sprintf("遊戲開始，第一個詞是【%s】。", word);
    
    % 開始迴圈接龍
    while true
        last_letter = word(end);
        
        prompt = {sprintf('請輸入以「%s」開頭的詞語：', last_letter)};
        answer = inputdlg(prompt, '詞語接龍', [1 50], {last_letter}); % 提示下一個詞的開頭

        if isempty(answer)
            result_lines(end+1) = "⚠️ 您中途退出了遊戲。";
            result = result_lines;
            return;
        end
        
        next_word = strtrim(answer{1});

        if isempty(next_word)
            result_lines(end+1) = "❌ 輸入為空，遊戲結束。";
            break;
        elseif lower(next_word(1)) ~= lower(last_letter) % 忽略大小寫進行比較
            result_lines(end+1) = sprintf("❌【%s】不符合接龍規則，遊戲結束。", next_word);
            break;
        else
            word = next_word;
            result_lines(end+1) = sprintf("✔️ 接龍成功！當前詞語是:【%s】", word);
        end
    end
    
    result = result_lines;
end
