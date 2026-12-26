function eta = coupling_efficiency(a,b,g)
%COUPLING_EFFICIENCY  Power coupling between two elliptical Gaussian modes.
%   a, b  1/e field radii [wx wy] of the beam and of the receiving mode
%   g     misalignment: g.dx g.dy lateral offsets, g.tx g.ty tilts (rad),
%         g.dz gap between the waists, g.lambda wavelength, g.n index of the gap
%   Closed form, exact for paraxial Gaussian fields. Reflections are not included.
if nargin < 3, g = struct; end
d = struct('dx',0,'dy',0,'tx',0,'ty',0,'dz',0,'lambda',1.55,'n',1); for f = fieldnames(d)', if ~isfield(g,f{1}), g.(f{1}) = d.(f{1}); end, end
eta = one(a(1),b(1),g.dx,g.tx,g)*one(a(2),b(2),g.dy,g.ty,g);
end
function e = one(wa,wb,x0,th,g)
k = 2*pi*g.n/g.lambda; q = g.dz-1i*pi*wa^2*g.n/g.lambda;          % exp(+i k x^2/(2 q)) after the gap
A = 1/wb^2-1i*k/(2*q); B = 2*x0/wb^2+1i*k*th; C = -x0^2/wb^2;      % mode b shifted by x0, beam tilted by th
w = wa*sqrt(1+(g.dz*g.lambda/(pi*wa^2*g.n))^2);
e = abs(sqrt(pi/A)*exp(B^2/(4*A)+C))^2/(pi/2*w*wb);
end
