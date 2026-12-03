-- entry 047  key tu  Function  source lines 780-790  268 chars  11 lines
__vm.tu = function(I, L, u, j, D, m, z, g, X) if j <= 2 then
  local J = I[92](X, 2 + u);
  return 128 > J and 60 or 15, D, g, J;
  elseif j <= 3 then
  local u = I[92](L, 1 + z);
  return 128 > u and 83 or 29, D, u, m;
  else
  local I = 1 + D;
  return 61, L, g, m;
end;
  end
