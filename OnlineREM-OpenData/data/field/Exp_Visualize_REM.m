clear; clc; close all

thisDir = fileparts(mfilename('fullpath'));
loaded = load(fullfile(thisDir, 'field_rss.mat'));
rss = loaded.TensorRSS;

figure;
h = slice(rss, [], [], 1:size(rss, 3));
for k = 1:length(h)
    h(k).EdgeColor = 'none';
    h(k).FaceAlpha = 0.3;
end

xticks(1:6);
xticklabels({'0','100','200','300','400','500'});
yticks(1:6);
yticklabels({'0','100','200','300','400','500'});

xlabel('X (m)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Y (m)', 'FontSize', 12, 'FontWeight', 'bold');
zlabel('Time (s)', 'FontSize', 12, 'FontWeight', 'bold');
title('Field RSS', 'FontSize', 14, 'FontWeight', 'bold');
view(3);
grid on;

clim([min(rss(:)) - 5, max(rss(:)) + 5]);

ax = gca;
ax.FontWeight = 'bold';
ax.FontSize = 12;

c = colorbar;
c.Label.String = 'RSS/dBm';
c.Label.FontSize = 12;
c.Label.FontWeight = 'bold';
