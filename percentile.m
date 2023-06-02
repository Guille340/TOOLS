function px = percentile (x,p,type)

%**************************************************************************
%  px = percentile (x,p,type)
%
%  DESCRIPTION: Calculates ¦px¦, the ¦p¦ percentile [%] of an input vector
%  ¦x¦. ¦px¦ can be calculated as the nearest value to the specified 
%  percentile or as an interpolated value. ¦px¦ is what is called the
%  ¦p¦th percentile. For example, the 20th percentile (¦p¦ = 20) is the
%  value ¦px¦ below which 20% of the observations may be found.
%
%  Definition of percentile: statistical measure indicating the value
%  below which a given percentage of observations fall.
%  
%  INPUT VARIABLES
%  - x: vector of observations
%  - p: percentile rank [%]
%  - type: calculation method
%    ¬ 'near': ¦px¦ is the value of sort(x) nearest to position N*p/100.
%    ¬ 'interp': ¦px¦ is the value of sort(x) at exact position N*p/100.
%       ¦px¦ results from the interpolation between x(k) and x(k+1), where
%       k = fix(N*p/100).
%
%  OUTPUT VARIABLES
%  - xp: cell array of longitudes (one cell for each transect) [deg]
%  - yp: cell array of latitudes (one cell for each transect) [deg]
%
%  INTERNALLY CALLED FUNCTIONS
%  - None
%
%  EXAMPLE
%  Given the following group of observations ¦x¦ = [55 50 57 70 62], let's
%  calculate the 80th and 90th percentiles (¦p¦ = 80 and ¦p¦ = 90) through
%  the 2 methods available in #percentile: near and interpolated.
%
%  'Nearest Neighbour Method'
%  ¦p¦ = 80 -> ¦px¦ = 62 (*)
%              (*) Demonstration: 
%                  Sorted sample sort(x) = [50 55 57 62 70]
%                  Number of observations N = 5
%                  Percentile position round(N*p/100) = 4
%
%  ¦p¦ = 90 -> ¦px¦ = 70
%              (*) Demonstration: 
%                  Sorted sample sort(x) = [50 55 57 62 70]
%                  Number of observations N = 5
%                  Percentile position round(N*p/100) = 5
%
%  'Interpolation Method'
%  ¦p¦ = 80 -> ¦px¦ = 62 (*)
%              (*) Demonstration: 
%                  Sorted sample sort(x) = [50 55 57 62 70]
%                  Number of observations N = 5
%                  Percentile position N*p/100 = 4
%
%  ¦p¦ = 90 -> ¦px¦ = 66 (*)
%              (*) Demonstration: 
%                  Sorted sample sort(x) = [50 55 57 62 70]
%                  Number of observations N = 5
%                  Percentile position N*p/100 = 4.5
%
%  CONSIDERATIONS & LIMITATIONS
%  - When the vector of observations ¦x¦ contains just one value,
%    #percentile returns that same value.
%  - When the vector of observations ¦x¦ is empty, #percentile returns
%    NaN.
%
%  FUNCTION CALLS
%  1) px = percentile (x,p,type)
%
%  REVISION 1.1 (20 Apr 2016)
%  - Corrected subscript assignment error that happened for ¦type¦ = 
%    'Inter' when ¦x¦ had one single value (N = 1). For N = 1 #percentile
%    returns ¦px¦ = ¦x¦.
%  - Corrected subscript assignment error that happened for ¦x¦ = [] (N =
%    0). For N = 0 #percentile returns ¦px¦ = NaN.
%
%  VERSION 1.0
%  Guillermo Jimenez Arranz
%  email: gjarranz@gmail.com
%  14 Oct 2014
%
%**************************************************************************

if p<0 || p>100
    error('The percentile p must be a value between 0 and 100 [%]')
end

N = length(x); % number of elements in x
x = sort(x); % sort x in ascendent order

if ~N
    px = NaN; % the percentile is NaN when x = []
else
    switch type
        case 'near'
        % Nearest Rank (without interpolation)
            ind = round(N*p/100);
            px = x(ind);

        case 'interp'
        % Interpolated Rank
            ind = N*p/100;
            k = fix(ind);
            if ~k, k = 1; end % no extrapolation for k < 1
            a = ind - k;
            if p ~= 100 && N ~= 1
                px = x(k) + a*(x(k+1)-x(k));
            else
                px = x(N);
            end
    end
end

