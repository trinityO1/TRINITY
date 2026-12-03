-- entry 094  key Yy  Function  source lines 6436-6476  1257 chars  41 lines
__vm.Yy = function(I, ...) local L, u, j, D, m, z, g, X, J, S, a = I:vy();
  local T, e, f, d, p, W, l, G, V, K, h = u, j, I[118](...), D, m, z, g, X, J, S, a;
    while L do
      if T <= 17 then
        if T <= 8 then
          if T <= 3 then
          D = I[118](I:uy(K, p, e, T, l, W, d, I:Vy(f)));
          g, J, m, S, u, a, z = I:Vy(D);
          T, e, d, p, W, l, K = g, J, m, S, u, a, z;
          elseif T <= 5 then
          local L, u, j = I:Iy(T, p, d, W);
            if L == 1 then
            return d;
            elseif L == 2 then
            T, d = u, j;
          end;
          else
          T, d, p, l, G = I:py(d, l, G, p, V, T);
        end;
        elseif T <= 12 then
        T, e, d, p, l, G, h = I:Hy(h, p, d, T, l, W, e, G);
        else
        T, d, p, l, G, V = I:ay(G, W, l, d, V, T, h, K, p);
      end;
      elseif T <= 26 then
        if T <= 21 then
        T, e, d, p, l, G = I:iy(G, T, V, l, d, e, p);
        else
        T, d, V, K = I:ty(V, K, d, T, p);
      end;
      elseif T <= 31 then
        if T <= 28 then
        T, p, W, V = I:Py(p, V, T, e, K, W);
        else
        T, d, p, G, V = I:Ly(V, p, h, d, T, G, K);
      end;
      else
      T, e, d, p, l, G = I:my(T, l, e, V, W, G, d, p);
    end;
  end;
  end
