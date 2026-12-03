-- entry 030  key du  Function  source lines 657-672  487 chars  16 lines
__vm.du = function(I, L, u, j, D, m, z, g) if L <= 62 then
  local X = g + 1;
  local J = I[92](D, X);
  return 128 <= J and 49 or 73, X, J, m, j;
  elseif L <= 63 then
  local L = I[92](j, 3 + z);
  local I, X, J, S, a =(g - 128) * 2097152,(u - 128) * 16384, D - 128, L % 128 * 128, L % 128;
  local T =(L - a) * 2097152;
  a = S +(I + J +(X + T));
  return 144, 4 + z, a, m, j;
  else
  local I, L = u - 128, 128 *(D - 128);
  local u = j * 16384 + I + L;
  return 70, z, g, m + 3, u;
end;
  end
