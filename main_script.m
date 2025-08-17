% =========================================================================
% Построение кривых в s-плоскости и их преобразование в z и sb-плоскости
% с интерактивной визуализацией.
% Разработал Макаров М.Ю.
% Версия 1.3 для пользователя.
% ОСНОВНОЙ СКРИПТ
% В 1 разделе задаются входные параметры системы.
% В 2 разделе задаются прямые в 'curves.
% В 3 разделе происходит обработка данных.
% Для работы скрипта необходимы следующие файлы : 
% FunctionToDataV2.m, StoZ.m, ZtoSb.m, UpdateFcn.m 
% Также необходимо распаковать все файлы в одну папку и выбрать 
% Current Folder папку с файлами. 
% =========================================================================

%% 1. Инициализация
clear;
clc;
close all;
% Входные параметры
T = 1;          % Период дискретизации
step = 20000;     % Количество точек для аппроксимации кривой
                  % Чем выше значение, тем глаже кривые
omega = 2*pi/T; % Частота дискретизации

%% 2. Определение кривых в s-плоскости
% -------------------------------------------------------------------------
% Определите ваши линейные кривые в этом блоке.
% Каждая кривая - это элемент 'curves'.
% Формат: { 'уравнение в виде строки', [minRe, maxRe] }
% - Для вертикальных линий используйте [0, 0].
%   Например: { 'Re - 1', [0, 0] }
%   Будет построена вертикальная линия Re == 1 
%   С диапазоном Im [-omega/2, omega/2].
% 
% - Для горизонтальных или наклонных линий, укажите диапазон по Re.
%   Например: { 'Im - 3', [-5, 5] } или { 'Im - 2 + Re', [-5, 2] }
% -------------------------------------------------------------------------

curves = {
 { 'Im ', [-100, 100] }
  
    
};   

%% 3. Вычисление и преобразование данных
numberStraight = length(curves); 
syms Re Im;
dataS = cell(numberStraight, 1);
colors = hsv(numberStraight);

fprintf('Обработка кривых...\n');

for i = 1:numberStraight
    fprintf('  Кривая %d: %s\n', i, curves{i}{1});
    f(Re,Im) = str2sym(curves{i}{1});
    rangeRe = curves{i}{2};
    data_points = FunctionToDataV2(f, rangeRe(1), rangeRe(2), Re, Im, omega, step);
    dataS{i} = {f, data_points(:,1), data_points(:,2), data_points(:,3), colors(i,:)};
end

dataZ = StoZ(dataS, T);
dataSb = ZtoSb(dataZ, T);
fprintf('Преобразования завершены.\n');
fig = figure('Name', 'Интерактивная визуализация S, Z и Sb плоскостей', ...
             'NumberTitle', 'off');
set(fig, 'Position', get(0, 'Screensize'));
axS = subplot(3,1,1); title('S-плоскость'); ylabel('Im(s)'); grid on; hold on; axis equal;
axZ = subplot(3,1,2); title('Z-плоскость'); ylabel('Im(z)'); grid on; hold on; axis equal;
axSb = subplot(3,1,3); title('Sb-плоскость (псевдо-S)'); ylabel('Im(sb)'); xlabel('Re'); grid on; hold on; axis equal;
hS = gobjects(numberStraight, 1); hZ = gobjects(numberStraight, 1); hSb = gobjects(numberStraight, 1);
hSconj = gobjects(numberStraight, 1); hZconj = gobjects(numberStraight, 1); hSbconj = gobjects(numberStraight, 1);
markerS = gobjects(numberStraight, 1); markerZ = gobjects(numberStraight, 1); markerSb = gobjects(numberStraight, 1);
markerSconj = gobjects(numberStraight, 1); markerZconj = gobjects(numberStraight, 1); markerSbconj = gobjects(numberStraight, 1);
flag_vertical = true(1,numberStraight); 

for i = 1:numberStraight
    if (abs(dataS{i}{2}(1) - dataS{i}{2}(step)) > 1E-5) 
        flag_vertical(1,i) = false; 
    end
    if dataS{i}{3}(1)==0 && dataS{i}{3}(step)==0
        flag_vertical(1,i) = true; 
    end
    line_color = dataS{i}{5};
    hS(i) = plot(axS, dataS{i}{2}, dataS{i}{3}, 'Color', line_color, 'LineWidth', 1.5, 'DisplayName', char(dataS{i}{1}));
    markerS(i) = plot(axS, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    markerSconj(i) = plot(axS, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    
    if flag_vertical(1,i) == false
        hSconj(i) = plot(axS, dataS{i}{2}, dataS{i}{4}, 'Color', line_color, 'LineWidth', 1.5, 'HandleVisibility', 'off');
    end
    hZ(i) = plot(axZ, dataZ{i}{2}, dataZ{i}{3}, 'Color', line_color, 'LineWidth', 1.5);
    markerZ(i) = plot(axZ, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    markerZconj(i) = plot(axZ, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    if flag_vertical(1,i) == false
        hZconj(i) = plot(axZ, dataZ{i}{2}, dataZ{i}{4}, 'Color', line_color, 'LineWidth', 1.5, 'HandleVisibility', 'off');
    end
    hSb(i) = plot(axSb, dataSb{i}{2}, dataSb{i}{3}, 'Color', line_color, 'LineWidth', 1.5);
    markerSb(i) = plot(axSb, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    markerSbconj(i) = plot(axSb, NaN, NaN, 'o', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'HandleVisibility', 'off');
    if flag_vertical(1,i) == false
        hSbconj(i) = plot(axSb, dataSb{i}{2}, dataSb{i}{4}, 'Color', line_color, 'LineWidth', 1.5, 'HandleVisibility', 'off');
    end
end
legend(axS, 'Location', 'northeast');
dcm = datacursormode(fig);
set(dcm, 'Enable', 'on', 'SnapToDataVertex', 'on');
set(dcm, 'UpdateFcn', {@UpdateFcn, hS, hZ, hSb, hSconj, hZconj, hSbconj, markerS, markerZ, markerSb, markerSconj, markerZconj, markerSbconj, flag_vertical, step});
disp('Готово. Нажмите на любую кривую на любом графике, чтобы активировать курсор.');