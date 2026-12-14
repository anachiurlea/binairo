% Authors: Amish Sharma, Ana Chiurlea, Ela Sutcu, Thomas Haechler

function DisplayBinairo(Original, Solution, file, feasible)
    N = size(Original,1);
    % create a new figure
    figure;

    % keep the figure up for the drawings
    hold on;

    % configure axes
    axis equal;
    axis off;
    axis([-0.5 6.5 -0.5 7.5]);

    % fixed background size
    rectangle('Position', [-0.5 -0.5 7.5 7.5], 'FaceColor', 'w', 'EdgeColor', 'k');

    % display name and date
    time = datetime('now');
    text(3.5, 6.5, string(time), 'Color', 'k', 'FontSize', 16);
    text(0, 6.5, string(file),'Interpreter', 'none', 'Color', 'b', 'FontWeight', 'bold', 'FontSize', 16);
    
    % if the binairo is solvable
    if(feasible == true)
        % display grid to adapt to the standard size of a grid
        % We want the grid to occupy the original 0 to 6 bounds as the
        % screen size was based on this
        grid_min = 0;
        grid_max = 6;
    
        % linspace handles the math so N elements always span exactly from grid_min to grid_max
        t = linspace(grid_min, grid_max, N + 1); 
        w = (grid_max - grid_min) / N; 
        [X, Y] = meshgrid(t, t);
        plot(X, Y, 'k');
        plot(X', Y', 'k');
        
      
        
        % display numbers
        for i = 1:N
            for j = 1:N
                color = 'k';
                if isnan(Original(i,j))
                    color = 'b';
                end
                x = grid_min + (j - 0.5) * w;               
                y = grid_max - (i - 0.5) * w;
                text(x, y, num2str(Solution(i, j)),'Color', color, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 144/N);
            end
        end 
    else
         text(1, 5.5, "No Solution", 'Color', 'k', 'FontSize', 16);
    end

    [~, name, ~] = fileparts(file);
    exportgraphics(gcf, [name '.pdf']);

    hold off; 
end
