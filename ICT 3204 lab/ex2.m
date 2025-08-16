%%Exp-2. For Graded Index Fibers: 
%a. Calculate the Numerical aperture(NA), Propagation constant(?), V number and Cutoff wavelength(?c). 
%b. Observe the graphical representation of Propagation constant vs V number. 
%c. Observe the graphical representation of Wavelength (?) vs V number.

clc;clear;close all;
%%Input Parameters
n1=1.48;    %Core refractive index
n2=1.46;    %Cladding refractive index
a= 25e-6;     %Core radious in meters(24 microns)
lambda= linspace(0.8e-6,1.6e-6,200); %Wavelength in meters
alpha=2;

%%Numerical Aperture(NA)
NA= sqrt(n1^2 - n2^2);
fprintf('Numerical Aperture(NA) = %.4f\n',NA);

%%V number
V =(2*pi*a*NA)./lambda;
%fprintf('V number = %.4f\n',V);

%Cutoff Wavelength  at V=3.518
lamda_cutoff= (2*pi*a*NA)./3.518;
fprintf('Cutoff Wavelength = %.4f nm\n',lamda_cutoff *1e9);

%%Propagation constant
% Simple classroom approximation for GRIN (g=2):
% normalized propagation constant b(V)
b = 1 - (2./V);         % linear-in-1/V GRIN approximation
b(b < 0) = 0;           % enforce physical range
b(b > 1) = 1;
%For graded index fiber the effective refractive index
n_eff= n2 + b.*(n1-n2);
%Free space wave number
k0= (2*pi) ./lambda;
%Propagation constant
beta= k0 .*n_eff;

%Display values
fprintf('Wavelength(nm)     V Number    Propagation Constant(rad/m)\n');
fprintf('-------------------------------------------------------------\n\n');
for i= 1:50:length(lambda)
    fprintf('%.2f            %.4f         %.4e\n ',lambda(i)*1e9,V(i),beta(i));
end 
%Plot propagation constant vs V number
figure;
plot(V,beta,'linewidth',4);
xlabel('V Number');
ylabel('Propagation Constant rad/m');
title('Propagation Constant vs V Number for Graded Index Fiber');
grid on;

%Plot wavelength vs V number
figure;
plot(lambda*1e9,V,'linewidth',4);
xlabel('Wavelength nm');
ylabel('V number');
title('wavelength vs V number for Graded Index Fiber');
grid on;