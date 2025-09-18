clear;clc
fprintf('F(t)=a*t^3+b*t^2+c*t-d\n'); % функция в формате F(t)=a*t^3+b*t^2+c*t-d
e= inputNumber('\nВведите значение точность e: ');
a= inputNumber('Введите число a: ');
b= inputNumber('Введите число b: ');
c= inputNumber('Введите число c: ');
d= inputNumber('Введите число d: ');
F =@(t)(a.*t.^3+b.*t.^2+c.*t-d);
%%
while (1)
    A = inputNumber('Введите минимальное значение A: ');
    if (F(A)>0)
        disp('Функция должна быть меньше нуля при аргумент A')
    else
        break;
    end
end
while (1)
    B = inputNumber('Введите махмальное значение B: ');
    if (F(B)<0)
        disp('Функция должна быть больше нуля при аргументе B')
    else
        break;
    end
end
%%
t= A:0.01:B;
y =F(t);
plot(t,y,'b+')
title('y/t по итервале A:B')
xlabel('t')
ylabel('y')
grid on;
t0 = (A+B)/2;
a1 = 3*a;
b1 = 2*b;
l=1/(a1*t0^2+b1*t0+c);

while abs(t0) >= e

    t0 = t0 - l*F(t0);

    fprintf('\n/--------------------\\\n');
    fprintf('|  t0    |    F(t0)  |\n');
    fprintf('|--------|-----------|\n');
    
    fprintf('|%7.3f|%12.4f|\n',t0,F(t0));
   
    fprintf('\\--------------------/\n');
end
fprintf('\nПриближенный корень= %.3f',t0)
disp(' ')

