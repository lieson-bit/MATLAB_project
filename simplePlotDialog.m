% Функция для организации простого диалога для построения графика
clear; clc;

fprintf('\nПостроение график функцию\n');

F = inputFun('\nВведите функию с аргументом t: F(t) = ','t'); %Введите функцию в ее правильной форме
fprintf('\nВведите диапозон, в котором будем строить график\n')

tMin= inputNumber('Нижняя граница диапазон:  '); %числовый данный
while (1)
    tMax = inputNumber('Верхняя граница диапазон:  ');
    if (tMax<=tMin )
        disp('Значение tMax должна быть больше tMin')
    else
        break;
    end
end

fprintf('\nТаблицы, показывающие координаты, используемые при построении графика\n')
fprintf('\n/--------------------\\\n');
fprintf('|  t    |    F(t)    |\n');
fprintf('|-------|------------|\n');
for t = tMin: tMax
    fprintf('|%7.3f|%12.4f|\n',t,F(t));
end
fprintf('\\--------------------/\n');

% Подготовка данных к построению графика
t = tMin: (tMax-tMin)/200: tMax; % диапозон t
y = zeros(size(t));
for i = 1 : length(t)
    y(i) = F(t(i)); % диапозон y
end
plot(t,y);
xlabel('t');
ylabel('y');

title('F(t)/t');
grid on;
pause
fprintf('\nПоиск ближайшего корня\n')
e = inputNumber('\nВведите значение точность e: ');

    A = inputNumber('Введите минимальное значение A: ');
while (1)
    B = inputNumber('Введите махмальное значение B: ');
    if (B<=A )
        disp('Значение В должна быть больше А')
    else
        break;
    end
end
%%

t0 = (A+B)/2;
iteration = 0;
h = 000001;
df = (F(t0 + h)- F(t0))/h;
fprintf('\n/--------------------\\\n');
fprintf('|  t0    |    F(t0)  |\n');
while iteration<100
    t1 = t0-F(t0)/df;
    if abs(t1-t0) < e
        x=t1;
        err = false;
        break
    end
    t0 =t1;
    
    fprintf('|--------|-----------|\n');
    
    fprintf('|%7.3f|%12.4f|\n',t0,F(t0));
   
    iteration = iteration+1;
end
if iteration == 100
    x=-1;
    err =true;
end
fprintf('\\--------------------/\n');


fprintf('\nПриближенный корень= %2.3f',t0)
t= A:0.01:B;
y =F(t);
plot(t,y,'b+')
title('y/t по итервале A:B')
xlabel('t')
ylabel('y')
grid on;
hold on;
plot(t0,F(t0), 'ok','MarkerFaceColor','k')
disp(' ')