-- entry 046  key l  Function  source lines 759-780  655 chars  22 lines
__vm.l = function(I, L, u, j, D, m, z, g, X, J, S) if S <= 11 then
    if S <= 10 then
    local a = I[92](u, L + 1);
    return a < 128 and 52 or 78, m, g, z, L, a, J;
    else
    local a = z - 128;
    local T = 128 * L + a;
    return 76, m, g + 2, T, L, X, J;
  end;
  elseif S <= 12 then
  return 50, m[5], g, z, L, X, J;
  elseif S <= 13 then
  local S = I[92](u, L + 3);
  local a, T, e, f, d =(J - 128) * 2097152, 16384 *(D - 128), j - 128, 128 *(S % 128), S % 128;
  local j =(S - d) * 2097152;
  S = T + a +(j + f + e);
  return 131, m, g, z, 4 + L, X, S;
  else
  local j = I[92](u, L + 2);
  return j < 128 and 122 or 149, m, g, z, L, X, j;
end;
  end
