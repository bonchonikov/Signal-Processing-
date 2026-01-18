function r = sig_acorr(x, maxlag,normalize)

    x = x(:);
    
        N = length(x);
        mu = mean(x);
        x = x - mu;
        
        r = zeros(maxlag+1,1);
        
        gamma0 = sum(x.^2)/N;
        
        for k = 0:maxlag
            s = 0;
            for n = 1:(N-k)
                s = s + x(n)*x(n+k);
            end
            
            gamma_k = s/N;        
            r(k+1) = gamma_k/gamma0;
        end
    if normalize
        r = r/r(1);
    end
end