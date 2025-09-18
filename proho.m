clear;clc
while 1
    fprintf('\nГлавное меню:');
    fprintf('\nВыберите пункт меню\n');
    disp('1. Демонстрация работы программы');
    disp('2. Построение графика функции пользователя');
    disp('3. Информация о программе и авторе');
    disp('4. Выход');

    % Просим пользавателя ввести пункт меню, принимаем как строковую
    % переменную
    user_menu = input('Выберите номер пункта меню: ','s');
    switch user_menu
        case '1'
            Demonstration
            pause
            proho
        case '2'
            podmenu_1
        case '3'
            Information
            pause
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
