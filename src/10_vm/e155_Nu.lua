-- entry 155  key Nu  Function  source lines 41595-41609  354 chars  15 lines
__vm.Nu = function(I, L, u, j, D, m, z, g, X, J) if g <= 138 then
  local S = I[23](X);
  I[24](S, 0, L, m, X);
  local a = m + X;
  return 94, m, X, S;
  elseif g <= 139 then
  local g = X - 128;
  local S = 128 * L + g;
  return 127, m + 2, S, u;
  else
  local g =(j + D * u) % 256;
  I[4](z, X,(I[27](g, L,(I[92](J, X + m)))));
  return 21, m, X, g;
end;
  end
