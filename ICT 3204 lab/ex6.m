%%Exp-6. For Pure Silica Fibers: 
%a. Observe the graphical representation of refractive index(n) vs wavelength(?). 
%b. Observe the graphical representation of material dispersion vs wavelength(?).

clc;clear;close all;
lambda= linspace(0.3,2,1000);   %Wavelength in micrometers
c= 1e8;
%Sellmeier cofficients
B1=0.6961663; C1=0.0684043^2;
B2=0.4079426; C2=0.1162414^2;
B3=0.8974794; C3=9.896161^2;

%Graph for refractive index(n) vs wavelength(?).
n= sqrt(1+(B1*lambda.^2)./(lambda.^2 -C1)+(B2*lambda.^2)./(lambda.^2 -C2)+ (B3*lambda.^2)./(lambda.^2 -C3));

subplot(2,1,1);
plot(lambda,n);
grid on;
xlim([0.3 2]);
xlabel('Wavelength (\mum)');
ylabel('Refractive Index (n)');
title('Refractive Index vs. Wavelength');

%material dispersion 
lambda_m= lambda *1e-6;   % Convert wavelength to meters for dispersion calculation
dn2_dlambda2 = gradient(gradient(n,lambda_m),lambda_m);
D= -(lambda_m / c).* dn2_dlambda2 *1e6; 

%Graph for  material dispersion vs wavelength(?)
subplot(2,1,2);
plot(lambda_m,D,'r','linewidth',2);
grid on;
xlabel('Wavelength \lambda (\mum)');
ylabel('Material Dispersion D (ps/nm·km)');
title('Material Dispersion vs Wavelength for Pure Silica Fiber');
%xlim([0.3 2]);

