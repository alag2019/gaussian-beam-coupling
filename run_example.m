% Lensed fibre (spot radius 1.5 um) to a waveguide mode of 1.2 x 0.9 um: tolerances.
clear; close all; a = [1.5 1.5]; b = [1.2 0.9]; g = struct('lambda',1.55); fprintf('best coupling %.3f (%.2f dB)\n',coupling_efficiency(a,b),10*log10(coupling_efficiency(a,b)));
v = {linspace(-2,2,101),linspace(0,15,101),linspace(-20,20,101)}; nm = {'dx','dz','tx'}; lb = {'lateral offset (\mum)','gap (\mum)','tilt (deg)'}; figure('Color','w','Position',[100 100 950 300]);
for j = 1:3, e = zeros(1,101); for i = 1:101, h = g; h.(nm{j}) = v{j}(i)*(1+(j == 3)*(pi/180-1)); e(i) = coupling_efficiency(a,b,h); end
    subplot(1,3,j); plot(v{j},10*log10(e),'LineWidth',1.4); grid on; xlabel(lb{j}); ylabel('coupling (dB)'); end
saveas(gcf,'example.png'); fprintf('power of a 50 um beam through a 50 um hole: %.4f centred, %.4f with 20 um offset\n',aperture_power(50,50),aperture_power(50,50,20));
