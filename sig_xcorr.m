function [r, lags] = sig_xcorr(x,y)

    x = x(:);
    y = y(:);
    
    Nx = length(x);
    Ny = length(y);
    
    lags = -(Ny-1):(Nx-1);
    r = zeros(length(lags),1);
    
    for i = 1:length(lags)
        k = lags(i);
        s = 0;
        
        n_start = max(1, 1-k);
        n_end = min(Nx,Ny-k);
        
        for n = n_start:n_end
            s = s + x(n)*conj(y(n + k));
        end
        r(i) = s;
    end
r = fliplr(r');
end
