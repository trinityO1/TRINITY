-- entry 208  key Vu  Function  source lines 42057-42068  338 chars  12 lines
__vm.Vu = function(I, L, u, j, D, m, z, g, X, J, S) if u <= 15 then
  local a = I[92](X, S);
  return 128 > a and 12 or 4, L, S, a;
  elseif u <= 16 then
  I[90](X, m,(I[27](I[67](J, D + m), j, I.Oy[L])));
  return 25, I.gy[L], S, z;
  else
  local I, u = z - 128, 128 *(g - 128);
  local D = j * 16384 + u + I;
  return 13, L, 3 + S, D;
end;
  end
