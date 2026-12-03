-- entry 168  key y  Function  source lines 41751-41777  582 chars  27 lines
__vm.y = function(I, I, L, u, j, D, m, z) if j <= 17 then
  local g, X, J = m[1], m[2], m[5];
  local S, a = g + X, X <= 0;
  g, X = S >= J, S <= J;
  J = a and g or not a and X;
  m[1] = S;
    if J then
    return 0, z, S, L, u;
    else
    return 98, z, D, L, u;
  end;
  elseif j <= 18 then
  local j, g, X = m[3], m[4], m[1];
  local J, S = j + g, g <= 0;
  j, g = J >= X, J <= X;
  X = S and j or not S and g;
  m[3] = J;
    if X then
    return 39, z, D, J, u;
    else
    return 12, z, D, L, u;
  end;
  else
  local j = u - 128 + 128 * I;
  return 4, 2 + z, D, L, j;
end;
    end
