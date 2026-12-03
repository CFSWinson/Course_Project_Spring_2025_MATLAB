function result = Magic_potions()
    result_lines = ["🧪 歡迎來到魔法藥水調配遊戲！"];
    
    ingredients = {'火焰花', '冰霜葉', '月光草'};
    
    % 讓使用者選擇第一種原料
    [choice1_idx, is_ok1] = listdlg('PromptString', '請選擇第一種原料：', ...
                                   'SelectionMode', 'single', ...
                                   'ListString', ingredients, ...
                                   'Name', '魔法藥水調配');
    % 檢查使用者是否取消
    if ~is_ok1
        result = [result_lines; "⚠️ 您取消了操作。"];
        return;
    end
    
    % 讓使用者選擇第二種原料
    [choice2_idx, is_ok2] = listdlg('PromptString', '請選擇第二種原料：', ...
                                   'SelectionMode', 'single', ...
                                   'ListString', ingredients, ...
                                   'Name', '魔法藥水調配');
    if ~is_ok2
        result = [result_lines; "⚠️ 您取消了操作。"];
        return;
    end

    result_lines(end+1) = sprintf("您選擇了【%s】和【%s】。", ingredients{choice1_idx}, ingredients{choice2_idx});
    result_lines(end+1) = "--------------------";

    % 根據不同的原料組合輸出結果
    % 使用集合（陣列排序後）來判斷，減少重複的 if 條件
    choices = sort([choice1_idx, choice2_idx]);
    
    if isequal(choices, [1, 2]) % 火焰花 + 冰霜葉
        potion_result = "你調配出了【冰火交融藥水】，它能賦予你同時操控火焰和冰霜的力量！";
    elseif isequal(choices, [1, 3]) % 火焰花 + 月光草
        potion_result = "你調配出了【熾熱月光藥水】，能讓你在夜晚散發出熾熱的光芒！";
    elseif isequal(choices, [2, 3]) % 冰霜葉 + 月光草
        potion_result = "你調配出了【冰霜月光藥水】，能讓你在月光下瞬間冰凍敵人！";
    elseif isequal(choices, [1, 1]) % 火焰花 + 火焰花
        potion_result = "你調配出了【超級火焰藥水】，擁有強大的火焰攻擊能力！";
    elseif isequal(choices, [2, 2]) % 冰霜葉 + 冰霜葉
        potion_result = "你調配出了【絕對冰霜藥水】，能讓周圍的一切都被冰霜覆蓋！";
    elseif isequal(choices, [3, 3]) % 月光草 + 月光草
        potion_result = "你調配出了【神秘月光藥水】，能開啟神秘的月光通道！";
    end
    
    result = [result_lines; "✨ " + potion_result];
end
