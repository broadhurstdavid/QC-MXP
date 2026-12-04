function [z,yspline,gammaVal,epsilonVal,toutliers,Report,mpv,mpvREF,toutlierREF] = OptimiseAndCorrectFeatureX(config,t,y,batch,isQC,isSample,isBlank,isRef,isOutlier,isOutlierREF)
    [z,yspline,gammaVal,epsilonVal,toutliers,Report,mpv] = OptimiseAndCorrectFeature(config,t,y,batch,isQC,isSample,isBlank,isOutlier);
    if strcmp(config.BetweenBatchCorrectionMode,'Reference')
        tempConfig = config;
        if ~strcmp(tempConfig.OutlierDetectionMethod,'Manual')
            tempConfig.OutlierDetectionMethod = 'None';
        end
         tempConfig.WithinBatchCorrectionMode = 'Median';
        z = OptimiseAndCorrectFeature(tempConfig,t,z,batch,isRef,isSample,isBlank,isOutlierREF);
    end
    if strcmp(config.BetweenBatchCorrectionMode,'Sample')
        tempConfig = config;
        tempConfig.OutlierDetectionMethod = 'None';
         tempConfig.WithinBatchCorrectionMode = 'Median';
        z = OptimiseAndCorrectFeature(tempConfig,t,z,batch,isSample,isSample,isBlank,isOutlier);
    end

    [z,mpvREF,toutlierREF] = REFoutlierX(z,t,isRef,config);

end