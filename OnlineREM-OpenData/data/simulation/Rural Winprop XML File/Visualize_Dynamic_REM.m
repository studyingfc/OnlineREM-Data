function [XRange,YRange,Dynamic_Data,Emitter] = Visualize_Dynamic_REM(FileName)

%> 需要取一个倍数关系
xml      = xml2struct(FileName);
slot     = 1;
for t = 2 : 2 :  length(xml.Children(6).Children)
    Data     = xml.Children(6).Children(t).Children.Data;
    for i = 1 : length(Data)
        if strcmp(Data(i),'N')  & strcmp(Data(i+1),'C')
            Data(i:i+1)='0';
        end
    end
    Data                = str2num(Data);
    Dynamic_Data{slot}  = Data;
    slot                = slot+1;
end

Resol         = str2num(xml.Attributes(10).Value);
MinEast       = str2num(xml.Attributes(6).Value);
MaxEast       = str2num(xml.Attributes(4).Value);
MinNorth      = str2num(xml.Attributes(7).Value);
MaxNorth      = str2num(xml.Attributes(5).Value);
OpenStreetMap = zeros(size(Data,1),size(Data,2));
Emitter1      = ([str2num(xml.Children(4).Children(2).Attributes(1).Value)  str2num(xml.Children(4).Children(2).Attributes(3).Value)]);
Emitter{1}  = Emitter1;

try
    Emitter2      = ([str2num(xml.Children(4).Children(4).Attributes(1).Value)  str2num(xml.Children(4).Children(4).Attributes(3).Value)]);
    Emitter{2} = Emitter2;
catch
end

try
    Emitter3      = ([str2num(xml.Children(4).Children(6).Attributes(1).Value)  str2num(xml.Children(4).Children(6).Attributes(3).Value)]);
    Emitter{3} = Emitter3;
catch
end

XRange = MinNorth:Resol:MaxNorth-Resol;
YRange = MinEast:Resol:MaxEast-Resol;


end

