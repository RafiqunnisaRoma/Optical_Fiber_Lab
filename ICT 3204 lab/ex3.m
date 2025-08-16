%%Exp-3. For Step Index Fibers: 
%a) Calculate the Acceptance angle(?a). 
%b) Calculate the waveguide dispersion at given wavelength and plot of waveguide dispersion vs wavelength(?).

clc;clear;close all;
%%Input Parameters
n1=1.47;    %Core refractive index
n2=1.46;    %Cladding refractive index
a= 4.5e-6;     %Core radious in meters
lambda= linspace(1.2e-6,1.6e-6,200); %Wavelength in meters
c= 3e8;            %Speed of light m/s

%%Numerical Aperture(NA)
NA= sqrt(n1^2 - n2^2);
fprintf('Numerical Aperture(NA) = %.4f\n',NA);

%Acceptance angle(?a)
acceptance_angle= asind(NA);
fprintf('Acceptance angle = %.4f degrees\n',acceptance_angle);

%%V number :Normalized Frequency
V =(2*pi*a.*NA)./lambda;

%Effective index for LP01 mode
%Normalized propagation constant
%Golge formula 
b= (1.1428- 0.996./V).^2;
b(V<=1.5) =0;       %Golge formula valid for V>1.5
%Wavelength dependent neff
n_eff= sqrt(b.*(n1^2- n2^2) + n2^2);

% 2nd derivative of beta wrt lamda
d2neff_dlambda2= gradient(gradient(n_eff,lambda),lambda);
%Waveguide dispersion in ps/km-nm 10^12/10^9-3
Dw= -(lambda .* d2neff_dlambda2)./c *1e6 ;

%Display
lambda_given= 1.55e-6;
[~, idx]= min(abs(lambda-lambda_given));
fprintf('Waveguide Dispersion at %.2f µm= %.6f ps/nm.km \n',lambda_given*1e6,Dw(idx));

figure;
plot(lambda *1e6,Dw,'linewidth',2);
xlabel('Wavelength (\mum)');
ylabel('Waveguide dispersion (ps/km.nm)');
title('waveguide dispersion vs wavelength for step index fiber');
grid on;