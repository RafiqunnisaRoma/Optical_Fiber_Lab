%%Exp-4. For Graded Index Fibers: 
%a) Calculate the Acceptance angle (?a). 
%b) Calculate the waveguide dispersion at given wavelength and plot of waveguide dispersion vs wavelength(?).

clc;clear;close all;
%% Sillica GRIN fiber
n1= 1.47;   %Core refractive index
n2= 1.46;   %Cladding refractive index
a= 25e-6;   %Core radious in meters
lambda= linspace(0.8e-6, 1.8e-6,300);   %Wavelength in meters
c=3e8;      %Speed of light m/s

%%  Acceptance angle (?a).
NA= sqrt(n1^2 -n2^2);       %Numerical aperature
acceptance_angle= asind(NA);    %degrees
fprintf('Acceptance angle = %.4f\n',acceptance_angle);
%% V number
V =(2*pi*a*NA)./lambda;
%% Propagation constant
% Simple classroom approximation for GRIN (g=2):
% normalized propagation constant b(V)
b = 1 - (2./V);         % linear-in-1/V GRIN approximation
b(b < 0) = 0;           % enforce physical range
b(b > 1) = 1;
%For graded index fiber the effective refractive index
n_eff= n2 + b.*(n1-n2); %Effective index for LP01 mode
%Free space wave number
k0= (2*pi) ./lambda;
%Propagation constant
beta= k0 .*n_eff;

%% Waveguide Dispersion
% 2nd derivative of beta wrt lamda
d2B_dlamda2= gradient(gradient(beta,lambda),lambda);
%Waveguide dispersion in ps/km-nm 10^12/10^9-3
Dw= -(lambda ./c ) .* d2B_dlamda2 *1e6 ;
fprintf('Waveguide Dispersion = %.4e (ps/(nm·km)\n',min(Dw),max(Dw));

%% Display
lambda_given= 1.55e-6;
[~, idx]= min(abs(lambda-lambda_given));
fprintf('Waveguide Dispersion at %.2f µm= %.6f ps/nm.km \n',lambda_given*1e6,Dw(idx));

%% Plot
plot(lambda *1e6,Dw,'linewidth',2);
xlabel('Wavelength (nm)');
ylabel('Waveguide dispersion (ps/km.nm)');
title('waveguide dispersion vs wavelength for Sillica GRIN fiber');