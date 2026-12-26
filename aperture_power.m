function p = aperture_power(w,a,d)
%APERTURE_POWER  Fraction of a Gaussian beam (1/e^2 radius w) through a hole of
%   radius a whose centre is displaced by d (default 0).
if nargin < 3 || d == 0, p = 1-exp(-2*a^2/w^2); return, end
p = integral(@(r) 4*r/w^2.*exp(-2*(r-d).^2/w^2).*besseli(0,4*r*d/w^2,1),0,a,'AbsTol',1e-12,'RelTol',1e-10);
end
