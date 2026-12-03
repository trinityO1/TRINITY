-- entry 183  key g  Function  source lines 41812-41823  420 chars  12 lines
__vm.g = function(I, L, u, j, D, m, z, g, X) if m <= 42 then
  local J = g - 128 + 128 * u;
  return 136, j, z, 2 + D, J, u;
  elseif m <= 43 then
  local m = I[92](L, D + 3);
  local J, S, a, T, e =(j - 128) * 2097152,(z - 128) * 16384, X - 128, m % 128 * 128, 2097152 *(m - m % 128);
  return 101, S + T +(e + J) + a, D + 4, D, g, u;
  else
  local u = I[92](L, 1 + D);
  return 128 <= u and 79 or 42, j, z, D, g, u;
end;
  end
