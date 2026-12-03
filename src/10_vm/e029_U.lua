-- entry 029  key U  Function  source lines 645-657  418 chars  13 lines
__vm.U = function(I, L, u, j, D, m, z, g, X, J, S) if J <= 22 then
  return 112, X[3], m, L, S;
  elseif J <= 23 then
  local J = I[92](g, m + 3);
  local I, g, a, T = 2097152 *(L - 128), 16384 *(u - 128), j - 128, 128 *(J % 128);
  local u = I +((J - J % 128) * 2097152 + g) +(a + T);
  return 137, X, m + 4, u, S;
  else
  local I = S - 128;
  local u = 128 *(D - 128) +(z * 16384 + I);
  return 7, X, m + 3, L, u;
end;
  end
