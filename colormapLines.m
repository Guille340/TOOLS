function C = colormapLines(N, varargin)

%TABLEAU_COLORS  Tableau-style color order for N lines.
%   C = TABLEAU_COLORS(N) returns N RGB colors (0..1), using the well-known
%   Tableau 20 palette. If N > 20, colors are repeated unless 'interp' is
%   specified to interpolate colors smoothly.
%
%   C = TABLEAU_COLORS(N, 'interp')  interpolates for N > 20
%   C = TABLEAU_COLORS(N, 'cycle')   repeats base 20 colors (default)
%
%   Example:
%       C = tableau_colors(12);
%       set(groot,'defaultAxesColorOrder', C);

    % --- Input checks ---
    if nargin < 1
        error('You must specify N.');
    end
    if ~isscalar(N) || N <= 0 || N ~= floor(N)
        error('N must be a positive integer.');
    end

    % default behaviour for >20 colors
    mode = 'cycle';
    if nargin >= 2
        mode = lower(varargin{1});
    end

    % Base Tableau 20 palette (RGB 0..1)
    base = [ ...
        31,119,180
        255,127,14
        44,160,44
        214,39,40
        148,103,189
        140,86,75
        227,119,194
        127,127,127
        188,189,34
        23,190,207
        174,199,232
        255,187,120
        152,223,138
        255,152,150
        197,176,213
        196,156,148
        247,182,210
        199,199,199
        219,219,141
        158,218,229 ] / 255;

    if N <= size(base,1)
        C = base(1:N,:);
        return
    end

    % --- If more requested than 20 ---
    switch mode
        case 'cycle'
            % repeat the 20 colors
            idx = mod(0:N-1, size(base,1)) + 1;
            C = base(idx,:);
            return

        case 'interp'
            % interpolate in RGB space (simple + MATLAB-compatible)
            t_base = linspace(0,1,size(base,1));
            t_new  = linspace(0,1,N);
            C = zeros(N,3);
            for k = 1:3
                C(:,k) = interp1(t_base, base(:,k), t_new, 'pchip');
            end
            C = min(max(C,0),1);
            return

        otherwise
            error('Unknown mode. Use ''cycle'' or ''interp''.');
    end
end