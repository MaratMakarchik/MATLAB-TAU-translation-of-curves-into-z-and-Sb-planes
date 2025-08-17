function output_txt = UpdateFcn(~, event_obj, hS, hZ, hSb, ...
    hSconj, hZconj, hSbconj, markerS, markerZ, markerSb, ... 
    markerSconj, markerZconj, markerSbconj, flag_vertical, step)
    
    clear curve_idx flag pos x_data y_data
    clear s_re_conj z_re_conj z_re_conj
    clear s_re z_re z_re    
    set(markerS, 'Visible', 'off');
    set(markerZ, 'Visible', 'off');
    set(markerSb, 'Visible', 'off');
    set(markerSconj, 'Visible', 'off');
    set(markerZconj, 'Visible', 'off');
    set(markerSbconj, 'Visible', 'off');
    clicked_handle = get(event_obj, 'Target');
    curve_idx = find(hS == clicked_handle);
    flag = flag_vertical(1,curve_idx);
    
    if isempty(curve_idx)
        curve_idx = find(hZ == clicked_handle);
    end
    if isempty(curve_idx)
        curve_idx = find(hSb == clicked_handle);
    end
    
    if isempty(curve_idx)
        output_txt = 'Кликните по основной линии.';
        return;
    end
    pos = get(event_obj, 'Position');
    x_data = get(clicked_handle, 'XData');
    y_data = get(clicked_handle, 'YData');
    [~, data_idx] = min((x_data - pos(1)).^2 + (y_data - pos(2)).^2);
    s_re = get(hS(curve_idx), 'XData'); s_im = get(hS(curve_idx), 'YData');
    z_re = get(hZ(curve_idx), 'XData'); z_im = get(hZ(curve_idx), 'YData');
    sb_re = get(hSb(curve_idx), 'XData'); sb_im = get(hSb(curve_idx), 'YData');
    
    if flag == false
        s_re_conj = get(hSconj(curve_idx), 'XData'); s_im_conj = get(hSconj(curve_idx), 'YData');
        z_re_conj = get(hZconj(curve_idx), 'XData'); z_im_conj = get(hZconj(curve_idx), 'YData');
        sb_re_conj = get(hSbconj(curve_idx), 'XData'); sb_im_conj = get(hSbconj(curve_idx), 'YData');
    end
    
    if flag == true
        s_re_conj = get(hS(curve_idx), 'XData'); s_im_conj = get(hS(curve_idx), 'YData');
        z_re_conj = get(hZ(curve_idx), 'XData'); z_im_conj = get(hZ(curve_idx), 'YData');
        sb_re_conj = get(hSb(curve_idx), 'XData'); sb_im_conj = get(hSb(curve_idx), 'YData');
    end
    set(markerS(curve_idx), 'XData', s_re(data_idx), 'YData', s_im(data_idx), 'Visible', 'on');
    set(markerZ(curve_idx), 'XData', z_re(data_idx), 'YData', z_im(data_idx), 'Visible', 'on');
    set(markerSb(curve_idx), 'XData', sb_re(data_idx), 'YData', sb_im(data_idx), 'Visible', 'on');
    
    if flag == false
        set(markerSconj(curve_idx), 'XData', s_re_conj(data_idx), 'YData', s_im_conj(data_idx), 'Visible', 'on');
        set(markerZconj(curve_idx), 'XData', z_re_conj(data_idx), 'YData', z_im_conj(data_idx), 'Visible', 'on');
        set(markerSbconj(curve_idx), 'XData', sb_re_conj(data_idx), 'YData', sb_im_conj(data_idx), 'Visible', 'on');
    end
    
    if flag == true
        set(markerSconj(curve_idx), 'XData', s_re_conj(step - data_idx + 1), 'YData', s_im_conj(step - data_idx + 1), 'Visible', 'on');
        set(markerZconj(curve_idx), 'XData', z_re_conj(step - data_idx + 1), 'YData', z_im_conj(step - data_idx + 1), 'Visible', 'on');
        set(markerSbconj(curve_idx), 'XData', sb_re_conj(step - data_idx + 1), 'YData', sb_im_conj(step - data_idx +1), 'Visible', 'on');
    end
    output_txt = {
        ['Кривая: ', char(get(hS(curve_idx), 'DisplayName'))], ...
        '------------------',...
        sprintf('S: %.3f + %.3fi', s_re(data_idx), s_im(data_idx)), ...
        sprintf('Z: %.3f + %.3fi', z_re(data_idx), z_im(data_idx)), ...
        sprintf('Sb: %.3f + %.3fi', sb_re(data_idx), sb_im(data_idx))
    };
end