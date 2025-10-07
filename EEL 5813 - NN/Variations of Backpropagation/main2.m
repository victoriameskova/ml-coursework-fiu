 close all; clc

 % Loading the train dataset
 load ('PRJ3DATA.mat ');

 % Training
 TRNXX = P_TR ;
 TRNY = T_TR ;


 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Parameters of the Neural Network

 % Number of epochs
 MXEP = 70;

 % Number of hidden units
 h1 = 20; % Layer 01

 h2 = 1; % Layer 02


 [ rTRN , cTRN ] = size(TRNXX ) ;

 % Intialize weight matrices and bias vectors
 W1 = randn (h1 , rTRN ) / 6;
 W2 = randn (h2 ,h1) / 6;
 b1 = randn (h1 , 1) /6;
 b2 = randn (1 ,1) / 6;


 deltaW1prev = zeros(h1 , rTRN );
 deltab1prev = zeros(h1 , 1);
 deltaW2prev = zeros(h2 ,h1);
 deltab2prev = zeros(1 ,1);

 % Initializing other matrices
 weights = [];

 % Initializing MSE matrices
 LCRV_valid = zeros(1, MXEP );
 LCRV = zeros(1, MXEP );

 % Hyper parameters
 alp = 0.00015 ; % assigning the value of alpha to use
 gamma = 0.5;


 % Test and validation split
 VALXX = P_TT ;
 VALY = T_TT ;

 TSTXX = P_TS ;
 TSTY = T_TS ;

 % Getting the best MSE for validation set
 mse_valid = 1;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Traing the NN


 % Training loop
 for ep = 1: MXEP
 %
 ep = ep

 % Training loop
 [W1new ,W2new ,b1new ,b2new , deltaW1 , deltaW2 , deltab1 , deltab2 ,AE2] = bptans1e_1momentum(W1 ,W2 ,b1 ,b2 ,alp ,TRNXX ,TRNY ,gamma, deltaW1prev , deltab1prev , deltaW2prev , deltab2prev );

 % Updating the weights and biases
 deltaW1prev = deltaW1 ;
 deltab1prev = deltab1 ;
 deltaW2prev = deltaW2 ;

 deltab2prev = deltab2 ;
 W1 = W1new ;
 W2 = W2new ;
 b1 = b1new ;
 b2 = b2new ;


 % Validation
 [ MSEset_valid , HR_valid , badp_valid ] = predbp1set(W1 ,W2 ,b1 ,b2 ,VALXX ,VALY ,0);
 display( MSEset_valid )


 % Learning curves for training and validation
 LCRV(ep) = AE2 ;
 LCRV_valid(ep) = MSEset_valid ;

 % if ( MSEset_valid <0.0522)
 % break
 % elseif ( MSEset_valid < mse_valid )
 % bestw1 =W1;
 % bestw2 =W2;
 % bestb1 =b1;
 % bestb2 =b2;
 % end

 if ( MSEset_valid < mse_valid )
 bestw1 =W1;
 bestw2 =W2;
 bestb1 =b1;
 bestb2 =b2;
 end
 end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Plots

 % plot of learning curves
 % Traning curve
 figure ; plot([1: ep], LCRV(1: ep),'MarkerFaceColor','r','LineWidth' ,2);
 hold on;
 plot([1: ep], LCRV_valid(1: ep),'MarkerFaceColor','b','LineWidth' ,2); 
 hold off ;
 [ min_val_score , min_idx ] = min( LCRV_valid );
 xline( min_idx ,'-' ,{'Min Val error '});
 xlabel('Epochs'); ylabel('MSE');
 legend('Train ','Validation ');

 % test

 [MSEset , HR , badp ] = predbp1set(W1 ,W2 ,b1 ,b2 ,TSTXX ,TSTY ,0);
 MSEset_test = MSEset
 HR_test = HR

 