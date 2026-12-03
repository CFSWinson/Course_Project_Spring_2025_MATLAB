function result = Games(levels)

    switch(levels)
        case 1
            result = guessNum();
        case 2
            result = Christmas_tree();
        case 3
            result = Magic_potions();
        case 4
            result = multiplication_table();
        case 5
            result = word_solitaire();
        case 0
            result = '退出游戏模块';
        otherwise
            result = '游戏编号无效';
    end


end

