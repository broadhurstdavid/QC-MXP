function [y,mpvREF,toutlier] = REFoutlierX(y,t,isREF,config)

    yref = y(isREF);
    tref = t(isREF);
    mpvREF = median(yref);
    [~,~,toutlier] = OutlierFilter(tref,yref,'poly1',0.99);
    found = ismember(t,toutlier);
    %outliersREF = found;
    switch config.OutlierReplacementStrategy
        case 'Median'
            y(found) = median(yref);                          
        case 'NaN'
            y(found) = nan;                          
    end  
   % numOutliers = length(toutlier);

end