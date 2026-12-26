assert(abs(coupling_efficiency([2 2],[2 2])-1) < 1e-12 && abs(coupling_efficiency([2 1],[1 1])-0.8) < 1e-12,'mode mismatch 2ab/(a^2+b^2)');
assert(abs(coupling_efficiency([2 2],[2 2],struct('dx',1.3))-exp(-1.3^2/4)) < 1e-12,'offset');
assert(abs(coupling_efficiency([2 2],[2 2],struct('tx',0.1))-exp(-(pi*2*0.1/1.55)^2)) < 1e-12,'tilt');
zr = pi*4/1.55; assert(abs(coupling_efficiency([2 2],[2 2],struct('dz',5))-1/(1+(5/(2*zr))^2)) < 1e-12,'gap');
% everything at once against numerical integration of the fields
g = struct('dx',0.6,'dy',-0.4,'tx',0.08,'ty',-0.05,'dz',4,'lambda',1.55,'n',1); x = linspace(-15,15,1201); k = 2*pi/1.55; E = cell(1,2); w = [2 1.4]; v = [1.5 1.1]; o = [0.6 -0.4]; t = [0.08 -0.05];
for j = 1:2, q = 4-1i*pi*w(j)^2/1.55; a = exp(1i*k*x.^2/(2*q)+1i*k*t(j)*x); b = exp(-(x-o(j)).^2/v(j)^2); E{1,j} = a; F{j} = b; end %#ok<SAGROW>
assert(abs(overlap_numeric(E{2}.'*E{1},F{2}.'*F{1})-coupling_efficiency(w,v,g)) < 1e-9,'numeric overlap');
[X,Y] = meshgrid(linspace(-6,6,3001)); I = exp(-2*(X.^2+Y.^2)/1.5^2); assert(abs(sum(I(hypot(X-0.8,Y) < 1.1))/sum(I(:))-aperture_power(1.5,1.1,0.8)) < 1e-3,'aperture');
assert(abs(aperture_power(1.5,1.1,1e-6)-aperture_power(1.5,1.1)) < 1e-9,'centred limit'); disp('PASS gaussian-beam-coupling');
