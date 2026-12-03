-- entry 164  key Jy  Function  source lines 41705-41734  590 chars  30 lines
__vm.Jy = function(I, L, u, j, D, m, z) local g, X = D[L], D[u];
  L, u = X[- 2];
    if L then
    D = #L / 3;
      if D > 0 then
      u = { };
        for J = 1, D, 1 do
        local D =(J - 1) * 3;
        local S, a = L[D + 3], L[D + 2];
          if S == 0 then
          u[J] = {[6] = a,[4] = j[a] };
          elseif S == 3 then
          u[J] = j[a][a];
          elseif S == 2 then
          u[J] = m[a];
        end;
      end;
      else
    end;
    else
  end;
  j = X[- 1];
  X[j] = u;
  m = g(I[43](X, 1, X[0]));
  X[j] = nil;
    if z then
    I[59](m, z);
  end;
  return m;
  end
