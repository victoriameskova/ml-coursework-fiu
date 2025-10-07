function FDMNM = fdtansig(n,a);
    da_dn = tansig('dn',n,a);
    FDMNM = diag( da_dn );
    FDMNM = diag( tansig('dn',n,a));
end