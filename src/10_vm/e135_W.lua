-- entry 135  key W  Function  source lines 41363-41373  286 chars  11 lines
__vm.W = function(I, L, u, j, D, m, z) if z <= 88 then
  local g = I[92](L, 2 + u);
  return g < 128 and 134 or 83, j, g;
  elseif z <= 89 then
  local j = I[92](L, 2 + u);
  return 128 <= j and 13 or 73, j, D;
  else
  local u = I[92](L, m + 2);
  return 128 <= u and 29 or 30, u, D;
end;
  end
