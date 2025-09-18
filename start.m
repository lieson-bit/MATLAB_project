clc
h = inputdlg("Введите название программа: ");
h = string(h);

if h=="proho"
    proho
else
    while 1
    disp('такой функции нет')
    h = inputdlg("Введите название программа: ");
    break
    end
end
