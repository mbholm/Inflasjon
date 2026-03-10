%% RUN CODES

addpath c:\dynare\matlab
dynare RANK_taylor
dynare RANK

dynare RANK_y
dynare TANK_2_y
dynare TANK_3_y

close all; clear; clc;





%% FIGUR 1: Kostnadssjokk, taylor rule

time = (0:39)./4;


f = figure;  
f.Position = [10 10 1500 1100]; 

subplot(2,3,1)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.y_inf_*100,'k-','LineWidth',2)

t = title('Produksjon');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 2])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,4)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.omega_inf_*100,'k-','Linewidth',2)

t = title('Reallønn');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 0])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,5)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.infl_inf_*100,'k-','Linewidth',2)

t = title('Prisvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-1 7])
xticks([0 1 2 3 4 5])


subplot(2,3,6)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.winfl_inf_*100,'k-','Linewidth',2)

t = title('Lønnsvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([0 2])
xlim([0 5])
xticks([0 1 2 3 4 5])
yticks([0 0.5 1 1.5 2])
yticklabels([ "0,0" "0,5" "1,0" "1,5" "2,0"])

subplot(2,3,2)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.i_inf_*100,'k','LineWidth',2)


t = title('Nominell Rente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-3 6])
xticks([0 1 2 3 4 5])

subplot(2,3,3)
hold on
load("RANK_taylor_results.mat")
plot(time,oo_.irfs.r_inf_*100,'k','LineWidth',2)


t = title('Realrente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-5 4])
xlim([0 5])
xticks([0 1 2 3 4 5])

print('irf_taylor.eps', '-depsc')


%% FIGUR 2: Kostnadssjokk, optimal mp

time = (0:39)./4;


f = figure;  
f.Position = [10 10 1500 1100]; 

subplot(2,3,1)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.y_inf_*100,'k-','LineWidth',2)

t = title('Produksjon');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 2])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,4)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.omega_inf_*100,'k-','Linewidth',2)

t = title('Reallønn');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 0])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,5)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.infl_inf_*100,'k-','Linewidth',2)

t = title('Prisvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 6])
ylim([-1 7])
xticks([0 1 2 3 4 5])


subplot(2,3,6)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.winfl_inf_*100,'k-','Linewidth',2)

t = title('Lønnsvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([0 2])
yticks([0 0.5 1 1.5 2])
yticklabels([ "0,0" "0,5" "1,0" "1,5" "2,0"])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,2)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.i_inf_*100,'k','LineWidth',2)
t = title('Nominell Rente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-3 6])
xticks([0 1 2 3 4 5])

subplot(2,3,3)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.r_inf_*100,'k','LineWidth',2)

t = title('Realrente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-5 4])
xlim([0 5])
xticks([0 1 2 3 4 5])


print('irf_optimal.eps', '-depsc')





%% FIGUR 3: Ingen vekt på prisvekst

time = (0:39)./4;


f = figure;  
f.Position = [10 10 1500 1100]; 

subplot(2,3,1)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.y_inf_*100,'k-','LineWidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.y_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)

t = title('Produksjon');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 2])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,4)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.omega_inf_*100,'k-','Linewidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.omega_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)

t = title('Reallønn');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 0])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,5)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.infl_inf_*100,'k-','Linewidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.infl_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)

t = title('Prisvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-1 7])
xticks([0 1 2 3 4 5])


subplot(2,3,6)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.winfl_inf_*100,'k-','Linewidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.winfl_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)

t = title('Lønnsvekst');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([0 2])
yticks([0 0.5 1 1.5 2])
yticklabels([ "0,0" "0,5" "1,0" "1,5" "2,0"])
xticks([0 1 2 3 4 5])

subplot(2,3,2)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.i_inf_*100,'k','LineWidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.i_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)
legend({'Benchmark','Ingen vekt på prisvekst'},"Location","Northeast","Box","off")

t = title('Nominell Rente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-3 6])
xticks([0 1 2 3 4 5])

subplot(2,3,3)
hold on
load("RANK_results.mat")
plot(time,oo_.irfs.r_inf_*100,'k','LineWidth',2)
load("RANK_y_results.mat")
plot(time,oo_.irfs.r_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)

t = title('Realrente');
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-5 4])
xlim([0 5])
xticks([0 1 2 3 4 5])

print('irf_optimal_y.eps', '-depsc')



%% FIGUR 4: ingen vekst på prisvekst + nominell


f = figure;  
f.Position = [10 10 1500 1100]; 
subplot(2,3,1)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.y_inf_*100,'k-','LineWidth',2)
title('Produksjon')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([-6 2])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,4)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.omega_inf_*100,'k-','Linewidth',2)
title('Reallønn')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-6 0])
xticks([0 1 2 3 4 5])

subplot(2,3,5)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.infl_inf_*100,'k-','Linewidth',2)
title('Prisvekst')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-1 7])
xticks([0 1 2 3 4 5])


subplot(2,3,6)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.winfl_inf_*100,'k-','Linewidth',2)
title('Lønnsvekst')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
ylim([0 2])
yticks([0 0.5 1 1.5 2])
yticklabels([ "0,0" "0,5" "1,0" "1,5" "2,0"])
xlim([0 5])
xticks([0 1 2 3 4 5])

subplot(2,3,2)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.i_inf_*100,'k','LineWidth',2)
load("TANK_2_y_results.mat")
plot(time,oo_.irfs.i_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)
load("TANK_3_y_results.mat")
plot(time,oo_.irfs.i_inf_*100,'color',[0.9290 0.6940 0.1250],'LineWidth',2)
plot(time,zeros(length(time),1),'k--','Linewidth',0.5)
legend({'Benchmark','Noe nominell', 'Mer nominell'},"Box","off","Location","Northeast")
title('Nominell Rente')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
ylim([-3 6])
xticks([0 1 2 3 4 5])

subplot(2,3,3)
hold on
load("RANK_y_results.mat")
plot(time,oo_.irfs.r_inf_*100,'k','LineWidth',2)
load("TANK_2_y_results.mat")
plot(time,oo_.irfs.r_inf_*100,'color',[0.8500 0.3250 0.0980],'LineWidth',2)
load("TANK_3_y_results.mat")
plot(time,oo_.irfs.r_inf_*100,'color',[0.9290 0.6940 0.1250],'LineWidth',2)
plot(time,zeros(length(time),1),'k--','Linewidth',0.5)

title('Realrente')
set(gca,'Box','on','FontSize',14) 
ylabel('Prosent')
xlabel('Years')
xlim([0 5])
xticks([0 1 2 3 4 5])
ylim([-5 4])

print('irf_optimal_y_nominell.eps', '-depsc')




