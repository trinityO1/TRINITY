-- entry 162  key Bu  Function  source lines 41676-41687  370 chars  12 lines
__vm.Bu = function(I, L, u, j, D, m, z, g) if L <= 157 then
  local X = I[92](m, 3 + z);
  local m, J, S, a, T =(D - 128) * 2097152,(u - 128) * 16384, j - 128, X % 128 * 128, X % 128;
  local j =(X - T) * 2097152;
  T = S + a +(J +(j + m));
  return 138, g, z + 4, T, u;
  elseif L <= 158 then
  return 115, g[1], z, D, u;
  else
  return 94, g, z, D,(I:_y(z, u, 237));
end;
  end
