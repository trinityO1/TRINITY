-- entry 025  key ju  Function  source lines 608-634  723 chars  27 lines
__vm.ju = function(I, L, u, j, D, m, z, g, X, J) if u <= 8 then
    if u <= 7 then
    local S = I[92](z, L + 2);
    return 128 <= S and 6 or 18, L, J, m, X, S;
    else
    local z, S, a = D[2], D[4], D[1];
    local T, e = z + S, S <= 0;
    z, S = T >= a, T <= a;
    a = e and z or not e and S;
    D[2] = T;
      if a then
      return 2, L, J, T, X, j;
      else
      return 11, L, J, m, X, j;
    end;
  end;
  elseif u <= 9 then
  local u = X - 128 + j * 128;
  return 13, 2 + L, J, m, u, j;
  else
  local u = I[92](g, 3 + J);
  local I, D, z, g, S =(m - 128) * 2097152, 16384 *(X - 128), j - 128, u % 128 * 128, u % 128;
  local m = 2097152 *(u - S);
  S = D + g +(I + z + m);
  return 21, L, 4 + J, S, X, j;
end;
  end
