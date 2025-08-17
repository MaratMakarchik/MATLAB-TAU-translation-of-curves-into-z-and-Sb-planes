function data = FunctionToDataV2(equation,minRe,maxRe,Re,Im,omega,step)
    if minRe == 0 && maxRe == 0
        minIm = -omega/2; maxIm = omega/2;
        fun_num = matlabFunction(equation, 'Vars', {Im, Re});
        Im_values = linspace(minIm, maxIm, 200);
        Re_solutions = zeros(size(Im_values));
        Im_guess = 0; 
        for i = 1:length(Im_values)
            eq = @(Re) fun_num(Im_values(i), Re);
            Re_solutions(i) = fsolve(eq, Im_guess, optimset('Display','off'));
            Im_guess = Re_solutions(i);
        end
        Re_final = linspace(min(Re_solutions(:,1)),max(Re_solutions(:,1)),step);
        Im_final = linspace(min(Im_values),max(Im_values),step);
        data = [Re_final; Im_final;-Im_final]';
        
    else
        fun_num = matlabFunction(equation, 'Vars', {Re, Im});
        Re_values = linspace(minRe, maxRe, 200);
        Im_solutions = zeros(size(Re_values));
        Re_guess = 0; 

        for i = 1:length(Re_values)
            eq = @(Im) fun_num(Re_values(i), Im);
            Im_solutions(i) = fsolve(eq, Re_guess, optimset('Display','off'));
            Re_guess = Im_solutions(i);
        end
        count = 1;
        for i = 1:length(Re_values)
            if Im_solutions(i)>=-omega/2 && Im_solutions(i)<=omega/2
                Re_tmp(count) = Re_values(i);
                Im_tmp(count) = Im_solutions(i);
                count = count+1;
            end
        end 
        Re_final = linspace(Re_tmp(1),Re_tmp(count-1),step);
        Im_final = linspace(Im_tmp(1),Im_tmp(count-1),step);
        data = [Re_final; Im_final;-Im_final]';
    end
end



