-- entry 230  key M  Function  source lines 46052-46066  414 chars  15 lines
__vm.M = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if m <= 0 then
  local e, f = S[6][X], S[5];
  local S = 1 + e;
  e = I[92](f, S);
  return e < 128 and 29 or 5, g, X, f, S, e;
  elseif m <= 1 then
  local m, S = J - 1, 1 + 0;
  local e = a - S;
  return 8, { m + 0, e, g, S, nil }, X, T, u, J;
  else
  local m =(z * X + D) % 256;
  I[4](j, J,(I[27](m, L,(I[92](T, u + J)))));
  return 8, g, m, T, u, J;
end;
  end
