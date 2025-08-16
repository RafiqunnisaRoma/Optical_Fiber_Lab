%%Exp-5. For Graded Index Fibers: 
%a. Observe the graphical representation of acceptance angle(?a) w.r.t radius of core for different profile parameters. 
%b. Observe the graphical representation of core refractive index(n1) w.r.t. radius of core for different profile parameters. 

clc;clear;close all;
n1= 1.48;   %Core refractive index
Delta= 0.01; %Relative index difference
a= 25e-6;   %Core radius meters
n0= 1.0;    %Refractive index of air
n2= n1 *sqrt(1-2 * Delta);  %Cladding refractive index

%Profile parameters to compare
alphas= [1,2,4,10,100];

%Radial positons
num_points= 800;
r= linspace(0,a,num_points);    %radius in meters
rho= r/a;   %Normalized radius

figure;     %n(r)VS r
hold on;
for k =1:length(alphas);
    alpha= alphas(k);
    %Calculate n(r)
    n_r= n1 .*sqrt(1- 2*Delta .* (rho.^alpha));
    plot(r*1e6,n_r,'linewidth',2,'DisplayName',['\alpha= ' num2str(alpha)]);
end
xlabel('Radius r (microns)');
ylabel('Refractive index n(r)');
title('n(r) vs Radius for different \alpha');
legend('Location','southwest');
grid on;

figure;     %acceptance angle(?a)VS r
hold on;
for k =1:length(alphas);
    alpha= alphas(k);
    %Calculate n(r)
    n_r= n1 .*sqrt(1- 2*Delta .* (rho.^alpha));
    NA_r= sqrt(n_r .^2 - n2^2);
    theta_a_deg= asind(NA_r/n0);
    plot(r*1e6,theta_a_deg,'linewidth',2,'DisplayName',['\alpha= ' num2str(alpha)]);
end
xlabel('Radius r (microns)');
ylabel('Acceptance angle \theta_a(degrees)');
title('\theta_a(r) vs Radius for different \alpha');
legend('Location','southwest');
grid on;