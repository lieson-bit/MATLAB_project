clear; clc;
while 1
    fprintf('\nВыберите пункт меню\n');
    disp('1. Работайте с любой функцей');
    disp('2. Работайте с функцей в виде F(t)=a.*t.^3+b.*t.^2+c.*t-d');
    disp('3. Выход');
    disp('4. Завершит работу')

    % Просим пользавателя ввести пункт меню, принимаем как строковую
    % переменную
    user_menu = input('Выберите номер пункта меню: ','s');
    switch user_menu
        case '1'
            simplePlotDialog % Вызывает script
            pause
            MainDialog % Вазврашает в script
        case '2'
            results
            pause
            MainDialog
        case '3'
            podmenu_1
        case '4'
            break
          
        otherwise
            disp('Ошибка!!!')
            disp('Введен некорректный номер пункта меню !!!')
            disp('Повторите ввод!!!')
    end
end
clc;clear;close;
disp('Работа программы завершена')

