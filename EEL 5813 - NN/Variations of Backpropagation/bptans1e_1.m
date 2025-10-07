function [W1new ,W2new ,b1new ,b2new , AE2] = bptans1e_1(W1 ,W2 ,b1 ,b2 ,alp ,P, T);
 [rp , cp] = size (P);

 Te2 = 0;
 for i = 1: cp
 [W1new , W2new , b1new , b2new , avge2 ] = bptans1pat(W1 ,W2 ,b1 ,b2 ,alp ,P(:,i),T(:,i));
 Te2 = Te2 + avge2 ;
 W1 = W1new ;
 W2 = W2new ;
 b1 = b1new ;
 b2 = b2new ;
 end

 AE2 = Te2 / cp;

 end