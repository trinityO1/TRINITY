-- entry 119  key h  Function  source lines 39862-39876  564 chars  15 lines
__vm.h = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if a <= 83 then
  local e = I[92](D, u + 3);
  local f, d, p, W, l = 2097152 *(z - 128),(m - 128) * 16384, L - 128, e % 128 * 128, e % 128;
  local L = 2097152 *(e - l);
  e = p + f +(d +(W + L));
  return 154, D, g, u + 4, S, e;
  elseif a <= 84 then
  local L = I[92](D, u + 3);
  local I, m, a, e =(X - 128) * 2097152,(T - 128) * 16384, J - 128, 128 *(L % 128);
  return 62, 2097152 *(L - L % 128) + a +(m + e) + I, g, u + 4, S, z;
  else
  local I = S - 128 + 128 * j;
  return 157, D, 2 + g, u, I, z;
end;
  end
