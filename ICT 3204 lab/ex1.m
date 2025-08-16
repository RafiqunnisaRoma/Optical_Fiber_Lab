%step index fiber
%%a) Calculate the Numerical aperture(NA), Propagation constant(?), V number and Cutoff wavelength(?c). 
%b) Observe the graphical representation of Propagation constant vs V number. 
%c) Observe the graphical representation of Wavelength (?) vs V number.

clc;clear;close all;
%%Input Parameters
n1=1.48;    %Core refractive index
n2=1.46;    %Cladding refractive index
a= 4.5e-6;     %Core radious in meters(4.1 microns)
lamda= linspace(0.8e-6,1.6e-6,300); %Wavelength in meters(3550nm)
%lamda= 3.55e-6; %for single mode

%%1 Numerical Aperture(NA)
NA= sqrt(n1^2 - n2^2);
fprintf('Numerical Aperture(NA) = %.4f\n',NA);

%%2 V number
V_number=(2*pi*a./lamda)*NA;
%fprintf('V number = %.4f\n',V_number);

%3 Calculate normalized propagation constant b
%Golge formula 
b= (1.1428- 0.996 ./V_number).^2;
b(V_number <= 1.5)=0; %Golge formula valid for V>1.5

%4 Wavelength dependent neff
n_eff= sqrt(b.*(n1^2 - n2^2)+ n2^2);

%%5 Propagation Constant for core Beta
beta= (2*pi./lamda).*n_eff;
%fprintf('Propagation Constant = %.5e rad/m\n',beta);

% Cutoff wavelength for single mode
lambda_cutoff = (2*pi*a*NA)/2.405;
fprintf('Cutoff wavelength = %.4f nm\n',lambda_cutoff*1e9);

%%Check if fiber is single mode (V<2.405)
if V_number <2.405
    fprintf('This is a single-mode fiber .\n');
else
    fprintf('This is a multi-mode fiber .\n');
end
%Display values
fprintf('Wavelength(nm)     V Number    Propagation Constant(rad/m)\n');
fprintf('-------------------------------------------------------------\n\n');
for i= 1:50:length(lamda)
    fprintf('%.2f            %.4f         %.4e\n ',lamda(i)*1e9,V_number(i),beta(i));
end
%Plot propagation constant vs V number
figure;
plot(V_number,beta,'linewidth',4);
xlabel('V Number');
ylabel('Propagation Constant rad/m');
title('Propation Constant vs V Number');
grid on;

%Plot wavelength vs V number
figure;
plot(lamda*1e9,V_number,'linewidth',4);
xlabel('Wavelength nm');
ylabel('V number');
title('wavelength vs V number');
grid on;