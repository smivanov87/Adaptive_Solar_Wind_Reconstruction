% 
OMNI_folder = fullfile(fileparts(pwd), 'Data');

if ~isfolder(OMNI_folder)
    mkdir(OMNI_folder);
end

if ~isfile(fullfile(OMNI_folder, 'omni2_all_years.dat'))
url = 'https://spdf.gsfc.nasa.gov/pub/data/omni/low_res_omni/omni2_all_years.dat';
filename = strcat(OMNI_folder,'/omni2_all_years.dat');
websave(filename, url);
end
load(strcat(OMNI_folder, '/omni2_all_years.dat'), '-ascii');
Tdate = datetime(omni2_all_years(:,1), 1, 1) + ...
        days(omni2_all_years(:,2)-1) + ...
        hours(omni2_all_years(:,3));

% 
Speed=omni2_all_years(270000:285000,25); %Speed((omni2_all_years(:,25)==9999))=NaN;
BxD=omni2_all_years(270000:285000,13); %BxD((omni2_all_years(:,13)==999.9))=NaN;
ByD=omni2_all_years(265000:285000,16); %ByD((omni2_all_years(:,16)==999.9))=NaN;
BzD=omni2_all_years(270000:285000,17); %BzD((omni2_all_years(:,17)==999.9))=NaN;
NpD=omni2_all_years(270000:285000,24); %NpD((omni2_all_years(:,24)==999.9))=NaN;

% plot(Speed)
% plot(BxD)
% plot(ByD)
% plot(BzD)
% plot(NpD)


'V'; ma=9999; TSg=omni2_all_years(270000:285000,39); gaps_mask2=99; SpeedF=fillgapsREGa2(Speed,ma,3,8,TSg,gaps_mask2,5,4,3000,3); %V
'Bx'; ma=999.9; TSg=omni2_all_years(270000:285000,39); gaps_mask2=99; BxF=fillgapsREGa2(BxD,ma,4,5,TSg,gaps_mask2,5,4,3000,3); %smooth 3
'By';ma=999.9; TSg=omni2_all_years(265000:285000,39); gaps_mask2=99; ByF=fillgapsREGa2(ByD,ma,4,4,TSg,gaps_mask2,5,4,5000,1); %smooth 1
'Bz';ma=999.9; TSg=omni2_all_years(270000:285000,41); gaps_mask2=99999; BzF=fillgapsREGa2(BzD,ma,4,4,TSg,gaps_mask2,4,6,3000,1); %smooth 5
'Np';ma=999.9; TSg=omni2_all_years(270000:285000,41); gaps_mask2=99999; NpF=fillgapsREGa2(NpD,ma,4,5,TSg,gaps_mask2,4,6,3000,1); %smooth 1

% plot(SpeedF)
% plot(BxF)
% figure; plot(ByF)
% plot(BzF)
% plot(NpF)


fig10=figure(10); fig10.Position=[100 100 900 1200];
hc(1)=subplot(5,1,1);
plot(SpeedF,'-k','LineWidth',1.5); hold on;
% plot(find(Speed == 9999),SpeedF(find(Speed == 9999)),'-','Color',[0.835 0.369 0],'LineWidth',1.5); hold on;
% idx = find(Speed == 9999);
% for i = 1:length(idx)
%     patch([idx(i)-0.5 idx(i)+0.5 idx(i)+0.5 idx(i)-0.5], ...
%           [0 0 800 800], ...
%           [0.75 0.75 0], ...
%           'FaceAlpha', 0.35, ...
%           'EdgeColor', 'none');
% end
patch([[1:length(SpeedF)]'; flipud([1:length(SpeedF)]')],[(Speed==9999).*800; zeros(size(Speed))], ...
      [0.75 0.75 0.75],'FaceAlpha', 0.35,'EdgeColor', 'none'); hold off;
xticks(1:1000:numel(SpeedF) );
xticklabels(string(Tdate(270000:1000:285000), 'dd-MMM-yyyy'));
xlim([8000 13000]); 
ylim([250 800]); set(gca, 'FontSize', 14); ylabel('V_{SW} [km s^{-1}]'); %xlabel('UT'); 
lgd =legend ('Reconstructed Data','Gaps', "Fontsize", 14, 'Location','northoutside','orientation','Horizontal','box', 'off');
lgd.Position(2) = lgd.Position(2) + 0.03; % Move upward
text(0.01, 0.95, '(a)','Units', 'normalized','FontSize', 14,'FontWeight', 'bold','VerticalAlignment', 'top');
xticklabels([]);

