-- entry 068  key Lu  Function  source lines 1121-1137  424 chars  17 lines
__vm.Lu = function(I, L, u, j, D, m, z, g, X, J, S) if j <= 11 then
    if j <= 10 then
    return 148, S[5], X;
    else
    local a = I[92](g, D + 1);
    return a >= 128 and 108 or 28, S, a;
  end;
  elseif j <= 12 then
  return X == 176 and 78 or 145, S, X;
  elseif j <= 13 then
  local j =(J + z * X) % 256;
  I[4](L, m,(I[27](j, I[92](g, m + D), u)));
  return 132, S, j;
  else
  return m <= 69 and 151 or 84, S, X;
end;
  end
