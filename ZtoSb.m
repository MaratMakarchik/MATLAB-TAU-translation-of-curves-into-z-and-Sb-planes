function dataSb = ZtoSb(dataZ, T)
    numberStraight = length(dataZ);
    dataSb = cell(size(dataZ));
    for i = 1:numberStraight
        tmpZ = dataZ{i};
        dataSb{i}{1} = tmpZ{1};
        dataSb{i}{5} = tmpZ{5};
        z_positive = tmpZ{2} + 1j * tmpZ{3};
        sb_positive = (2/T) * (z_positive - 1) ./ (z_positive + 1);
        dataSb{i}{2} = real(sb_positive);
        dataSb{i}{3} = imag(sb_positive);
        z_negative = tmpZ{2} + 1j * tmpZ{4};
        sb_negative = (2/T) * (z_negative - 1) ./ (z_negative + 1);
        dataSb{i}{4} = imag(sb_negative);
    end
end