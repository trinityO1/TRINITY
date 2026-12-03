-- entry 118  key R  Function  source lines 39840-39862  737 chars  23 lines
__vm.R = function(I, L, u, j, D, m, z, g, X, J, S, a) if g <= 142 then
    if g <= 141 then
    return 1;
    else
    return 2, 76, L, u + 1, S, a, z;
  end;
  elseif g <= 143 then
  local T = I[92](L, S + 3);
  local e, f, d, p, W = 2097152 *(a - 128), 16384 *(J - 128), D - 128, 128 *(T % 128), T % 128;
  local D =(T - W) * 2097152;
  W = f +(p + e) + d + D;
  return 2, 77, L, u, S + 4, W, z;
  elseif g <= 144 then
  local D, g = m - 128,(X - 128) * 128;
  return 2, 62, 16384 * L +(g + D), u, 3 + S, a, z;
  else
  local D = I[92](L, S + 3);
  local I, g, X, J, T =(z - 128) * 2097152,(m - 128) * 16384, j - 128, D % 128 * 128, D % 128;
  local j =(D - T) * 2097152;
  D = X + I +(j + g) + J;
  return 2, 121, L, u, 4 + S, a, D;
end;
  end
