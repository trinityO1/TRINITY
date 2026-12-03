-- entry 182  key A  Function  source lines 41799-41812  395 chars  14 lines
__vm.A = function(I, L, u, j, D, m, z, g, X, J, S) if z <= 75 then
  local a = I[92](D, 3 + g);
  local T, e, f, d, p =(j - 128) * 2097152,(J - 128) * 16384, S - 128, 128 *(a % 128), a % 128;
  local J =(a - p) * 2097152;
  a = e +(d + T + f) + J;
  return 128, g + 4, a;
  elseif z <= 76 then
  local z = I[92](D, u);
  return z < 128 and 95 or 96, z, j;
  else
  m[L] = X;
  return 17, g, j;
end;
  end
