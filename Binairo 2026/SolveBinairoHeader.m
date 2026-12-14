% Authors: Amish Sharma, Ana Chiurlea, Ela Sutcu, Thomas Haechler
%
% SolveBinaro  solve a Binairo/Binoxxo/BinarySudoku/Takuzu/etc.
%
%   [SOLUTION, SOLVED] = SolveBinaro(PUZZLE) solve a Binairo PUZZLE reccursively
%    by 1) checking all constrains and when not sufficient
%       2) make guess [0,1] in the first empty cell and
%           continue while valid until solution is found 
%           or backtrack to previous state
%
%   Rules
%     1. each cell is '0' or '1'.
%     2. never 3x '0' nor 3x '1' consecutive (rows or col)
%     3. each row/col contains the same numner of '0', '1'
%     4. each row/col are unique

%   Input
%     PUZZLE  n x n Grid of floats (n MUST be even), NaN defines empty case
%            
%   Output
%     SOLUTION  grid solved or last partialy solved grid
%     SOLVED    true is a full and valid solution is found
%
%   v. 8.09.2026/ca
%   v. 1.11.2026/ch, n MUST be *even*  (pair)
%   
%   Renommer ce fichier!
%

%% ------------------------------------------------------------------------------------------------------
function [grid, valid] = SolveBinairo(grid)

  % this function can call itself recursively
  %
  % 1) Try all possible direct solutions (no guess) until it converges to a stable solution or error
  % 2) If error backtrack (= back on call in the recursion) if top call the Binairo has an error
  % 3) If no error and the grid is completed -> done
  % 4) If no error (and not completed)
  %    select next empty cell and "Guess" its value by setting it to '0'
  % Check if the guess is possible 
  % if yes
  % duplicate the current grid
  % solve the new Binairo (recursive call)
  % if no (i.e. '0' returns an error,
  % set the cell to '1'
  % duplicate the current grid
  % solve the new Binairo (recursive call)
  %
  % Uses
  %    DirectValues()

end

%% ------------------------------------------------------------------------------------------------------
function [grid, ok] = DirectValues(grid, n)
% 1) Direct solution: 
%   Do until no grid change or error
%     find next empty cell 
%     check if empty cells can get '0' and/or '1'
%     if both possible -> ignore and next cell
%     if none possible -> error -> exit and backtrack
%     if '0' or '1' *exclusively* possible -> set and next cell
%   repeat 
%
% Uses
%    CheckValidMove()

end


%% ------------------------------------------------------------------------------------------------------

function ok = CheckValidMove(grid, r, c, v, n)
  % Set the chosen cell to v; 
  % Then check is the new grid is valid according to Binairo rules
  %      check row ok, col ok, unique ok
  % ok = true if valid
  %
  % Uses
  %     CheckVectorOk() for r
  %     CheckVectorOk() for c
  %     CheckVectorUniqueOk()

end


%% ------------------------------------------------------------------------------------------------------
function ok = CheckVectorOk(vector, n)

  % Check if the current vector (row or col) is valid
  % Test if a row/col has 3 indentical following cells (different than NaN) -> not ok
  % Test if the numbers of a given symbol > n/2 -> not ok
  % ok = true if valid

end


%% ------------------------------------------------------------------------------------------------------
function ok = CheckVectorUniqueOk(grid, r, c, n)

  % Check that all full rows are unique, check current row against all the other rows
  % Check that all full cols are unique, idem.

end

%% ------------------------------------------------------------------------------------------------------
function printGrid(grid)
     % print the current grid for debugging
end
