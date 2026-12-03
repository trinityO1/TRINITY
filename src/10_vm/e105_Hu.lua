-- entry 105  key Hu  Function  source lines 6551-6583  733 chars  33 lines
__vm.Hu = function(I, L) local u, j, D, m = 3, L[2];
    while true do
      if u <= 1 then
        if u <= 0 then
        L[1] = L[2][6];
          local z = { __index = function(g, X) local J, S = I:dy(L, X, g);
            if J == 1 then
            return S;
          end;
        end
        };
        L[2][7] = z;
        u, D, j, m = 1, L[1], L[2], z;
        else
        return 1, m;
      end;
      elseif u <= 2 then
      return 1,(I[56](L[2]));
      elseif u <= 3 then
      u, D, j = L[2][4] and 2 or 4, L[1], L[2];
      else
      local I = L[2][7];
        if I then
        u, D, j, m = 1, L[1], L[2], I;
        else
        u, D, j = 0, L[1], L[2];
      end;
    end;
  end;
  L[2] = j;
  L[1] = D;
  return 0;
    end
