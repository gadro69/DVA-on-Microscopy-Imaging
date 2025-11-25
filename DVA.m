function [var]=DVA(images_sequence, images_folder)

    %images_sequence should be an array of matrices. For example a 200
    %frame video of 1024x1024 pixels images will be :
    % sequence = [1024,1024,200] ; 
    %images_folder is a path

    resultsDir = fullfile(images_folder, 'Results');
    if ~exist(resultsDir, 'dir')
        mkdir(resultsDir);
    end

    tempi = 1:fix(size(images_sequence,3)/2+1);
    var = zeros(fix(size(images_sequence,3)/2+1),1);
    var1=zeros(fix(size(images_sequence,3)/2+1),1);var2=zeros(fix(size(images_sequence,3)/2+1),1);
    chi4 = zeros(fix(size(images_sequence,3)/2+1),1);
    
    %Block for computing the variance of differential images, over all
    %possible time interval available
    for t=1:fix(size(images_sequence,3)/2+1)
        x=0;
        y=0;
        n=0;
        for i=1:size(images_sequence,3)
            if i+t<=size(images_sequence,3)
                n=n+1;
                dif_Im=(images_sequence(:,:,i+t)-images_sequence(:,:,i)).^2;
                x = x+mean(dif_Im(:));
                y = y+(images_sequence(:,:,i+t)-images_sequence(:,:,i)).^2;
            end
        end
        var(t)= x/n;
        y = y / n; 
        var1(t) = mean(y(:));
        var2(t) = mean(y(:).^2)-var1(t).^2;
        chi4(t)= (var2(t))/(var1(t).^2);
    end
    [~, echoName] = fileparts(fileparts(images_folder)); 
    


    %Plot variance V(dt)
    fig = figure;
    plot(tempi, var, '-o', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'b');
    xlabel('Time interval \Delta t', 'FontSize', 12);
    ylabel('Variance', 'FontSize', 12);
    title(['Variance - ' echoName]);
    grid on;
    set(gca, 'FontSize', 11); 
    legend('Variance vs \Delta t', 'Location', 'best');
    set(gcf, 'Color', 'w'); 

    %Save plot as png
    figName = fullfile(resultsDir, ['variance_vs_dt_' echoName '.png']);
    print(fig, figName, '-dpng', '-r300');
    close(fig);

    % Save data as .mat
    matFileName = fullfile(resultsDir, ['variance_data_' echoName '.mat']);
    times = tempi;
    variance = var;
    save(matFileName, 'times', 'variance');

    %Same block for Var2
    fig2 = figure;
    plot(tempi, var2, '-s', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    xlabel('Time interval \Delta t', 'FontSize', 12);
    ylabel('Var2', 'FontSize', 12);
    title(['Var2 - ' echoName]);
    grid on;
    set(gca, 'FontSize', 11);
    legend('Var2 vs \Delta t', 'Location', 'best');
    set(gcf, 'Color', 'w');

    
    figName2 = fullfile(resultsDir, ['var2_vs_dt_' echoName '.png']);
    print(fig2, figName2, '-dpng', '-r300');
    close(fig2);

    
    matFileName2 = fullfile(resultsDir, ['data_var2_' echoName '.mat']);
    save(matFileName2, 'times', 'var2');

    %Same block for Chi4 
    fig3 = figure;
    plot(tempi, chi4, '-^', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'g');
    xlabel('Intervallo di tempo \Delta t', 'FontSize', 12);
    ylabel('\chi_4', 'FontSize', 12);
    title(['Chi4 - ' echoName]);
    grid on;
    set(gca, 'FontSize', 11);
    legend('\chi_4 vs \Delta t', 'Location', 'best');
    set(gcf, 'Color', 'w');


    figName3 = fullfile(resultsDir, ['chi4_vs_dt_' echoName '.png']);
    print(fig3, figName3, '-dpng', '-r300');
    close(fig3);


    matFileName3 = fullfile(resultsDir, ['data_chi4_' echoName '.mat']);
    save(matFileName3, 'times', 'chi4');
    
end