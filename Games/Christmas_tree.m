function result = Christmas_tree()
    % 使用 inputdlg 獲取使用者輸入
    prompt = {'請輸入您想要的聖誕樹層數（建議 3 - 10 層）：'};
    dlg_title = '🎄 聖誕樹生成器';
    num_lines = 1;
    default_ans = {'5'};
    answer = inputdlg(prompt, dlg_title, num_lines, default_ans);

    % 檢查使用者是否點擊了取消
    if isempty(answer)
        result = "⚠️ 您取消了操作。";
        return;
    end

    levels = str2double(answer{1});
    % 檢查輸入是否為有效的正整數
    if isnan(levels) || ~(levels > 0 && floor(levels) == levels)
        result = "❌ 輸入無效，請確保輸入的是一個正整數。";
        return;
    end
    
    % 初始化一個字串陣列來儲存樹的形狀
    tree_lines = strings(levels + 2, 1); % 樹冠 + 樹幹
    
    % 建立樹冠
    for i = 1:levels
        % 計算前導空格
        spaces = repmat(' ', 1, levels - i);
        % 計算星號
        stars = repmat('*', 1, 2 * i - 1);
        tree_lines(i) = [spaces, stars];
    end

    % 建立樹幹
    trunk_height = 2;
    for i = 1:trunk_height
        spaces = repmat(' ', 1, levels - 1);
        tree_lines(levels + i) = [spaces, '*'];
    end
    
    % 加入歡迎語和最終結果
    result = ["🎄 您的聖誕樹已經生成！"; "--------------------"; tree_lines];
end
