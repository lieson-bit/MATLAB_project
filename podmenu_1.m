
clear; clc;
while 1
    fprintf('Выберите дальнейшее действие:\n');
    fprintf('\n1. Расчет значений функции пользователя\n');
    disp('2. Построение графика функции');
    disp('3. Возврат в главное меню');
    disp('4. Завершение выполнения программы');
    % Просим пользавателя ввести пункт меню, принимаем как строковую
    % переменную
    user_menu = input('\nВыберите номер пункта меню: ','s');
    switch user_menu
        case '1'
            tableoutline
            pause
            podmenu_1
        case '2'
           MainDialog
        case '3'
            proho
        case '4'
            break
          
        otherwise
            clear;clc
            disp('Ошибка!!!')
            disp('Введен некорректный номер пункта меню !!!')
            disp('Повторите ввод!!!')
    end
end
clc;clear;close;
disp('Работа программы завершена')