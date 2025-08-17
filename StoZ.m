function dataZ = StoZ(dataS, T)
    numberStraight = length(dataS);
    dataZ = cell(size(dataS)); 
    for i = 1:numberStraight
        tmpS = dataS{i};
        dataZ{i}{1} = tmpS{1};
        dataZ{i}{5} = tmpS{5};
        s_positive = tmpS{2} + 1j * tmpS{3};
        z_positive = exp(s_positive * T);
        dataZ{i}{2} = real(z_positive);
        dataZ{i}{3} = imag(z_positive);
        s_negative = tmpS{2} + 1j * tmpS{4};
        z_negative = exp(s_negative * T);
        dataZ{i}{4} = imag(z_negative);
    end
end