function [W1new , W2new , b1new , b2new , avge2 , deltaW1 , deltaW2 , deltab1, deltab2 ] = bptans1pat_momentum(W1 ,W2 ,b1 ,b2 ,alp ,p,t,gamma, deltaW1prev , deltab1prev , deltaW2prev , deltab2prev );

 n1 = W1 * p + b1;
 a1 = tansig(n1);

 n2 = W2 * a1 + b2;
 a2 = tansig(n2);

 numouts = length (t);

 avge2 = ( (t - a2)' *(t-a2) ) / numouts ;


 s2 = ( -2) * ( ( fdtansig(n2 ,a2) ) * (t - a2) );

 s1 = ( fdtansig(n1 ,a1) ) * W2' * s2;

 deltaW1 = ( gamma * deltaW1prev ) - (1- gamma )*alp * (s1 *p');
 deltab1 = ( gamma * deltab1prev ) - ((1 - gamma )*( alp * s1));
 W1new = W1+ deltaW1 ;
 b1new = b1+ deltab1 ;

 deltaW2 = ( gamma * deltaW2prev ) - (1- gamma )*alp * (s2 *a1');
 deltab2 = ( gamma * deltab2prev ) - (1- gamma )*alp * s2;
 W2new = W2+ deltaW2 ;
 b2new = b2+ deltab2 ;

 end