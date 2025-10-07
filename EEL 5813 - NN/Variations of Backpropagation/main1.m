 close all; clc

 % Loading the train dataset
 load ('PRJ3DATA.mat');

 % Training
 TRNXX = P_TR ;
 TRNY = T_TR ;

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Parameters
 MXEP = 40;
 LCRV = zeros(1, MXEP );

 h1 = 13; % Let 's assume you want to use 50 PE 's in the hidden layer

 [ rTRN , cTRN ] = size( TRNXX ) ; % detect the num rows and cols in TRNXX

 % Intialize weight matrices and bias vectors
 W1 = randn(h1 , rTRN ) / 6;
 W2 = randn(1, h1) / 6;
 b1 = randn(h1 , 1) /6;
 b2 = randn(1 ,1) / 6;
 alp = 0.00025; % assigning the value of alpha to use

 % Call bptans1e_1 in a for loop
 weights = zeros(5, MXEP );

 % Test and validation split
 VALXX = P_TT ;
 VALY = T_TT ;

 TSTXX = P_TS ;
 TSTY = T_TS ;

 % Getting the best MSE for validation set
 mse_valid = 1;

 for ep = 1: MXEP
 %
 ep = ep
 [W1n ,W2n ,b1n ,b2n ,AE2] = bptans1e_1(W1 ,W2 ,b1 ,b2 ,alp ,TRNXX , TRNY );



 W1 = W1n;
 W2 = W2n;
 b1 = b1n;
 b2 = b2n;


 % Validation
 [ MSEset_valid , HR_valid , badp_valid ] = predbp1set(W1 ,W2 ,b1 ,b2 ,VALXX ,VALY ,0);
 display( MSEset_valid )


 % Learning curves for training and validation
 LCRV (ep) = AE2 ;
 LCRV_valid(ep) = MSEset_valid ;
 end


 % plot of learning curves
 % Traning curve
 figure ; plot([1: ep], LCRV (1: ep),'MarkerFaceColor','r','LineWidth' ,2);
 hold on;
 plot([1: ep], LCRV_valid (1: ep),'MarkerFaceColor','b','LineWidth' ,2); 
 hold off ;
 [ min_val_score , min_idx ] = min(LCRV_valid);
 xline( min_idx ,'-' ,{'Min Val error'});
 xlabel('Epochs'); ylabel('MSE');
 legend('Train ','Validation');

 % test

 [MSEset , HR , badp ] = predbp1set(W1 ,W2 ,b1 ,b2 ,TSTXX ,TSTY ,0);
 MSEset_test = MSEset
 HR_test = HR