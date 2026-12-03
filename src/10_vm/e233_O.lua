-- entry 233  key O  Function  source lines 46085-46096  374 chars  12 lines
__vm.O = function(I, L, u, j, D, m, z, g, X, J) if u <= 40 then
  local u, S = J - 128,(D - 128) * 128;
  local D = m * 16384 + S + u;
  return 128, 3 + L, g, D;
  else
  local u = I[92](z, L + 3);
  local I, D, m, z, S = 2097152 *(g - 128),(X - 128) * 16384, j - 128, u % 128 * 128, u % 128;
  local j =(u - S) * 2097152;
  u = D + I +(z + m) + j;
  return 49, 4 + L, u, J;
end;
end
