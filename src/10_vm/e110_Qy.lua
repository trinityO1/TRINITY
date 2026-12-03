-- entry 110  key Qy  Function  source lines 39748-39782  786 chars  35 lines
__vm.Qy = function(I, L, u, j) local D, m, z, g, X, J, S, a = I[15], I[6], I[121], 3, L, j, u;
    while true do
      if g <= 3 then
        if g <= 1 then
          if g <= 0 then
          g = D(X, "%:[^%c%C]*([%d]%d*)[%:\13\10][^%a%A]*") and 5 or 4;
          else
          J(S .. a .. ": " .. X, 0);
          g = 6;
        end;
        elseif g <= 2 then
        m(X, 1);
        g = 6;
        else
        g = z(X) == "string" and 0 or 2;
      end;
      elseif g <= 5 then
        if g <= 4 then
        m(X, 0);
        g = 6;
        else
        u = J[S];
          if u then
          g, J, S, a = 1, m, "LPH:", u;
          else
          g, J, S = 7, m, "LPH:";
        end;
      end;
      elseif g <= 6 then
      return;
      else
      g, a = 1, "?";
    end;
  end;
  end
