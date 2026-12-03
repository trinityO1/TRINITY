-- entry 114  key Du  Function  source lines 39819-39827  220 chars  9 lines
__vm.Du = function(I, L, u, j, D, m) if u <= 48 then
  return j <= 188 and 120 or 131, L;
  elseif u <= 49 then
  local u = I[92](m, D + 1);
  return 128 <= u and 53 or 139, u;
  else
  return j <= 199 and 48 or 163, L;
end;
  end
