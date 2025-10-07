
function [W1new ,W2new ,b1new ,b2new , deltaW1 , deltaW2 , deltab1 , deltab2 , AE2] = bptans1e_1momentum (W1 ,W2 ,b1 ,b2 ,alp ,P,T,gamma , deltaW1prev , deltab1prev , deltaW2prev , deltab2prev );
 [rp , cp] = size (P);


Te2 = 0;
for i = 1: cp
 [W1new , W2new , b1new , b2new , avge2 , deltaW1 , deltaW2 , deltab1 , deltab2 ] = bptans1pat_momentum (W1 ,W2 ,b1 ,b2 ,alp ,P(:,i),T(:,i), gamma , deltaW1prev , deltab1prev , deltaW2prev , deltab2prev );
 Te2 = Te2 + avge2 ;

 W1 = W1new ;
 W2 = W2new ;
 b1 = b1new ;
 b2 = b2new ;

 deltaW1prev = deltaW1 ;
 deltab1prev = deltab1 ;
 deltaW2prev = deltaW2 ;
 deltab2prev = deltab2 ;
end

AE2 = Te2/cp;

end