function [MSEset , HITR , badp ] = predbp1set (W1 ,W2 ,b1 ,b2 ,PTS ,TRGS , thr);
 [rp ,cp] = size (PTS);
 [rt ,ct] = size ( TRGS );
 MSEset = 0;
 hitcnt = 0;
 badp = [];
 for p = 1: cp
 [avge2 ,hit] = predbp1p (W1 ,W2 ,b1 ,b2 ,PTS (:,p),TRGS (:,p),thr);
 MSEset = MSEset + avge2 ;
 hitcnt = hitcnt + hit ;
 if ( hit == 0)
 badp = [badp ,p];

 end
 end
 MSEset = MSEset / cp;
 HITR = hitcnt / cp ;
 end