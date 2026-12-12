clear;clc;close all


SceneName = 'TEST_Multiple';
FileName  = [SceneName '.xml'];
[YRange,XRange,Dyna_REM,Emitter] = Visualize_Dynamic_REM(FileName); 


X_Norm = min(XRange);
Y_Norm = min(YRange);
XRange = XRange - min(XRange);
YRange = YRange - min(YRange);

for i = 1:length(Dyna_REM)
    currentMatrix = Dyna_REM{i}; 
    currentMatrix(currentMatrix == 0) = NaN; 
    Dyna_REM{i} = currentMatrix; 
end


%% Plotting
close all
% figure
% for t = 1 : size(Dyna_REM,2)
%    REM =  Dyna_REM{1, t};
%    imagesc(XRange,YRange,REM);colorbar;set(gca,'YDir','normal')
%    pause(0.1)
% end


%% 
for i = 1:length(Dyna_REM)
    currentMatrix = Dyna_REM{i};
    [X, Y] = meshgrid(1:size(currentMatrix, 2), 1:size(currentMatrix, 1));
    nanMask = isnan(currentMatrix);
    currentMatrix(nanMask) = griddata(X(~nanMask), Y(~nanMask), currentMatrix(~nanMask), X(nanMask), Y(nanMask), 'nearest');
    Dyna_REM{i} = currentMatrix;
end

figure
for t = 1 : size(Dyna_REM,2)
   REM =  Dyna_REM{1, t};
   imagesc(XRange,YRange,REM);colorbar;set(gca,'YDir','normal')
   pause(0.1)
end

%% MATLAB Version Save.
X_Axis = XRange;
Y_Axis = YRange;
% save(['Rural_' SceneName '.mat'],"Dyna_REM","X_Axis",'Y_Axis')

%%
%> save grid data
[Inter_x, Inter_y] = meshgrid(XRange,YRange);
Grids = [reshape(Inter_x,[],1) reshape(Inter_y,[],1)];
scatter(Grids(:,1),Grids(:,2),[],reshape( Dyna_REM{1, 1},[],1))

%> Dyna_REM in tensor format
[rows, cols] = size(Dyna_REM{1,1});
numCells = numel(Dyna_REM);

tensorData = zeros(rows, cols, numCells);

for i = 1:numCells
    tensorData(:, :, i) = Dyna_REM{1, i};
end



%% Aera Range Calculation.
Lat = 48.1459 ; 
Lon = 11.5648 ;   % Urban

% Lat = 32.43622;
% Lon = 118.10776;   % Rural

[x,y,utmzone] = deg2utm(Lat,Lon);
utmzone

% [Lat_begin,Long_begin] = utm2deg(X_Norm,Y_Norm,utmzone);
% [Lat_end,Long_end]  = utm2deg(X_Norm+1000,Y_Norm+1000,utmzone);


% Emit_X = [691196.30]; % 左侧
% Emit_Y = [5334910.27];

% Emit_X = [691920.66]; % 上侧
% Emit_Y = [5335240.09];
% 
% Emit_X = [691851.43];  % 下侧
% Emit_Y = [5334876.96];
% 
%%
Emit_X = [691287.12]; % 左侧
Emit_Y = [5335197.39];
 
Emit_X = [691723.86]; % 上侧
Emit_Y = [5335017.03];

Emit_X = [691852.05];  % 下侧
Emit_Y = [5334577.30];

[Lat_begin,Long_begin] = utm2deg(Emit_X,Emit_Y,utmzone);

