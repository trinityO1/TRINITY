-- entry 060  key P  Function  source lines 1062-1068  144 chars  7 lines
__vm.P = function(I, L, u, j, D) if D <= 0 then
  local D = I[92](u, j);
  return D >= 128 and 127 or 48, j, D;
  else
  return 136, 4 + j, L;
end;
  end