% Bx
hc(2)=subplot(5,1,2);
plot(BxF,'-k','LineWidth',1.5); hold on;
idx = find(BxD == 999.9);
for i = 1:length(idx)
    patch([idx(i)-0.5 idx(i)+0.5 idx(i)+0.5 idx(i)-0.5], ...
          [-20 -20 20 20], ...
          [0.75 0.75 0.75], ...
          'FaceAlpha', 0.35, ...
          'EdgeColor', 'none');
end
hold off
% patch([[1:length(BxF)]'; flipud([1:length(BxF)]')],[(BxD==999.9).*(20); zeros(size(BxD))-20], ...
%       [0.75 0.75 0.75],'FaceAlpha', 0.35,'EdgeColor', 'none'); hold off;
xticks(1:1000:numel(BxF) );
% xticklabels(string(Tdate(270000:1000:285000), 'dd-MMM-yyyy'));
xlim([8000 13000]); 
ylim([-10 10]); set(gca, 'FontSize', 14); ylabel('Bx GSM [nT]'); %xlabel('UT'); 
% legend ('Reconstructed Data','Gaps', "Fontsize", 14, 'Location','north','orientation','Horizontal','box', 'off');
text(0.01, 0.95, '(b)','Units', 'normalized','FontSize', 14,'FontWeight', 'bold','VerticalAlignment', 'top');
xticklabels([]);

% By
hc(3)=subplot(5,1,3);
plot(ByF,'-k','LineWidth',1.5); hold on;
idx = find(ByD == 999.9);
for i = 1:length(idx)
    patch([idx(i)-0.5 idx(i)+0.5 idx(i)+0.5 idx(i)-0.5], ...
          [-20 -20 20 20], ...
          [0.75 0.75 0.75], ...
          'FaceAlpha', 0.35, ...
          'EdgeColor', 'none');
end
hold off;
xticks(1:1000:numel(ByF) );
% xticklabels(string(Tdate(270000:1000:285000), 'dd-MMM-yyyy'));
xlim([13000 18000]); 
ylim([-10 10]); set(gca, 'FontSize', 14); ylabel('By GSM [nT]'); %xlabel('UT'); 
% legend ('Reconstructed Data','Gaps', "Fontsize", 14, 'Location','north','orientation','Horizontal','box', 'off');
text(0.01, 0.95, '(c)','Units', 'normalized','FontSize', 14,'FontWeight', 'bold','VerticalAlignment', 'top');
xticklabels([]);

% Bz
hc(4)=subplot(5,1,4);
plot(BzF,'-k','LineWidth',1.5); hold on;
idx = find(BzD == 999.9);
for i = 1:length(idx)
    patch([idx(i)-0.5 idx(i)+0.5 idx(i)+0.5 idx(i)-0.5], ...
          [-20 -20 20 20], ...
          [0.75 0.75 0.75], ...
          'FaceAlpha', 0.35, ...
          'EdgeColor', 'none');
end
hold off;
xticks(1:1000:numel(BzF) );
% xticklabels(string(Tdate(270000:1000:285000), 'dd-MMM-yyyy'));
xlim([8000 13000]); 
ylim([-10 10]); set(gca, 'FontSize', 14); ylabel('Bz GSM [nT]'); %xlabel('UT'); 
% legend ('Reconstructed Data','Gaps', "Fontsize", 14, 'Location','north','orientation','Horizontal','box', 'off');
text(0.01, 0.95, '(d)','Units', 'normalized','FontSize', 14,'FontWeight', 'bold','VerticalAlignment', 'top');
xticklabels([]);

% Np
hc(5)=subplot(5,1,5);
plot(NpF,'-k','LineWidth',1.5); hold on;
patch([[1:length(NpF)]'; flipud([1:length(NpF)]')],[(NpD==999.9).*70; zeros(size(NpD))], ...
      [0.75 0.75 0.75],'FaceAlpha', 0.35,'EdgeColor', 'none'); hold off;
hold off;
xticks(1:1000:numel(NpF) );
xticklabels(string(Tdate(270000:1000:285000), 'dd-MMM-yyyy'));
xlim([8000 13000]); 
ylim([0 70]); set(gca, 'FontSize', 14); ylabel('n [N cm^{-3}]'); %xlabel('UT'); 
% legend ('Reconstructed Data','Gaps', "Fontsize", 14, 'Location','north','orientation','Horizontal','box', 'off');
text(0.01, 0.95, '(e)','Units', 'normalized','FontSize', 14,'FontWeight', 'bold','VerticalAlignment', 'top');
% xticklabels([]);


% plot(Bx(275000:280000)); hold on;
% plot(BxF(8000:13000),'-k','LineWidth',1.5); hold off;
% 
% plot(By(276000:280000)); hold on;
% plot(ByF(14000:18000),'-k','LineWidth',1.5); hold off;
% 
% plot(Bz(275000:280000)); hold on;
% plot(BzF(8000:13000),'-k','LineWidth',1.5); hold off;


