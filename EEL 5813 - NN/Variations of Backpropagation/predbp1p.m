
 % predbp1p processes 1 pattern in TRAINED MLP
 %
 % SYNTAX : [avge2 ,hit] = predbp1p (W1 ,W2 ,b1 ,b2 ,p,t,thr);
 %
 function [avge2 ,hit] = predbp1p (W1 ,W2 ,b1 ,b2 ,p,t, thr);
 % FORWARD PROPAGATION ONLY , and calculation of avge2

 % From input pattern to activation of first layer , a1
 n1 = W1 * p + b1;
 a1 = tansig (n1);

 % From a1 to activation of layer 2 ( which is the output )
 n2 = W2 * a1 + b2;
 a2 = tansig (n2);

 numouts = length (t);

 avge2 = ( (t - a2)' * (t-a2) ) / numouts ;

 hit = 0;
 athr = sign (a2 -thr );
 if (t == athr )
 hit = 1;
 end

 end