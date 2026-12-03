-- entry 122  key xu  Function  source lines 39908-39927  494 chars  20 lines
__vm.xu = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e, f) if S <= 132 then
  local d, p, W = a[5], a[1], a[4];
  local l, G = d + p, p <= 0;
  d, p = l >= W, l <= W;
  W = G and d or not G and p;
  a[5] = l;
    if W then
    return 13, e, l, z;
    else
    return 152, e, u, z;
  end;
  elseif S <= 133 then
  return 43, 1 + e, u, z;
  else
  X(L, T,(j(g, J, z)));
  local L, j = 1,(D + g * f) % 256;
  I[4](I.Cy, L,(I[27](I[92](m, L + u), j, z)));
  return 94, e, u,(I[116](I.Cy, e));
end;
  end
