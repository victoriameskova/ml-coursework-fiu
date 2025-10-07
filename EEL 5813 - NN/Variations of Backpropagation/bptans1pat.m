function [W1new , W2new , b1new , b2new , avge2 ] = bptans1pat(W1 ,W2 ,b1 ,b2 ,alp ,p,t);

 n1 = W1 * p + b1;
 a1 = tansig(n1);

 n2 = W2 * a1 + b2;
 a2 = tansig(n2);

 numouts = length(t);

 avge2 = ((t - a2)' * (t-a2) )/ numouts ;

 s2 = (-2)*(( fdtansig(n2 ,a2))*(t - a2));

 s1 = ( fdtansig(n1 ,a1) ) * W2' * s2;

 W2new = W2 - alp * (s2 *a1');
 b2new = b2 - alp * s2;

 W1new = W1 - alp * (s1 *p');
 b1new = b1 - alp * s1;

 end