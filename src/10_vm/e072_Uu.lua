-- entry 072  key Uu  Function  source lines 1137-1150  325 chars  14 lines
__vm.Uu = function(I, L, u, j, D, m, z, g, X, J) if z <= 37 then
  local S = J + 1;
  local a, T, T = I[92](X, S), S + 1, 2 + J;
  S = I[92](X, T);
  return 128 <= S and 123 or 27, a, T, S, m;
  elseif z <= 38 then
  J[1 + X] = g;
  J[3 + X] = D;
  J[2 + X] = u;
  return 147, L, J, j, m;
  else
  return 55, L, J, j, 1 + m;
end;
  end
