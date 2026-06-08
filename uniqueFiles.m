function [C, ia, ic] = uniqueFiles(filePaths, varargin)

    [filePaths, equalFunc] = lInputControl(filePaths, varargin);

    nFiles = numel(filePaths);
    ia = zeros(nFiles,1);      % first-occurrence index
    ic = zeros(nFiles,1);      % index into C
    used = false(nFiles,1);    % marks files already assigned
    C = {};               % unique file list

    k = 0; % number of unique groups found

    for i = 1:nFiles
        if used(i)
            continue;
        end

        % New unique representative
        k = k + 1;
        C{k,1} = filePaths{i};
        ia(k) = i;
        ic(i) = k;
        used(i) = true;

        % Find all files equal to this one
        for j = i+1:nFiles
            if used(j), continue; end
            if equalFunc(filePaths{i}, filePaths{j})
                ic(j) = k;      % map to the representative
                used(j) = true;
            end
        end
    end

    % Trim ia to length k
    ia = ia(1:k);
end

function [filePaths, equalFunc] = lInputControl(filePaths, varargin)

    % Error control fixed arguments (filePaths)
    if ~iscell(filePaths) || ~all(cellfun(@ischar, filePaths))
        error('FILEPATHS must be a cell array of character strings.')
    end

    % Get variable input arguments
    varargin = varargin{1};
    nfixargin = 1;
    nvarargin = nargin - nfixargin;
    equalFunc = @lEqualFiles;
    if nvarargin == 1
        equalFunc = varargin{1};
    end

    % Error control variable input arguments (equalFunc)
    if ~isa(equalFunc, 'function_handle') 
        equalFunc = @lEqualFiles;
        warning(['EQUALFUNC is not a valid function handle. '...
            'EQUALFUNC = @%s will be used.'], char(equalFunc))
    end

end

function isSame = lEqualFiles(filePath1,filePath2)

    t1 = fileread(filePath1);
    t2 = fileread(filePath2);
    t1 = strrep(t1, sprintf('\r\n'), newline);
    t2 = strrep(t2, sprintf('\r\n'), newline);
    t1 = strrep(t1, sprintf('\r'), newline); % just in case
    isSame = strcmp(t1, t2);

end
