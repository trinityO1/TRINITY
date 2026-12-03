-- entry 124  key _  Function  source lines 39927-39958  785 chars  32 lines
__vm._ = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e, f, d, p, W, l, G) if f then
    if L <= 60 then
    local f = I[92](e, X);
    return 128 <= f and 148 or 159, f, j, S, X;
    else
    return 62, g, j, S, 1 + X;
  end;
  elseif L <= 62 then
  local f = { };
  l[- 2] = W;
  T[- 2] = m;
  J[- 2] = S;
  a[- 2] = u;
  l[- 1] = f;
  T[- 1] = f;
  J[- 1] = f;
  a[- 1] = f;
  I[120](l, j);
  I[120](T, j);
  I[120](J, j);
  I[120](a, j);
  return 141, I[e](I, a, W, g, S, D, z, u, p, m, J, l, G, T), d, S, X;
  elseif L <= 63 then
  return 121, g, j, S, 1 + X;
  else
  local L = I[92](e, 3 + j);
  local I, u, D, m, z = 2097152 *(S - 128),(X - 128) * 16384, W - 128, L % 128 * 128, L % 128;
  local J =(L - z) * 2097152;
  z = u + m + I +(J + D);
  return 76, g, j + 4, z, X;
end;
  end
