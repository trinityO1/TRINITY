-- entry 073  key [8]  Function  source lines 1150-6086  211435 chars  4937 lines
__vm[8] = function(I, L, u, j, D, m, m, z, g, X, J, S, a, T, e) local e, f, d, p, W, l, G, V, K, h, w, y, i, k, C, v, N, q, t = I[31], I[111], I.Xy, I[97], I[114], I[43], I[27], I[66], I[62], I[47], I.Uy, I[118], I[92], I[90], I[67], I[4], I[41], I[16], I[5];
    return function(Y, c, c, n) local s, E, o, Q, U, A, H, x, R, M, O, B, _, Z, P, F, b, r, Iu = e, f, d, p, W, l, G, V, K, h, w, y, i, k, C, v, N, q, t;
      return function(...) local e, f, d, p, W, l, G, V, K, h, w, y, i, k, C;
      local v = s(m);
      local m, N, q, t, Lu;
        if g == 42 then
        N, q, t, Lu = a, c, g, Y;
          while true do
          local uu, ju = u[N];
            if uu >= 69 then
              if uu >= 103 then
                if uu >= 120 then
                  if uu < 129 then
                    if uu < 124 then
                      if uu < 122 then
                        if uu ~= 121 then
                        ju = i;
                        i, d, y = {[9] = ju,[7] = W,[6] = m,[8] = C,[5] = w }, z[N], E(o);
                        y(I, v[d], v[d + 1], v[d + 2]);
                        m = X[N];
                        N, C = D[N], y;
                        else
                        d = n[D[N]];
                        v[X[N]] = d[4][d[6]][L[N]];
                      end;
                      else
                        if uu ~= 123 then
                          if p then
                            for Du in Q, p, nil do
                            local mu = p[Du];
                              if mu then
                              mu[4] = mu;
                              mu[5] = v[Du];
                              mu[6] = 5;
                              p[Du] = nil;
                            end;
                          end;
                        end;
                          if e then
                            for Du, mu in Q, e, nil do
                            local zu = mu[5];
                              if e then
                              mu = e[Du];
                                if mu then
                                local gu = s(zu);
                                U(v, Du, Du + zu - 1, 1, gu);
                                mu[4] = gu;
                                mu[6] = 1;
                                e[Du] = nil;
                              end;
                            end;
                          end;
                        end;
                        return v[z[N]];
                        else
                        local Du;
                        local mu, zu, gu = z[N], T[N], J[N];
                        local Xu = gu[- 2];
                          if Xu then
                          local Ju = #Xu / 3;
                            if Ju > 0 then
                            Du = { };
                            local Su, au = p, e;
                              for Tu = 1, Ju, 1 do
                              local Ju =(Tu - 1) * 3;
                              local eu, fu = Xu[Ju + 3], Xu[Ju + 2];
                                if eu == 0 then
                                Su = Su or { };
                                local du = Su[fu];
                                  if du then
                                  else
                                  du = {[6] = fu,[4] = v };
                                  Su[fu] = du;
                                end;
                                Du[Tu] = du;
                                else
                                  if eu == 3 then
                                  Du[Tu] = v[fu];
                                  else
                                    if eu == 2 then
                                    Du[Tu] = n[fu];
                                    else
                                      if eu == 1 then
                                      au = au or { };
                                      local eu = au[fu];
                                        if eu then
                                        else
                                        eu = {[4] = v,[5] = Xu[Ju + 1],[6] = fu };
                                        au[fu] = eu;
                                      end;
                                      Du[Tu] = eu;
                                      else
                                    end;
                                  end;
                                end;
                              end;
                            end;
                            p, e = Su, au;
                            else
                          end;
                          else
                        end;
                        Xu = gu[- 1];
                        gu[Xu] = Du;
                        local Du = zu(A(gu, 1, gu[0]));
                        gu[Xu] = nil;
                        v[mu] = Du;
                      end;
                    end;
                    else
                      if uu < 126 then
                        if uu == 125 then
                        v[X[N]] = v[D[N]]();
                        else
                        v[z[N]] = v[D[N]] - X[N];
                      end;
                      else
                        if uu >= 127 then
                          if uu ~= 128 then
                          d = z[N];
                          y, l, h = v[d], v[d + 1], v[d + 2];
                          v[d] = y(l, h);
                          else
                          v[D[N]] = v[X[N]] <= L[N];
                        end;
                        else
                        v[z[N]] = H(v[D[N]], X[N]);
                      end;
                    end;
                  end;
                  else
                    if uu < 133 then
                      if uu < 131 then
                        if uu ~= 130 then
                        v[z[N]](v[D[N]], T[N]);
                        else
                        v[D[N]] = v[X[N]] * z[N];
                      end;
                      elseif uu == 132 then
                      v[z[N]] = - v[D[N]];
                      else
                      v[D[N]] = v[z[N]] % v[X[N]];
                    end;
                    else
                      if uu < 135 then
                        if uu == 134 then
                        y, d =(H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911)))), z[N] + 1;
                          for Du = 1, X[N], 1 do
                          y = R(H(y,(M(y, 13))), 536870911);
                          y = H(y,(x(y, 13)));
                          y = R(H(y,(M(y, 14))), 536870911);
                          z[d] = H(z[d],(R(x(y, 0), 127)));
                          D[d] = H(D[d],(R(x(y, 7), 127)));
                          X[d] = H(X[d],(R(x(y, 14), 127)));
                          u[d] = H(u[d],(R(x(y, 21), 127)));
                          d = d + 1;
                        end;
                        u[N] = 28;
                        else
                        y, d = D[N], X[N] + 1;
                          for Du = 1, z[N], 1 do
                          y = R(H(y,(M(y, 13))), 536870911);
                          y = H(y,(x(y, 13)));
                          y = R(H(y,(M(y, 14))), 536870911);
                          z[d] = H(z[d],(R(x(y, 0), 127)));
                          D[d] = H(D[d],(R(x(y, 7), 127)));
                          X[d] = H(X[d],(R(x(y, 14), 127)));
                          u[d] = H(u[d],(R(x(y, 21), 127)));
                          d = d + 1;
                        end;
                        u[N] = 28;
                      end;
                      else
                        if uu >= 136 then
                          if uu ~= 137 then
                          d = X[N];
                          v[d], v[d + 1] = J[N], z[N];
                          else
                          N = if z[N] <= v[D[N]] then
                          N
                          else
                          X[N];
                        end;
                        else
                        v[z[N]] = D[N] * v[X[N]];
                      end;
                    end;
                  end;
                end;
                else
                  if uu < 111 then
                    if uu >= 107 then
                      if uu >= 109 then
                        if uu == 110 then
                        v[X[N]] = v[z[N]] < D[N];
                        else
                        d, y, l, h = z[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), D[N], X[N];
                        V = l < 16384 and 7 or(l < 2097152 and 14 or 21);
                        k, G = R(l, M(1, V) - 1), x(l, V);
                        D[N] = H(k, 89,(R(x(y, 7), 127)));
                        z[N] = H(d, 79,(R(y, 127)));
                        X[N] = H(h, 119,(R(x(y, 14), 127)));
                        u[N] = H(G, 36,(R(x(y, 21), 127)));
                        N = N - 1;
                      end;
                      else
                        if uu == 108 then
                        v[z[N]][J[N]] = v[X[N]];
                        else
                        v[z[N]] = I[X[N]];
                      end;
                    end;
                    else
                      if uu < 105 then
                        if uu ~= 104 then
                        v[D[N]] = v[z[N]] - v[X[N]];
                        else
                        d = D[N];
                        v[d], v[d + 1] = L[N], T[N];
                      end;
                      else
                      local Du, mu, zu;
                        if uu ~= 106 then
                          if p then
                            for gu in Q, p, nil do
                            local Xu = p[gu];
                              if Xu then
                              Xu[4] = Xu;
                              Xu[5] = v[gu];
                              Xu[6] = 5;
                              p[gu] = nil;
                            end;
                          end;
                        end;
                          if e then
                            for gu, Xu in Q, e, nil do
                            local Ju = Xu[5];
                              if e then
                              Xu = e[gu];
                                if Xu then
                                local Su = s(Ju);
                                U(v, gu, gu + Ju - 1, 1, Su);
                                Xu[4] = Su;
                                Xu[6] = 1;
                                e[gu] = nil;
                              end;
                            end;
                          end;
                        end;
                        return L[N], T[N];
                        else
                        d, Du, mu, zu = X[N], C();
                          if Du then
                          v[d] = mu;
                          v[d + 1] = zu;
                          N = D[N];
                          else
                          N = z[N];
                        end;
                      end;
                      y, l, h = Du, mu, zu;
                    end;
                  end;
                  else
                    if uu < 115 then
                      if uu < 113 then
                        if uu == 112 then
                        N = if v[X[N]] < v[z[N]] then
                        N
                        else
                        D[N];
                        else
                        v[z[N]] = O[J[N]][T[N]];
                      end;
                      else
                        if uu ~= 114 then
                        v[D[N]] = v[X[N]](A(v[z[N]], 1, v[z[N]].n));
                        else
                        v[D[N]] = v[X[N]](L[N]);
                      end;
                    end;
                    else
                      if uu < 117 then
                        if uu == 116 then
                        v[D[N]] = B(v[z[N]](v[X[N]]));
                        else
                        v[z[N]]();
                      end;
                      else
                        if uu >= 118 then
                          if uu == 119 then
                          d = z[N];
                          v[d], v[d + 1] = D[N], v[X[N]];
                          else
                            if p then
                              for Du in Q, p, nil do
                              local mu = p[Du];
                                if mu then
                                mu[4] = mu;
                                mu[5] = v[Du];
                                mu[6] = 5;
                                p[Du] = nil;
                              end;
                            end;
                          end;
                            if e then
                              for Du, mu in Q, e, nil do
                              local zu = mu[5];
                                if e then
                                mu = e[Du];
                                  if mu then
                                  local gu = s(zu);
                                  U(v, Du, Du + zu - 1, 1, gu);
                                  mu[4] = gu;
                                  mu[6] = 1;
                                  e[Du] = nil;
                                end;
                              end;
                            end;
                          end;
                          return v[D[N]](v[X[N]], v[z[N]]);
                        end;
                        else
                        v[z[N]] = v[D[N]] + X[N];
                      end;
                    end;
                  end;
                end;
              end;
              else
                if uu >= 86 then
                  if uu < 94 then
                    if uu >= 90 then
                      if uu >= 92 then
                        if uu ~= 93 then
                        N = v[D[N]];
                        else
                        t = X[N];
                        N = D[N] + 1;
                        break;
                      end;
                      else
                        if uu ~= 91 then
                        d = n[z[N]];
                        d[4][d[6]][T[N]] = J[N];
                        else
                          if p then
                            for Du in Q, p, nil do
                            local mu = p[Du];
                              if mu then
                              mu[4] = mu;
                              mu[5] = v[Du];
                              mu[6] = 5;
                              p[Du] = nil;
                            end;
                          end;
                        end;
                          if e then
                            for Du, mu in Q, e, nil do
                            local zu = mu[5];
                              if e then
                              mu = e[Du];
                                if mu then
                                local gu, Xu = Du + zu, s(zu);
                                U(v, Du, gu - 1, 1, Xu);
                                mu[4] = Xu;
                                mu[6] = 1;
                                e[Du] = nil;
                              end;
                            end;
                          end;
                        end;
                        return v[D[N]](v[X[N]], L[N]);
                      end;
                    end;
                    else
                      if uu < 88 then
                        if uu == 87 then
                        d = n[D[N]];
                        v[z[N]] = d[4][d[6]][v[X[N]]];
                        else
                        v[z[N]] = v[D[N]][v[X[N]]];
                      end;
                      else
                        if uu ~= 89 then
                        n[X[N]][v[z[N]]] = v[D[N]];
                        else
                        v[z[N]] = T[N] .. v[D[N]];
                      end;
                    end;
                  end;
                  else
                    if uu >= 98 then
                      if uu >= 100 then
                        if uu < 101 then
                        local Du, mu, zu = D[N], v[X[N]];
                          repeat
                          local gu = mu % 4294967296;
                            if gu ~= gu then
                            zu = 0;
                            break;
                          end;
                          zu = gu - gu % 1;
                        until true;
                        v[Du] = zu;
                        else
                          if uu == 102 then
                          d, y, l = X[N], z[N], D[N];
                          h = d + y;
                          v[d] = B(v[d](A(v, d + 1, h)));
                          else
                          N = if v[X[N]] <= D[N] then
                          N
                          else
                          z[N];
                        end;
                      end;
                      else
                        if uu == 99 then
                        v[X[N]] = R(v[z[N]], v[D[N]]);
                        else
                        N = if v[X[N]] < z[N] then
                        N
                        else
                        D[N];
                      end;
                    end;
                    else
                      if uu >= 96 then
                        if uu == 97 then
                        v[D[N]] = v[z[N]] > v[X[N]];
                        else
                        N = if L[N] < v[X[N]] then
                        N
                        else
                        D[N];
                      end;
                      else
                        if uu ~= 95 then
                        v[D[N]] = v[z[N]] == T[N];
                        else
                        v[X[N]] = v[D[N]](v[z[N]]);
                      end;
                    end;
                  end;
                end;
                else
                  if uu >= 77 then
                    if uu >= 81 then
                      if uu < 83 then
                        if uu ~= 82 then
                        v[z[N]] = not v[X[N]];
                        else
                        d = X[N];
                        v[d], v[d + 1] = J[N], v[z[N]];
                      end;
                      else
                        if uu < 84 then
                        N = v[X[N]];
                        else
                          if uu == 85 then
                          y, d =(H(D[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911)))), z[N] + 1;
                            for Du = 1, X[N], 1 do
                            y = R(H(y,(M(y, 13))), 536870911);
                            y = H(y,(x(y, 13)));
                            y = R(H(y,(M(y, 14))), 536870911);
                            z[d] = H(z[d],(R(x(y, 0), 127)));
                            D[d] = H(D[d],(R(x(y, 7), 127)));
                            X[d] = H(X[d],(R(x(y, 14), 127)));
                            u[d] = H(u[d],(R(x(y, 21), 127)));
                            d = d + 1;
                          end;
                          u[N] = 28;
                          else
                          v[X[N]] = n[z[N]];
                        end;
                      end;
                    end;
                    else
                      if uu < 79 then
                        if uu ~= 78 then
                        v[D[N]] = H(L[N], T[N]);
                        else
                        v[D[N]] = q;
                      end;
                      else
                        if uu == 80 then
                        Lu = v[X[N]];
                        else
                        N = if v[D[N]] then
                        z[N]
                        else
                        X[N];
                      end;
                    end;
                  end;
                  else
                    if uu < 73 then
                      if uu < 71 then
                        if uu ~= 70 then
                        v[z[N]][T[N]] = J[N];
                        else
                        v[X[N]] = R(v[z[N]], D[N]);
                      end;
                      elseif uu == 72 then
                      local Du, mu, zu = z[N], H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911))), j[6];
                      local gu = H(zu[Du], 233644010);
                      zu[Du] = gu;
                      zu, Du = j[5], gu + 1;
                      gu = _(zu, Du);
                      local Xu, Ju;
                        if gu < 128 then
                        Xu, Ju = gu, Du + 1;
                        else
                        local Su = _(zu, Du + 1);
                          if Su < 128 then
                          Xu, Ju = gu - 128 + Su * 128, Du + 2;
                          else
                          local au = _(zu, Du + 2);
                            if au < 128 then
                            Xu, Ju = gu - 128 +(Su - 128) * 128 + au * 16384, Du + 3;
                            else
                            local Tu = _(zu, Du + 3);
                            Xu, Ju =(gu - 128) * 2097152 +(Su - 128) * 16384 +(au - 128) + Tu % 128 * 128 +(Tu - Tu % 128) * 2097152, Du + 4;
                          end;
                        end;
                      end;
                      gu, Du = mu * 16843009, Ju + Xu;
                      local Su = Du - Xu % 4;
                        for Xu = Ju, Su - 1, 4 do
                        Z(zu, Xu,(H(P(zu, Xu), gu)));
                      end;
                        for gu = Su, Du - 1, 1 do
                        F(zu, gu,(H(_(zu, gu), mu)));
                      end;
                      z[N] = 185;
                      D[N] = 190;
                      X[N] = 250;
                      u[N] = 28;
                      else
                      v[X[N]] = Lu;
                    end;
                    else
                      if uu < 75 then
                        if uu ~= 74 then
                        v[X[N]] = b(v[D[N]], L[N]);
                        else
                        d, y = z[N], v[X[N]];
                        v[d + 1] = y;
                        v[d] = y[J[N]];
                      end;
                      else
                        if uu ~= 76 then
                        d = n[z[N]];
                        v[X[N]] = d[4][d[6]];
                        else
                        d, y, l = D[N], { ... }, z[N];
                        U(y, 1, d - 1, l, v);
                        v[l + d - 1] = B(r(d, ...));
                      end;
                    end;
                  end;
                end;
              end;
            end;
            else
              if uu >= 34 then
                if uu >= 51 then
                  if uu < 60 then
                    if uu >= 55 then
                      if uu < 57 then
                        if uu == 56 then
                        v[D[N]] = O[T[N]];
                        else
                        v[D[N]] = v[z[N]] > X[N];
                      end;
                      elseif uu < 58 then
                      v[z[N]] = b(v[D[N]], v[X[N]]);
                      elseif uu ~= 59 then
                      v[X[N]] = z[N];
                      else
                      v[z[N]] = v[X[N]] - J[N];
                    end;
                    else
                      if uu >= 53 then
                        if uu == 54 then
                        v[X[N]] = v[D[N]] == z[N];
                        else
                        v[X[N]] = v[z[N]] == v[D[N]];
                      end;
                      else
                        if uu ~= 52 then
                        C, w, W, m = i[8], i[5], i[7], i[6];
                        i = i[9];
                        else
                        v[D[N]] = X[N] + v[z[N]];
                      end;
                    end;
                  end;
                  else
                    if uu >= 64 then
                      if uu >= 66 then
                        if uu < 67 then
                        local r, Du, mu = z[N], v[X[N]], v[D[N]];
                        local zu, gu = R(Du, 4294967295), R(mu, 4294967295);
                        local mu, Xu, Ju, Su = R(zu, 65535), x(zu, 16), R(gu, 65535), x(gu, 16);
                        zu = R(mu * Ju + M(R(mu * Su + Xu * Ju, 65535), 16), 4294967295);
                        gu = nil;
                          repeat
                          Du = zu % 4294967296;
                            if Du ~= Du then
                            gu = 0;
                            break;
                          end;
                          gu = Du - Du % 1;
                        until true;
                        v[r] = gu;
                        elseif uu ~= 68 then
                        v[X[N]] = L[N];
                        else
                        v[X[N]] = n[D[N]][v[z[N]]];
                      end;
                      elseif uu ~= 65 then
                      v[D[N]] = v[X[N]] % z[N];
                      else
                      v[D[N]] = H(v[z[N]], v[X[N]]);
                    end;
                    elseif uu < 62 then
                      if uu == 61 then
                      v[D[N]] = v[z[N]] <= X[N];
                      else
                      v[X[N]] = v[D[N]][z[N]];
                    end;
                    elseif uu == 63 then
                    v[D[N]] = v[z[N]] + T[N];
                    else
                    v[X[N]] = #v[D[N]];
                  end;
                end;
                else
                  if uu >= 42 then
                    if uu < 46 then
                      if uu >= 44 then
                        if uu ~= 45 then
                        C += W;
                        d = if W <= 0 then
                        C >= w
                        else
                        C <= w;
                          if d then
                          v[X[N]] = C;
                          N = z[N];
                          else
                          N = D[N];
                        end;
                        else
                        d, y, l = D[N], z[N], X[N];
                        h, V = v[d], d + y;
                        k = v[V];
                        U(v, d + 1, V - 1, l + 1, h);
                        U(k, 1, k.n, l + y, h);
                      end;
                      else
                        if uu ~= 43 then
                        N = if v[z[N]] then
                        D[N]
                        else
                        X[N];
                        else
                        v[X[N]] = v[z[N]] .. J[N];
                      end;
                    end;
                    else
                      if uu < 48 then
                        if uu ~= 47 then
                        v[X[N]] = v[D[N]] < L[N];
                        else
                        d, y, l = D[N], X[N], z[N];
                        h, V = d + l - 1, d + y;
                        k = v[V];
                        G = k.n;
                        f = y + G - 1;
                        k.n = f;
                        U(k, 1, G, y, k);
                        U(v, d + 1, V - 1, 1, k);
                        K = B(v[d](A(k, 1, k.n)));
                        U(K, 1, l, d, v);
                      end;
                      else
                        if uu >= 49 then
                          if uu == 50 then
                          v[D[N]][v[X[N]]] = v[z[N]];
                          else
                          v[z[N]] = n[X[N]][J[N]];
                        end;
                        else
                        v[z[N]] = v[D[N]] // v[X[N]];
                      end;
                    end;
                  end;
                  else
                    if uu >= 38 then
                      if uu < 40 then
                        if uu == 39 then
                        v[D[N]][L[N]] = X[N];
                        else
                        v[X[N]](J[N]);
                      end;
                      else
                        if uu == 41 then
                        v[D[N]](L[N], T[N]);
                        else
                        N = if v[z[N]] ~= J[N] then
                        X[N]
                        else
                        N;
                      end;
                    end;
                    else
                      if uu < 36 then
                        if uu ~= 35 then
                        d, y, l = D[N], X[N], z[N];
                        h = d + y;
                        V = v[h];
                        k = V.n;
                        G = y + k - 1;
                        V.n = G;
                        U(V, 1, k, y, V);
                        U(v, d + 1, h - 1, 1, V);
                        v[d] = B(v[d](A(V, 1, V.n)));
                        else
                        N = if L[N] <= v[D[N]] then
                        N
                        else
                        X[N];
                      end;
                      else
                        if uu ~= 37 then
                        v[z[N]] = { };
                        else
                          if p then
                            for r in Q, p, nil do
                            local Du = p[r];
                              if Du then
                              Du[4] = Du;
                              Du[5] = v[r];
                              Du[6] = 5;
                              p[r] = nil;
                            end;
                          end;
                        end;
                          if e then
                            for r, Du in Q, e, nil do
                            local mu = Du[5];
                              if e then
                              Du = e[r];
                                if Du then
                                local zu = s(mu);
                                U(v, r, r + mu - 1, 1, zu);
                                Du[4] = zu;
                                Du[6] = 1;
                                e[r] = nil;
                              end;
                            end;
                          end;
                        end;
                        return L[N];
                      end;
                    end;
                  end;
                end;
              end;
              else
                if uu < 17 then
                  if uu >= 8 then
                    if uu < 12 then
                      if uu >= 10 then
                        if uu == 11 then
                        v[D[N]] = v[z[N]] // X[N];
                        else
                        v[z[N]](v[X[N]], v[D[N]]);
                      end;
                      else
                        if uu == 9 then
                        v[X[N]] = v[z[N]] + v[D[N]];
                        else
                        d, y, l, h = X[N], D[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), z[N];
                        V = d < 2097152 and 7 or 14;
                        k, G = R(d, M(1, V) - 1), x(d, V);
                        D[N] = H(y, 69,(R(x(l, 7), 127)));
                        u[N] = H(G, 13,(R(x(l, 21), 127)));
                        X[N] = H(k, 114,(R(x(l, 14), 127)));
                        z[N] = H(h, 44,(R(l, 127)));
                        N = N - 1;
                      end;
                    end;
                    else
                      if uu < 14 then
                        if uu == 13 then
                          if p then
                          local r = D[N];
                          local Du = p[r];
                            if Du then
                            Du[4] = Du;
                            Du[5] = v[r];
                            Du[6] = 5;
                            p[r] = nil;
                          end;
                        end;
                        else
                        v[D[N]] = v[z[N]];
                      end;
                      elseif uu < 15 then
                      local r, Du, mu = X[N], D[N], j[6];
                      local zu = H(mu[r], 233644010);
                      mu[r] = zu;
                      r, mu = j[5], zu + 1;
                      zu = _(r, mu);
                      local gu, Xu;
                        if zu < 128 then
                        gu, Xu = zu, mu + 1;
                        else
                        local Ju = _(r, mu + 1);
                          if Ju < 128 then
                          gu, Xu = zu - 128 + Ju * 128, mu + 2;
                          else
                          local Su = _(r, mu + 2);
                            if Su < 128 then
                            gu, Xu = zu - 128 +(Ju - 128) * 128 + Su * 16384, mu + 3;
                            else
                            local au = _(r, mu + 3);
                            gu, Xu =(zu - 128) * 2097152 +(Ju - 128) * 16384 +(Su - 128) + au % 128 * 128 +(au - au % 128) * 2097152, mu + 4;
                          end;
                        end;
                      end;
                      mu, zu = Du * 16843009, Xu + gu;
                      local Ju = zu - gu % 4;
                        for gu = Xu, Ju - 1, 4 do
                        Z(r, gu,(H(P(r, gu), mu)));
                      end;
                        for mu = Ju, zu - 1, 1 do
                        F(r, mu,(H(_(r, mu), Du)));
                      end;
                      X[N] = 134;
                      D[N] = 189;
                      z[N] = 167;
                      u[N] = 28;
                      elseif uu ~= 16 then
                      v[X[N]] = v[D[N]] * v[z[N]];
                      else
                        if p then
                          for r in Q, p, nil do
                          local Du = p[r];
                            if Du then
                            Du[4] = Du;
                            Du[5] = v[r];
                            Du[6] = 5;
                            p[r] = nil;
                          end;
                        end;
                      end;
                        if e then
                          for r, Du in Q, e, nil do
                          local mu = Du[5];
                            if e then
                            Du = e[r];
                              if Du then
                              local zu, gu = r + mu - 1, s(mu);
                              U(v, r, zu, 1, gu);
                              Du[4] = gu;
                              Du[6] = 1;
                              e[r] = nil;
                            end;
                          end;
                        end;
                      end;
                      return v[D[N]](v[X[N]], A(v[z[N]], 1, v[z[N]].n));
                    end;
                  end;
                  else
                    if uu >= 4 then
                      if uu >= 6 then
                        if uu == 7 then
                        q = v[D[N]];
                        else
                        d, y = { ... }, D[N];
                        U(d, 1, X[N], y, v);
                      end;
                      else
                        if uu == 5 then
                        v[X[N]] = v[z[N]] ~= D[N];
                        else
                        n[X[N]][L[N]] = D[N];
                      end;
                    end;
                    else
                      if uu >= 2 then
                        if uu ~= 3 then
                          if p then
                            for r in Q, p, nil do
                            local Du = p[r];
                              if Du then
                              Du[4] = Du;
                              Du[5] = v[r];
                              Du[6] = 5;
                              p[r] = nil;
                            end;
                          end;
                        end;
                          if e then
                            for r, Du in Q, e, nil do
                            local mu = Du[5];
                              if e then
                              Du = e[r];
                                if Du then
                                local zu, gu = r + mu, s(mu);
                                U(v, r, zu - 1, 1, gu);
                                Du[4] = gu;
                                Du[6] = 1;
                                e[r] = nil;
                              end;
                            end;
                          end;
                        end;
                        return;
                        else
                        v[z[N]] = v[D[N]] * T[N];
                      end;
                      else
                        if uu == 1 then
                        d = n[D[N]];
                        d[4][d[6]] = L[N];
                        else
                        d = n[D[N]];
                        d[4][d[6]] = v[X[N]];
                      end;
                    end;
                  end;
                end;
                else
                  if uu < 25 then
                    if uu < 21 then
                      if uu < 19 then
                      N = if uu == 18 then
                        if v[X[N]] ~= z[N] then
                        D[N]
                        else
                        N
                        else
                          if v[z[N]] ~= v[D[N]] then
                          X[N]
                          else
                          N;
                          else
                            if uu ~= 20 then
                            local r, Du, mu = z[N], H(D[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911))), j[6];
                            local zu = H(mu[r], 233644010);
                            mu[r] = zu;
                            mu, r = j[5], zu + 1;
                            zu = _(mu, r);
                            local gu, Xu;
                              if zu < 128 then
                              gu, Xu = zu, r + 1;
                              else
                              local Ju = _(mu, r + 1);
                                if Ju < 128 then
                                gu, Xu = zu - 128 + Ju * 128, r + 2;
                                else
                                local Su = _(mu, r + 2);
                                  if Su < 128 then
                                  gu, Xu = zu - 128 +(Ju - 128) * 128 + Su * 16384, r + 3;
                                  else
                                  local au = _(mu, r + 3);
                                  gu, Xu =(zu - 128) * 2097152 +(Ju - 128) * 16384 +(Su - 128) + au % 128 * 128 +(au - au % 128) * 2097152, r + 4;
                                end;
                              end;
                            end;
                            r, zu = Du * 16843009, Xu + gu;
                            local Ju = zu - gu % 4;
                              for gu = Xu, Ju - 1, 4 do
                              Z(mu, gu,(H(P(mu, gu), r)));
                            end;
                              for r = Ju, zu - 1, 1 do
                              F(mu, r,(H(_(mu, r), Du)));
                            end;
                            z[N] = 93;
                            D[N] = 214;
                            X[N] = 98;
                            u[N] = 28;
                            else
                            v[D[N]] = v[X[N]][L[N]];
                          end;
                        end;
                        else
                          if uu >= 23 then
                            if uu ~= 24 then
                            v[X[N]](v[z[N]]);
                            else
                            v[X[N]] = B(v[D[N]]());
                          end;
                          else
                            if uu == 22 then
                            N = if v[X[N]] < L[N] then
                            N
                            else
                            D[N];
                            else
                            d, y, l = z[N], D[N], X[N];
                            h, V, k = d + l - 1, d + y, B(v[d](A(v, d + 1, d + y)));
                            U(k, 1, l, d, v);
                          end;
                        end;
                      end;
                      else
                        if uu < 29 then
                          if uu >= 27 then
                            if not(uu == 28) then
                            v[D[N]] = R(v[X[N]], L[N]);
                          end;
                          else
                            if uu == 26 then
                            d = D[N];
                            v[d], v[d + 1] = v[z[N]], v[X[N]];
                            else
                            ju = i;
                            i, d = {[9] = ju,[7] = W,[6] = m,[8] = C,[5] = w }, D[N];
                            W, w = v[d + 2] + 0, v[d + 1] + 0;
                            C = v[d] - W;
                            N = z[N];
                          end;
                        end;
                        else
                          if uu < 31 then
                            if uu ~= 30 then
                            v[z[N]] = H(v[D[N]], T[N]);
                            else
                            N = X[N];
                          end;
                          else
                            if uu < 32 then
                            N = if D[N] < v[z[N]] then
                            N
                            else
                            X[N];
                            else
                              if uu ~= 33 then
                              v[D[N]] = v[X[N]] ~= L[N];
                              else
                              d = D[N];
                              v[d], v[d + 1] = X[N], z[N];
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
              N = N + 1;
            end;
            else
            q, Lu, N, t = c, Y, a, g;
          end;
            if t == 40 then
              while true do
              local g = X[N];
                if g < 72 then
                  if g >= 36 then
                    if g >= 54 then
                      if g >= 63 then
                        if g >= 67 then
                          if g < 69 then
                            if g ~= 68 then
                            v[u[N]] = B(v[z[N]](v[D[N]]));
                            else
                            v[z[N]] = v[u[N]];
                          end;
                          else
                            if g < 70 then
                            v[D[N]] = q;
                            else
                              if g == 71 then
                              d = u[N];
                              v[d], v[d + 1] = v[D[N]], v[z[N]];
                              else
                              v[z[N]] = v[D[N]] % u[N];
                            end;
                          end;
                        end;
                        else
                          if g < 65 then
                            if g ~= 64 then
                            v[D[N]] = v[u[N]][z[N]];
                            else
                            v[D[N]] = n[u[N]];
                          end;
                          elseif g ~= 66 then
                            if p then
                            local a = z[N];
                            local Y = p[a];
                              if Y then
                              Y[4] = Y;
                              Y[5] = v[a];
                              Y[6] = 5;
                              p[a] = nil;
                            end;
                          end;
                          else
                          local a, Y, c = u[N], H(D[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911))), j[6];
                          local r = H(c[a], 233644010);
                          c[a] = r;
                          a, c = j[5], r + 1;
                          r = _(a, c);
                          local uu, ju;
                            if r < 128 then
                            uu, ju = r, c + 1;
                            else
                            local Du = _(a, c + 1);
                              if Du < 128 then
                              uu, ju = r - 128 + Du * 128, c + 2;
                              else
                              local mu = _(a, c + 2);
                                if mu < 128 then
                                uu, ju = r - 128 +(Du - 128) * 128 + mu * 16384, c + 3;
                                else
                                local zu = _(a, c + 3);
                                uu, ju =(r - 128) * 2097152 +(Du - 128) * 16384 +(mu - 128) + zu % 128 * 128 +(zu - zu % 128) * 2097152, c + 4;
                              end;
                            end;
                          end;
                          r, c = Y * 16843009, ju + uu;
                          local Du = c - uu % 4;
                            for uu = ju, Du - 1, 4 do
                            Z(a, uu,(H(P(a, uu), r)));
                          end;
                            for r = Du, c - 1, 1 do
                            F(a, r,(H(_(a, r), Y)));
                          end;
                          u[N] = 151;
                          D[N] = 96;
                          z[N] = 241;
                          X[N] = 29;
                        end;
                      end;
                      else
                        if g >= 58 then
                          if g < 60 then
                            if g == 59 then
                            d = n[z[N]];
                            d[4][d[6]][S[N]] = v[D[N]];
                            else
                            v[D[N]]();
                          end;
                          else
                            if g >= 61 then
                              if g ~= 62 then
                                if p then
                                  for a in Q, p, nil do
                                  local Y = p[a];
                                    if Y then
                                    Y[4] = Y;
                                    Y[5] = v[a];
                                    Y[6] = 5;
                                    p[a] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for a, Y in Q, e, nil do
                                  local c = Y[5];
                                    if e then
                                    Y = e[a];
                                      if Y then
                                      local r = s(c);
                                      U(v, a, a + c - 1, 1, r);
                                      Y[4] = r;
                                      Y[6] = 1;
                                      e[a] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return v[D[N]](v[u[N]]);
                              else
                              N = z[N];
                            end;
                            else
                            d = n[u[N]];
                            d[4][d[6]] = J[N];
                          end;
                        end;
                        else
                          if g < 56 then
                            if g ~= 55 then
                            v[D[N]](A(v[z[N]], 1, v[z[N]].n));
                            else
                            v[z[N]] = v[D[N]] - u[N];
                          end;
                          else
                            if g ~= 57 then
                            q = v[D[N]];
                            else
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r, uu = a + c - 1, s(c);
                                    U(v, a, r, 1, uu);
                                    Y[4] = uu;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[D[N]], L[N];
                          end;
                        end;
                      end;
                    end;
                    else
                      if g >= 45 then
                        if g < 49 then
                          if g < 47 then
                            if g == 46 then
                            v[z[N]] = v[u[N]] % v[D[N]];
                            else
                            d = u[N];
                            local a, Y, c = C();
                              if a then
                              v[d] = Y;
                              v[d + 1] = c;
                              N = z[N];
                              else
                              N = D[N];
                            end;
                            y, l, h = a, Y, c;
                          end;
                          else
                            if g == 48 then
                            local a, Y, c = D[N], v[z[N]], v[u[N]];
                            local r, uu = R(Y, 4294967295), R(c, 4294967295);
                            local c, ju, Du, mu = R(r, 65535), x(r, 16), R(uu, 65535), x(uu, 16);
                            Y = R(c * Du + M(R(c * mu + ju * Du, 65535), 16), 4294967295);
                            uu = nil;
                              repeat
                              mu = Y % 4294967296;
                                if mu ~= mu then
                                uu = 0;
                                break;
                              end;
                              uu = mu - mu % 1;
                            until true;
                            v[a] = uu;
                            else
                            v[u[N]] = D[N];
                          end;
                        end;
                        else
                          if g < 51 then
                            if g == 50 then
                            y, d =(H(D[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911)))), u[N] + 1;
                              for a = 1, z[N], 1 do
                              y = R(H(y,(M(y, 13))), 536870911);
                              y = H(y,(x(y, 13)));
                              y = R(H(y,(M(y, 14))), 536870911);
                              u[d] = H(u[d],(R(x(y, 0), 127)));
                              D[d] = H(D[d],(R(x(y, 7), 127)));
                              z[d] = H(z[d],(R(x(y, 14), 127)));
                              X[d] = H(X[d],(R(x(y, 21), 127)));
                              d = d + 1;
                            end;
                            X[N] = 29;
                            else
                            v[D[N]] = z;
                          end;
                          else
                            if g < 52 then
                            v[u[N]][J[N]] = v[z[N]];
                            else
                              if g ~= 53 then
                              N = if D[N] < v[z[N]] then
                              N
                              else
                              u[N];
                              else
                              C, w, W, m = i[8], i[5], i[7], i[6];
                              i = i[9];
                            end;
                          end;
                        end;
                      end;
                      else
                        if g >= 40 then
                          if g < 42 then
                            if g == 41 then
                            v[u[N]] = v[z[N]] * J[N];
                            else
                            v[D[N]] = B(v[z[N]]());
                          end;
                          else
                            if g >= 43 then
                              if g == 44 then
                              v[D[N]] = z[N] * v[u[N]];
                              else
                              v[u[N]] = X;
                            end;
                            else
                            N = if v[z[N]] then
                            u[N]
                            else
                            D[N];
                          end;
                        end;
                        else
                          if g >= 38 then
                            if g == 39 then
                            C += W;
                            d = if W <= 0 then
                            C >= w
                            else
                            C <= w;
                              if d then
                              v[u[N]] = C;
                              N = z[N];
                              else
                              N = D[N];
                            end;
                            else
                            v[u[N]] = D;
                          end;
                          else
                            if g ~= 37 then
                            v[z[N]][J[N]] = u[N];
                            else
                            N = if v[D[N]] <= v[u[N]] then
                            N
                            else
                            z[N];
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if g >= 18 then
                    local a;
                      if g < 27 then
                        if g >= 22 then
                          if g >= 24 then
                            if g >= 25 then
                              if g == 26 then
                              v[z[N]] = v[D[N]] - v[u[N]];
                              else
                              d = n[u[N]];
                              d[4][d[6]][v[z[N]]] = v[D[N]];
                            end;
                            else
                            N = if v[u[N]] ~= z[N] then
                            D[N]
                            else
                            N;
                          end;
                          else
                            if g == 23 then
                            v[u[N]](L[N], v[D[N]]);
                            else
                            a = i;
                            i, d = {[9] = a,[7] = W,[6] = m,[8] = C,[5] = w }, u[N];
                            W, w = v[d + 2] + 0, v[d + 1] + 0;
                            C = v[d] - W;
                            N = D[N];
                          end;
                        end;
                        else
                          if g >= 20 then
                            if g == 21 then
                            d, y, l, h = D[N], z[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), u[N];
                            V = d < 16384 and 7 or(d < 2097152 and 14 or 21);
                            k, G = x(d, V), R(d, M(1, V) - 1);
                            D[N] = H(G, 122,(R(x(l, 7), 127)));
                            z[N] = H(y, 17,(R(x(l, 14), 127)));
                            X[N] = H(k, 2,(R(x(l, 21), 127)));
                            u[N] = H(h, 36,(R(l, 127)));
                            N = N - 1;
                            else
                            v[u[N]] = v[D[N]] * v[z[N]];
                          end;
                          else
                          local Y, c, r = d, y, l;
                            if g ~= 19 then
                            v[z[N]] = v[u[N]] + v[D[N]];
                            else
                            d = D[N];
                            l = d + z[N];
                              if p then
                                for uu in Q, p, nil do
                                local ju = p[uu];
                                  if ju then
                                  ju[4] = ju;
                                  ju[5] = v[uu];
                                  ju[6] = 5;
                                  p[uu] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for uu, ju in Q, e, nil do
                                local Du = ju[5];
                                  if e then
                                  ju = e[uu];
                                    if ju then
                                    local mu, zu = uu + Du - 1, s(Du);
                                    U(v, uu, mu, 1, zu);
                                    ju[4] = zu;
                                    ju[6] = 1;
                                    e[uu] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[d](A(v, d + 1, l));
                          end;
                          d, y, l = Y, c, r;
                        end;
                      end;
                      else
                        if g >= 31 then
                          if g < 33 then
                            if g == 32 then
                            d, y, l = u[N], z[N], D[N];
                            h, V = v[d], d + y;
                            k = v[V];
                            U(v, d + 1, V - 1, l + 1, h);
                            U(k, 1, k.n, l + y, h);
                            else
                            a = i;
                            i, d, y = {[9] = a,[7] = W,[6] = m,[8] = C,[5] = w }, D[N], E(o);
                            y(I, v[d], v[d + 1], v[d + 2]);
                            m = u[N];
                            N, C = z[N], y;
                          end;
                          else
                            if g >= 34 then
                              if g ~= 35 then
                              local a, Y, c = u[N], v[z[N]], D[N];
                              local r, uu = R(Y, 4294967295), R(c, 4294967295);
                              local Y, c, ju, Du = R(r, 65535), x(r, 16), R(uu, 65535), x(uu, 16);
                              r = R(Y * ju + M(R(Y * Du + c * ju, 65535), 16), 4294967295);
                              ju = nil;
                                repeat
                                Y = r % 4294967296;
                                  if Y ~= Y then
                                  ju = 0;
                                  break;
                                end;
                                ju = Y - Y % 1;
                              until true;
                              v[a] = ju;
                              else
                              v[z[N]] = I[u[N]];
                            end;
                            else
                            local a, Y, c = u[N], D[N], j[6];
                            local r = H(c[a], 233644010);
                            c[a] = r;
                            c, a = j[5], r + 1;
                            r = _(c, a);
                            local uu, ju;
                              if r < 128 then
                              uu, ju = r, a + 1;
                              else
                              local Du = _(c, a + 1);
                                if Du < 128 then
                                uu, ju = r - 128 + Du * 128, a + 2;
                                else
                                local mu = _(c, a + 2);
                                  if mu < 128 then
                                  uu, ju = r - 128 +(Du - 128) * 128 + mu * 16384, a + 3;
                                  else
                                  local zu = _(c, a + 3);
                                  uu, ju =(r - 128) * 2097152 +(Du - 128) * 16384 +(mu - 128) + zu % 128 * 128 +(zu - zu % 128) * 2097152, a + 4;
                                end;
                              end;
                            end;
                            r, a = Y * 16843009, ju + uu;
                            local Du = a - uu % 4;
                              for uu = ju, Du - 1, 4 do
                              Z(c, uu,(H(P(c, uu), r)));
                            end;
                              for r = Du, a - 1, 1 do
                              F(c, r,(H(_(c, r), Y)));
                            end;
                            u[N] = 210;
                            D[N] = 132;
                            z[N] = 155;
                            X[N] = 29;
                          end;
                        end;
                        else
                          if g >= 29 then
                            if g == 30 then
                            v[D[N]] = O[L[N]];
                          end;
                          elseif g == 28 then
                          v[u[N]] = H(v[D[N]], L[N]);
                          else
                          v[z[N]] = v[D[N]][S[N]];
                        end;
                      end;
                    end;
                    else
                      if g >= 9 then
                        if g < 13 then
                          if g >= 11 then
                            if g == 12 then
                            v[D[N]] = v[z[N]] / u[N];
                            else
                            v[D[N]] = v[u[N]] == z[N];
                          end;
                          else
                            if g ~= 10 then
                            N = v[u[N]];
                            else
                            v[z[N]] = J[N];
                          end;
                        end;
                        else
                          if g < 15 then
                            if g ~= 14 then
                            v[z[N]] = v[u[N]] + J[N];
                            else
                            v[z[N]] = v[u[N]] ~= D[N];
                          end;
                          else
                            if g >= 16 then
                              if g ~= 17 then
                              v[u[N]] = v[D[N]](v[z[N]]);
                              else
                              y, d =(H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911)))), u[N] + 1;
                                for a = 1, z[N], 1 do
                                y = R(H(y,(M(y, 13))), 536870911);
                                y = H(y,(x(y, 13)));
                                y = R(H(y,(M(y, 14))), 536870911);
                                u[d] = H(u[d],(R(x(y, 0), 127)));
                                D[d] = H(D[d],(R(x(y, 7), 127)));
                                z[d] = H(z[d],(R(x(y, 14), 127)));
                                X[d] = H(X[d],(R(x(y, 21), 127)));
                                d = d + 1;
                              end;
                              X[N] = 29;
                            end;
                            else
                            v[z[N]](J[N]);
                          end;
                        end;
                      end;
                      else
                        if g < 4 then
                          if g >= 2 then
                            if g == 3 then
                            v[u[N]] = v[z[N]](A(v[D[N]], 1, v[D[N]].n));
                            else
                            local a, Y, c = u[N], H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911))), j[6];
                            local r = H(c[a], 233644010);
                            c[a] = r;
                            c, a = j[5], r + 1;
                            r = _(c, a);
                            local uu, ju;
                              if r < 128 then
                              uu, ju = r, a + 1;
                              else
                              local Du = _(c, a + 1);
                                if Du < 128 then
                                uu, ju = r - 128 + Du * 128, a + 2;
                                else
                                local mu = _(c, a + 2);
                                  if mu < 128 then
                                  uu, ju = r - 128 +(Du - 128) * 128 + mu * 16384, a + 3;
                                  else
                                  local zu = _(c, a + 3);
                                  uu, ju =(r - 128) * 2097152 +(Du - 128) * 16384 +(mu - 128) + zu % 128 * 128 +(zu - zu % 128) * 2097152, a + 4;
                                end;
                              end;
                            end;
                            r, a = Y * 16843009, ju + uu;
                            local Du = a - uu % 4;
                              for uu = ju, Du - 1, 4 do
                              Z(c, uu,(H(P(c, uu), r)));
                            end;
                              for r = Du, a - 1, 1 do
                              F(c, r,(H(_(c, r), Y)));
                            end;
                            u[N] = 177;
                            D[N] = 11;
                            z[N] = 56;
                            X[N] = 29;
                          end;
                          else
                            if g ~= 1 then
                            v[u[N]] = v[z[N]] / v[D[N]];
                            else
                            d = n[D[N]];
                            v[z[N]] = d[4][d[6]][v[u[N]]];
                          end;
                        end;
                        else
                          if g < 6 then
                            if g == 5 then
                            v[u[N]] = D[N] + v[z[N]];
                            else
                            d = n[u[N]];
                            d[4][d[6]][v[z[N]]] = J[N];
                          end;
                          else
                            if g < 7 then
                            d, y = z[N], v[u[N]];
                            v[d + 1] = y;
                            v[d] = y[J[N]];
                            else
                              if g ~= 8 then
                              d = D[N];
                              v[d], v[d + 1] = S[N], z[N];
                              else
                              d = z[N];
                              v[d], v[d + 1] = D[N], u[N];
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
                else
                  if g < 108 then
                    if g >= 90 then
                      if g >= 99 then
                        if g >= 103 then
                          if g >= 105 then
                            if g < 106 then
                            v[u[N]](L[N], J[N]);
                            else
                              if g == 107 then
                              N = if v[D[N]] < v[u[N]] then
                              N
                              else
                              z[N];
                              else
                              d = n[D[N]];
                              d[4][d[6]][S[N]] = L[N];
                            end;
                          end;
                          else
                            if g ~= 104 then
                            v[z[N]] = b(v[u[N]], v[D[N]]);
                            elseif p then
                            local a = D[N];
                            local Y = p[a];
                              if Y then
                              Y[4] = Y;
                              Y[5] = v[a];
                              Y[6] = 5;
                              p[a] = nil;
                            end;
                            a = u[N];
                            Y = p[a];
                              if Y then
                              Y[4] = Y;
                              Y[5] = v[a];
                              Y[6] = 5;
                              p[a] = nil;
                            end;
                          end;
                        end;
                        else
                          if g < 101 then
                            if g == 100 then
                            v[z[N]] = v[D[N]][v[u[N]]];
                            else
                            v[D[N]] = n[z[N]][S[N]];
                          end;
                          else
                            if g ~= 102 then
                            v[D[N]] = not v[u[N]];
                            else
                            d, y, l = u[N], z[N], D[N];
                            h, V, k = d + l - 1, d + y, B(v[d](A(v, d + 1, d + y)));
                            U(k, 1, l, d, v);
                          end;
                        end;
                      end;
                      else
                        if g >= 94 then
                          if g < 96 then
                            if g == 95 then
                            v[z[N]] = v[u[N]] .. J[N];
                            else
                            v[z[N]] = v[u[N]]();
                          end;
                          else
                            if g < 97 then
                            local a;
                            local Y, c, r = u[N], L[N], J[N];
                            local uu = r[- 2];
                              if uu then
                              local ju = #uu / 3;
                                if ju > 0 then
                                a = { };
                                local Du, mu = p, e;
                                  for zu = 1, ju, 1 do
                                  local ju =(zu - 1) * 3;
                                  local gu, Xu = uu[ju + 3], uu[ju + 2];
                                    if gu == 0 then
                                    Du = Du or { };
                                    local Ju = Du[Xu];
                                      if Ju then
                                      else
                                      Ju = {[6] = Xu,[4] = v };
                                      Du[Xu] = Ju;
                                    end;
                                    a[zu] = Ju;
                                    else
                                      if gu == 3 then
                                      a[zu] = v[Xu];
                                      else
                                        if gu == 2 then
                                        a[zu] = n[Xu];
                                        else
                                          if gu == 1 then
                                          mu = mu or { };
                                          local gu = mu[Xu];
                                            if gu then
                                            else
                                            gu = {[4] = v,[5] = uu[ju + 1],[6] = Xu };
                                            mu[Xu] = gu;
                                          end;
                                          a[zu] = gu;
                                          else
                                        end;
                                      end;
                                    end;
                                  end;
                                end;
                                p, e = Du, mu;
                                else
                              end;
                              else
                            end;
                            uu = r[- 1];
                            r[uu] = a;
                            local a = c(A(r, 1, r[0]));
                            r[uu] = nil;
                            v[Y] = a;
                            else
                              if g ~= 98 then
                              v[z[N]] = H(v[u[N]], v[D[N]]);
                              else
                              v[z[N]] = v[D[N]] * u[N];
                            end;
                          end;
                        end;
                        else
                          if g >= 92 then
                            if g ~= 93 then
                            d = D[N];
                            v[d], v[d + 1] = z[N], S[N];
                            else
                            v[D[N]] = v[u[N]] == L[N];
                          end;
                          else
                            if g == 91 then
                            d, y, l = z[N], D[N], u[N];
                            h = d + y;
                            v[d] = B(v[d](A(v, d + 1, h)));
                            else
                            d = n[z[N]];
                            v[u[N]] = d[4][d[6]][J[N]];
                          end;
                        end;
                      end;
                    end;
                    else
                      if g >= 81 then
                        if g < 85 then
                          if g < 83 then
                            if g == 82 then
                            v[z[N]] = v[D[N]] ~= v[u[N]];
                            else
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r, uu = a + c - 1, s(c);
                                    U(v, a, r, 1, uu);
                                    Y[4] = uu;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[D[N]];
                          end;
                          else
                            if g ~= 84 then
                            v[D[N]] = L[N] .. v[u[N]];
                            else
                            d, y, l = z[N], u[N], D[N];
                            h = d + y;
                            V = v[h];
                            k = V.n;
                            G = y + k - 1;
                            V.n = G;
                            U(V, 1, k, y, V);
                            U(v, d + 1, h - 1, 1, V);
                            v[d] = B(v[d](A(V, 1, V.n)));
                          end;
                        end;
                        else
                          if g < 87 then
                            if g == 86 then
                            v[u[N]] = u;
                            else
                            v[D[N]] = v[z[N]] + u[N];
                          end;
                          else
                            if g >= 88 then
                              if g ~= 89 then
                              N = if v[D[N]] <= z[N] then
                              N
                              else
                              u[N];
                              else
                              v[D[N]] = n[z[N]][v[u[N]]];
                            end;
                            else
                            v[u[N]] = j;
                          end;
                        end;
                      end;
                      else
                        if g < 76 then
                          if g < 74 then
                            if g ~= 73 then
                            v[D[N]][v[z[N]]] = v[u[N]];
                            else
                            v[D[N]] = v[u[N]] > v[z[N]];
                          end;
                          else
                            if g ~= 75 then
                            v[D[N]] = v[z[N]] // v[u[N]];
                            else
                            d = n[u[N]];
                            d[4][d[6]] = v[D[N]];
                          end;
                        end;
                        else
                          if g < 78 then
                            if g ~= 77 then
                            d = z[N];
                            v[d], v[d + 1] = S[N], J[N];
                            else
                            d, y, l = D[N], z[N], u[N];
                            h = v[d];
                            U(v, d + 1, d + y, l + 1, h);
                          end;
                          else
                            if g < 79 then
                            v[D[N]](v[u[N]]);
                            elseif g == 80 then
                            v[D[N]] = R(v[z[N]], v[u[N]]);
                            else
                            v[D[N]] = v[z[N]] - S[N];
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if g >= 126 then
                      if g < 135 then
                        if g >= 130 then
                          if g >= 132 then
                            if g < 133 then
                            v[z[N]] = v[u[N]] .. v[D[N]];
                            elseif g == 134 then
                            v[z[N]] = { };
                            else
                            v[z[N]] = Lu;
                          end;
                          else
                            if g ~= 131 then
                            v[z[N]] = R(v[u[N]], D[N]);
                            else
                            y, d = D[N], z[N] + 1;
                              for a = 1, u[N], 1 do
                              y = R(H(y,(M(y, 13))), 536870911);
                              y = H(y,(x(y, 13)));
                              y = R(H(y,(M(y, 14))), 536870911);
                              u[d] = H(u[d],(R(x(y, 0), 127)));
                              D[d] = H(D[d],(R(x(y, 7), 127)));
                              z[d] = H(z[d],(R(x(y, 14), 127)));
                              X[d] = H(X[d],(R(x(y, 21), 127)));
                              d = d + 1;
                            end;
                            X[N] = 29;
                          end;
                        end;
                        else
                          if g < 128 then
                            if g ~= 127 then
                            d = D[N];
                            v[d], v[d + 1] = S[N], v[z[N]];
                            else
                            N = if v[z[N]] ~= J[N] then
                            u[N]
                            else
                            N;
                          end;
                          else
                            if g ~= 129 then
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r, uu = a + c - 1, s(c);
                                    U(v, a, r, 1, uu);
                                    Y[4] = uu;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return L[N];
                            else
                            N = if v[u[N]] then
                            z[N]
                            else
                            D[N];
                          end;
                        end;
                      end;
                      else
                        if g >= 140 then
                          if g < 142 then
                            if g == 141 then
                            v[z[N]] = O[J[N]][S[N]];
                            else
                            N = if v[D[N]] ~= v[u[N]] then
                            z[N]
                            else
                            N;
                          end;
                          else
                            if g < 143 then
                            v[D[N]][S[N]] = L[N];
                            else
                              if g ~= 144 then
                              d = n[z[N]];
                              v[u[N]] = d[4][d[6]];
                              else
                              v[D[N]] = v[z[N]] <= u[N];
                            end;
                          end;
                        end;
                        else
                          if g >= 137 then
                            if g < 138 then
                            v[z[N]] = v[D[N]] // u[N];
                            else
                              if g == 139 then
                              Lu = v[z[N]];
                              else
                              N = if u[N] <= v[D[N]] then
                              N
                              else
                              z[N];
                            end;
                          end;
                          elseif g ~= 136 then
                            if p then
                              for a in Q, p, nil do
                              local Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                            end;
                          end;
                            if e then
                              for a, Y in Q, e, nil do
                              local c = Y[5];
                                if e then
                                Y = e[a];
                                  if Y then
                                  local r = s(c);
                                  U(v, a, a + c - 1, 1, r);
                                  Y[4] = r;
                                  Y[6] = 1;
                                  e[a] = nil;
                                end;
                              end;
                            end;
                          end;
                          return;
                          else
                            if p then
                              for a in Q, p, nil do
                              local Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                            end;
                          end;
                            if e then
                              for a, Y in Q, e, nil do
                              local c = Y[5];
                                if e then
                                Y = e[a];
                                  if Y then
                                  local r = s(c);
                                  U(v, a, a + c - 1, 1, r);
                                  Y[4] = r;
                                  Y[6] = 1;
                                  e[a] = nil;
                                end;
                              end;
                            end;
                          end;
                          return v[D[N]], v[u[N]];
                        end;
                      end;
                    end;
                    else
                      if g >= 117 then
                        if g < 121 then
                          if g >= 119 then
                            if g == 120 then
                            v[z[N]] = v[u[N]] == v[D[N]];
                            else
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r = s(c);
                                    U(v, a, a + c - 1, 1, r);
                                    Y[4] = r;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return A(v[D[N]], 1, v[D[N]].n);
                          end;
                          else
                            if g == 118 then
                            t = z[N];
                            N = D[N] + 1;
                            break;
                            else
                            N = v[D[N]];
                          end;
                        end;
                        else
                          if g < 123 then
                            if g == 122 then
                            v[D[N]] = B(v[u[N]](L[N]));
                            else
                            v[u[N]] = b(v[D[N]], L[N]);
                          end;
                          elseif g < 124 then
                          v[z[N]](v[u[N]], A(v[D[N]], 1, v[D[N]].n));
                          elseif g ~= 125 then
                          v[D[N]] = M(v[z[N]], u[N]);
                          else
                            if p then
                              for a in Q, p, nil do
                              local Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                            end;
                          end;
                            if e then
                              for a, Y in Q, e, nil do
                              local c = Y[5];
                                if e then
                                Y = e[a];
                                  if Y then
                                  local r = s(c);
                                  U(v, a, a + c - 1, 1, r);
                                  Y[4] = r;
                                  Y[6] = 1;
                                  e[a] = nil;
                                end;
                              end;
                            end;
                          end;
                          return L[N], v[D[N]];
                        end;
                      end;
                      else
                        if g >= 112 then
                          if g >= 114 then
                            if g < 115 then
                            v[z[N]] = H(v[u[N]], D[N]);
                            else
                              if g ~= 116 then
                              d, y, l, h = u[N], D[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), z[N];
                              V = d < 2097152 and 7 or 14;
                              k, G = R(d, M(1, V) - 1), x(d, V);
                              D[N] = H(y, 45,(R(x(l, 7), 127)));
                              X[N] = H(G, 55,(R(x(l, 21), 127)));
                              z[N] = H(h, 105,(R(x(l, 14), 127)));
                              u[N] = H(k, 93,(R(l, 127)));
                              N -= 1;
                              else
                                if p then
                                  for a in Q, p, nil do
                                  local Y = p[a];
                                    if Y then
                                    Y[4] = Y;
                                    Y[5] = v[a];
                                    Y[6] = 5;
                                    p[a] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for a, Y in Q, e, nil do
                                  local c = Y[5];
                                    if e then
                                    Y = e[a];
                                      if Y then
                                      local r = s(c);
                                      U(v, a, a + c - 1, 1, r);
                                      Y[4] = r;
                                      Y[6] = 1;
                                      e[a] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return S[N], L[N];
                            end;
                          end;
                          else
                            if g == 113 then
                            N = if v[D[N]] < z[N] then
                            N
                            else
                            u[N];
                            else
                            v[z[N]] = R(v[D[N]], S[N]);
                          end;
                        end;
                        else
                          if g >= 110 then
                            if g ~= 111 then
                            local a, Y, c = D[N], v[u[N]];
                              repeat
                              local r = Y % 4294967296;
                                if r ~= r then
                                c = 0;
                                break;
                              end;
                              c = r - r % 1;
                            until true;
                            v[a] = c;
                            else
                            v[u[N]] = #v[z[N]];
                          end;
                          else
                            if g ~= 109 then
                            d, y, l = u[N], z[N], D[N];
                            h, V = d + l - 1, d + y;
                            k = v[V];
                            G = k.n;
                            f = y + G - 1;
                            k.n = f;
                            U(k, 1, G, y, k);
                            U(v, d + 1, V - 1, 1, k);
                            K = B(v[d](A(k, 1, k.n)));
                            U(K, 1, l, d, v);
                            else
                            v[D[N]] = v[u[N]] >= z[N];
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
              N = N + 1;
            end;
            else
          end;
            if t == 162 then
              while true do
              local g = u[N];
                if g < 94 then
                  if g < 47 then
                    if g < 23 then
                      if g >= 11 then
                        if g < 17 then
                          if g >= 14 then
                            if g < 15 then
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r = s(c);
                                    U(v, a, a + c - 1, 1, r);
                                    Y[4] = r;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return A(v[X[N]], 1, v[X[N]].n);
                            elseif g ~= 16 then
                            v[z[N]] = R(v[D[N]], X[N]);
                            else
                            y, d =(H(X[N],(R(H(q,(R(x(q, 29), 7))), 536870911)))), D[N] + 1;
                              for a = 1, z[N], 1 do
                              y = R(H(y,(M(y, 13))), 536870911);
                              y = H(y,(x(y, 13)));
                              y = R(H(y,(M(y, 14))), 536870911);
                              D[d] = H(D[d],(R(x(y, 0), 127)));
                              X[d] = H(X[d],(R(x(y, 7), 127)));
                              z[d] = H(z[d],(R(x(y, 14), 127)));
                              u[d] = H(u[d],(R(x(y, 21), 127)));
                              d = d + 1;
                            end;
                            u[N] = 80;
                          end;
                          else
                            if g >= 12 then
                              if g ~= 13 then
                              v[z[N]] = v[X[N]][D[N]];
                              v[z[N + 1]] = v[X[N + 1]][D[N + 1]];
                              v[z[N + 2]] = v[X[N + 2]][D[N + 2]];
                              v[z[N + 3]] = v[X[N + 3]] + v[D[N + 3]];
                              v[X[N + 4]] = v[z[N + 4]] <= D[N + 4];
                              N += 4;
                              else
                              N = if v[X[N]] < v[z[N]] then
                              N
                              else
                              D[N];
                            end;
                            else
                            v[X[N]] = v[D[N]] // z[N];
                          end;
                        end;
                        else
                          if g >= 20 then
                            if g >= 21 then
                              if g ~= 22 then
                              v[z[N]]();
                              else
                              N = if v[z[N]] ~= T[N] then
                              D[N]
                              else
                              N;
                            end;
                            else
                            d = D[N];
                            y, l, h = v[d], v[d + 1], v[d + 2];
                            v[d] = y(l, h);
                          end;
                          else
                            if g < 18 then
                            local a, Y, c = z[N], J[N], T[N];
                            local r, uu = R(Y, 4294967295), R(c, 4294967295);
                            local Y, c, ju, Du = R(r, 65535), x(r, 16), R(uu, 65535), x(uu, 16);
                            r = R(Y * ju + M(R(Y * Du + c * ju, 65535), 16), 4294967295);
                            c = nil;
                              repeat
                              uu = r % 4294967296;
                                if uu ~= uu then
                                c = 0;
                                break;
                              end;
                              c = uu - uu % 1;
                            until true;
                            v[a] = c;
                            else
                              if g == 19 then
                              v[z[N]] = v[D[N]] < v[X[N]];
                              else
                              N = if v[z[N]] ~= X[N] then
                              D[N]
                              else
                              N;
                            end;
                          end;
                        end;
                      end;
                      else
                        if g >= 5 then
                          if g < 8 then
                            if g < 6 then
                            v[X[N]] = v[z[N]] / D[N];
                            elseif g ~= 7 then
                            local a, Y, c = z[N], v[X[N]];
                              repeat
                              local r = Y % 4294967296;
                                if r ~= r then
                                c = 0;
                                break;
                              end;
                              c = r - r % 1;
                            until true;
                            v[a] = c;
                            else
                            v[D[N]] = b(T[N], v[z[N]]);
                          end;
                          elseif g >= 9 then
                            if g == 10 then
                            v[z[N]] = v[X[N]][D[N]];
                            else
                            v[D[N]] = v[z[N]] / v[X[N]];
                          end;
                          else
                          v[z[N]] = v[X[N]][J[N]];
                        end;
                        elseif g < 2 then
                          if g ~= 1 then
                          local a, Y, c = X[N], D[N], v[z[N]];
                          local r, uu = R(Y, 4294967295), R(c, 4294967295);
                          local Y, ju, Du, mu = R(r, 65535), x(r, 16), R(uu, 65535), x(uu, 16);
                          r = R(Y * Du + M(R(Y * mu + ju * Du, 65535), 16), 4294967295);
                          ju = nil;
                            repeat
                            c = r % 4294967296;
                              if c ~= c then
                              ju = 0;
                              break;
                            end;
                            ju = c - c % 1;
                          until true;
                          v[a] = ju;
                          else
                          v[X[N]] = B(v[z[N]](v[D[N]]));
                        end;
                        elseif g < 3 then
                        v[X[N]] = v;
                        elseif g == 4 then
                        local a, Y, c = z[N], X[N], j[6];
                        local r = H(c[a], 233644010);
                        c[a] = r;
                        c, a = j[5], r + 1;
                        r = _(c, a);
                        local uu, ju;
                          if r < 128 then
                          uu, ju = r, a + 1;
                          else
                          local Du = _(c, a + 1);
                            if Du < 128 then
                            uu, ju = r - 128 + Du * 128, a + 2;
                            else
                            local mu = _(c, a + 2);
                              if mu < 128 then
                              uu, ju = r - 128 +(Du - 128) * 128 + mu * 16384, a + 3;
                              else
                              local zu = _(c, a + 3);
                              uu, ju =(r - 128) * 2097152 +(Du - 128) * 16384 +(mu - 128) + zu % 128 * 128 +(zu - zu % 128) * 2097152, a + 4;
                            end;
                          end;
                        end;
                        r, a = Y * 16843009, ju + uu;
                        local Du = a - uu % 4;
                          for uu = ju, Du - 1, 4 do
                          Z(c, uu,(H(P(c, uu), r)));
                        end;
                          for r = Du, a - 1, 1 do
                          F(c, r,(H(_(c, r), Y)));
                        end;
                        z[N] = 43;
                        X[N] = 161;
                        D[N] = 99;
                        u[N] = 80;
                        else
                        v[z[N]] = v[X[N]] >= v[D[N]];
                      end;
                    end;
                    else
                      if g >= 35 then
                        if g >= 41 then
                          if g >= 44 then
                            if g >= 45 then
                              if g == 46 then
                              v[D[N]](v[X[N]], L[N]);
                              v[D[N + 1]] = I[z[N + 1]];
                              v[D[N + 2]](v[X[N + 2]], L[N + 2]);
                              v[D[N + 3]] = I[z[N + 3]];
                              N = N + 3;
                              else
                              d = z[N];
                              v[d], v[d + 1] = X[N], J[N];
                            end;
                            else
                            v[z[N]] = v[X[N]] .. J[N];
                          end;
                          else
                            if g < 42 then
                            d = z[N];
                            v[d], v[d + 1] = v[D[N]], v[X[N]];
                            else
                              if g == 43 then
                              Lu = v[z[N]];
                              else
                              v[z[N]] = b(X[N], v[D[N]]);
                            end;
                          end;
                        end;
                        else
                          if g < 38 then
                            if g < 36 then
                            v[D[N]] = v[z[N]] * v[X[N]];
                            elseif g ~= 37 then
                            v[z[N]] = O[J[N]];
                            else
                            I[X[N]] = v[z[N]];
                          end;
                          elseif g >= 39 then
                            if g ~= 40 then
                              if p then
                              local a = z[N];
                              local Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                            end;
                            else
                            v[X[N]] = v[D[N]](v[z[N]]);
                          end;
                          else
                          v[z[N]] = x(v[D[N]], X[N]);
                        end;
                      end;
                      else
                        if g < 29 then
                          if g < 26 then
                            if g < 24 then
                            v[z[N]] = H(J[N], T[N]);
                            else
                              if g == 25 then
                              local a, Y, c = D[N], T[N], v[z[N]];
                              local r, uu = R(Y, 4294967295), R(c, 4294967295);
                              local Y, c, ju, Du = R(r, 65535), x(r, 16), R(uu, 65535), x(uu, 16);
                              r = R(Y * ju + M(R(Y * Du + c * ju, 65535), 16), 4294967295);
                              c = nil;
                                repeat
                                Y = r % 4294967296;
                                  if Y ~= Y then
                                  c = 0;
                                  break;
                                end;
                                c = Y - Y % 1;
                              until true;
                              v[a] = c;
                              else
                              d = z[N];
                              v[d], v[d + 1] = D[N], v[X[N]];
                            end;
                          end;
                          else
                            if g >= 27 then
                              if g ~= 28 then
                              d, y, l, h = D[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), z[N], X[N];
                              V = h < 16384 and 7 or(h < 2097152 and 14 or 21);
                              k, G = x(h, V), R(h, M(1, V) - 1);
                              D[N] = H(d, 99,(R(y, 127)));
                              X[N] = H(G, 6,(R(x(y, 7), 127)));
                              z[N] = H(l, 24,(R(x(y, 14), 127)));
                              u[N] = H(k, 105,(R(x(y, 21), 127)));
                              N = N - 1;
                              else
                              d = n[X[N]];
                              d[4][d[6]][J[N]] = v[z[N]];
                            end;
                            else
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r = s(c);
                                    U(v, a, a + c - 1, 1, r);
                                    Y[4] = r;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return L[N];
                          end;
                        end;
                        else
                          if g >= 32 then
                            if g >= 33 then
                              if g ~= 34 then
                              v[X[N]] = v[D[N]] * z[N];
                              else
                              y, d = D[N], z[N] + 1;
                                for a = 1, X[N], 1 do
                                y = R(H(y,(M(y, 13))), 536870911);
                                y = H(y,(x(y, 13)));
                                y = R(H(y,(M(y, 14))), 536870911);
                                D[d] = H(D[d],(R(x(y, 0), 127)));
                                X[d] = H(X[d],(R(x(y, 7), 127)));
                                z[d] = H(z[d],(R(x(y, 14), 127)));
                                u[d] = H(u[d],(R(x(y, 21), 127)));
                                d = d + 1;
                              end;
                              u[N] = 80;
                            end;
                            else
                            v[z[N]] = v[D[N]] > v[X[N]];
                          end;
                          else
                            if g < 30 then
                            v[D[N]] = - v[z[N]];
                            else
                              if g == 31 then
                              d = n[X[N]];
                              v[z[N]] = d[4][d[6]];
                              v[z[N + 1]](T[N + 1], J[N + 1]);
                              d = n[z[N + 2]];
                              d[4][d[6]] = J[N + 2];
                              d = n[X[N + 3]];
                              v[z[N + 3]] = d[4][d[6]];
                              v[z[N + 4]]();
                              N = N + 4;
                              else
                              v[D[N]] = not v[X[N]];
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if g < 70 then
                      if g < 58 then
                        if g < 52 then
                          if g < 49 then
                            if g ~= 48 then
                            v[X[N]] = v[z[N]] + D[N];
                            else
                            d, y, l = X[N], z[N], D[N];
                            h, V, k = d + l - 1, d + y, B(v[d](A(v, d + 1, d + y)));
                            U(k, 1, l, d, v);
                          end;
                          else
                            if g >= 50 then
                              if g == 51 then
                              v[D[N]] = v[z[N]] ~= X[N];
                              else
                              v[D[N]](v[X[N]]);
                            end;
                            else
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r, uu = a + c - 1, s(c);
                                    U(v, a, r, 1, uu);
                                    Y[4] = uu;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return;
                          end;
                        end;
                        else
                          if g >= 55 then
                            if g >= 56 then
                              if g == 57 then
                              v[z[N]] = v[D[N]] == v[X[N]];
                              else
                                if p then
                                  for a in Q, p, nil do
                                  local Y = p[a];
                                    if Y then
                                    Y[4] = Y;
                                    Y[5] = v[a];
                                    Y[6] = 5;
                                    p[a] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for a, Y in Q, e, nil do
                                  local c = Y[5];
                                    if e then
                                    Y = e[a];
                                      if Y then
                                      local r, uu = a + c - 1, s(c);
                                      U(v, a, r, 1, uu);
                                      Y[4] = uu;
                                      Y[6] = 1;
                                      e[a] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return v[z[N]](v[X[N]], v[D[N]]);
                            end;
                            else
                            v[X[N]] = I[L[N]];
                          end;
                          else
                            if g >= 53 then
                              if g ~= 54 then
                              t = D[N];
                              N = X[N] + 1;
                              break;
                              else
                              C += W;
                              d = if W <= 0 then
                              C >= w
                              else
                              C <= w;
                                if d then
                                v[D[N]] = C;
                                N = X[N];
                                else
                                N = z[N];
                              end;
                            end;
                            else
                            v[z[N]](T[N], J[N]);
                            v[D[N + 1]] = X[N + 1];
                            v[z[N + 2]]();
                            v[D[N + 3]] = X[N + 3];
                            N = N + 3;
                          end;
                        end;
                      end;
                      else
                        if g < 64 then
                          if g < 61 then
                            if g < 59 then
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r = s(c);
                                    U(v, a, a + c - 1, 1, r);
                                    Y[4] = r;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[D[N]], v[X[N]];
                            elseif g ~= 60 then
                            N = if v[D[N]] < X[N] then
                            N
                            else
                            z[N];
                            else
                            d = n[z[N]];
                            d[4][d[6]] = v[D[N]];
                          end;
                          else
                            if g >= 62 then
                              if g == 63 then
                              C, w, W, m = i[8], i[5], i[7], i[6];
                              i = i[9];
                              else
                              n[X[N]][L[N]] = J[N];
                            end;
                            else
                            N = if v[z[N]] then
                            D[N]
                            else
                            X[N];
                          end;
                        end;
                        else
                          if g >= 67 then
                            if g >= 68 then
                              if g == 69 then
                              v[z[N]] = v[X[N]] - J[N];
                              else
                              I[T[N]] = J[N];
                            end;
                            else
                            v[X[N]] = v[D[N]] % L[N];
                          end;
                          else
                            if g < 65 then
                            v[D[N]] = Iu(v[X[N]]);
                            else
                              if g == 66 then
                              d = n[D[N]];
                              v[X[N]] = d[4][d[6]][v[z[N]]];
                              else
                              d = n[z[N]];
                              d[4][d[6]] = J[N];
                            end;
                          end;
                        end;
                      end;
                    end;
                    else
                      if g >= 82 then
                        if g >= 88 then
                          if g >= 91 then
                            if g < 92 then
                            v[X[N]] = v[D[N]][v[z[N]]];
                            else
                              if g ~= 93 then
                              d = D[N];
                              local a, Y = C();
                                if a then
                                v[d] = Y;
                                N = X[N];
                                else
                                N = z[N];
                              end;
                              y, l = a, Y;
                              else
                              v[D[N]] = v[z[N]] - X[N];
                            end;
                          end;
                          else
                            if g < 89 then
                            v[D[N]] = v[X[N]] == z[N];
                            else
                              if g == 90 then
                                if p then
                                local a = D[N];
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                                a = X[N];
                                Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                                Y = z[N];
                                a = p[Y];
                                  if a then
                                  a[4] = a;
                                  a[5] = v[Y];
                                  a[6] = 5;
                                  p[Y] = nil;
                                end;
                              end;
                              else
                              d = n[z[N]];
                              d[4][d[6]][v[D[N]]] = v[X[N]];
                            end;
                          end;
                        end;
                        else
                          if g >= 85 then
                            if g >= 86 then
                              if g == 87 then
                              d, y, l, h = D[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), X[N], z[N];
                              V = l < 2097152 and 7 or 14;
                              k, G = R(l, M(1, V) - 1), x(l, V);
                              X[N] = H(k, 20,(R(x(y, 7), 127)));
                              D[N] = H(d, 19,(R(y, 127)));
                              z[N] = H(h, 62,(R(x(y, 14), 127)));
                              u[N] = H(G, 32,(R(x(y, 21), 127)));
                              N = N - 1;
                              else
                              v[z[N]] = v[D[N]] * T[N];
                            end;
                            else
                            d = X[N];
                            v[d], v[d + 1] = z[N], D[N];
                          end;
                          else
                            if g < 83 then
                            N = v[z[N]];
                            else
                              if g ~= 84 then
                              v[D[N]] = X[N] * v[z[N]];
                              else
                              d = n[D[N]];
                              d[4][d[6]][v[z[N]]] = X[N];
                            end;
                          end;
                        end;
                      end;
                      else
                        if g >= 76 then
                          if g >= 79 then
                            if g < 80 then
                            d = n[X[N]];
                            v[z[N]] = d[4][d[6]];
                            else
                              if g == 81 then
                              local a, Y, c = X[N], v[z[N]], J[N];
                              local r, Iu = R(Y, 4294967295), R(c, 4294967295);
                              local Y, uu, ju, Du = R(r, 65535), x(r, 16), R(Iu, 65535), x(Iu, 16);
                              c = R(Y * ju + M(R(Y * Du + uu * ju, 65535), 16), 4294967295);
                              Iu = nil;
                                repeat
                                Y = c % 4294967296;
                                  if Y ~= Y then
                                  Iu = 0;
                                  break;
                                end;
                                Iu = Y - Y % 1;
                              until true;
                              v[a] = Iu;
                            end;
                          end;
                          else
                            if g >= 77 then
                              if g == 78 then
                              v[z[N]] = b(v[X[N]], J[N]);
                              else
                              v[z[N]] = H(v[X[N]], v[D[N]]);
                            end;
                            else
                            d = z[N];
                            v[d], v[d + 1] = J[N], T[N];
                          end;
                        end;
                        else
                          if g >= 73 then
                            if g < 74 then
                            d, y, l = z[N], D[N], X[N];
                            h = v[d];
                            U(v, d + 1, d + y, l + 1, h);
                            else
                              if g ~= 75 then
                              y, d =(H(X[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911)))), D[N] + 1;
                                for a = 1, z[N], 1 do
                                y = R(H(y,(M(y, 13))), 536870911);
                                y = H(y,(x(y, 13)));
                                y = R(H(y,(M(y, 14))), 536870911);
                                D[d] = H(D[d],(R(x(y, 0), 127)));
                                X[d] = H(X[d],(R(x(y, 7), 127)));
                                z[d] = H(z[d],(R(x(y, 14), 127)));
                                u[d] = H(u[d],(R(x(y, 21), 127)));
                                d = d + 1;
                              end;
                              u[N] = 80;
                              else
                              v[X[N]] = v[z[N]] + J[N];
                            end;
                          end;
                          else
                            if g >= 71 then
                              if g ~= 72 then
                              local a, Y, c = z[N], v[D[N]], X[N];
                              local r, Iu = R(Y, 4294967295), R(c, 4294967295);
                              local c, uu, ju, Du = R(r, 65535), x(r, 16), R(Iu, 65535), x(Iu, 16);
                              Iu = R(c * ju + M(R(c * Du + uu * ju, 65535), 16), 4294967295);
                              r = nil;
                                repeat
                                Y = Iu % 4294967296;
                                  if Y ~= Y then
                                  r = 0;
                                  break;
                                end;
                                r = Y - Y % 1;
                              until true;
                              v[a] = r;
                              else
                              v[X[N]] = v[D[N]];
                              d = D[N + 1];
                              y, l, h = v[d], v[d + 1], v[d + 2];
                              v[d] = y(l, h);
                              N = N + 1;
                            end;
                            else
                            v[z[N]] = b(v[X[N]], v[D[N]]);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
                else
                  if g >= 141 then
                  local a;
                    if g >= 164 then
                      if g < 176 then
                        if g < 170 then
                          if g >= 167 then
                            if g >= 168 then
                              if g ~= 169 then
                              v[D[N]] = #v[z[N]];
                              else
                              v[z[N]] = v[X[N]] - v[D[N]];
                            end;
                            else
                            v[z[N]] = v[D[N]] > T[N];
                          end;
                          else
                            if g < 165 then
                            N = if D[N] < v[X[N]] then
                            N
                            else
                            z[N];
                            else
                              if g == 166 then
                              v[X[N]] = H(v[D[N]], L[N]);
                              else
                              v[D[N]](v[X[N]], v[z[N]]);
                            end;
                          end;
                        end;
                        else
                          if g >= 173 then
                            if g >= 174 then
                              if g ~= 175 then
                              N = if L[N] < v[X[N]] then
                              N
                              else
                              D[N];
                              else
                              v[X[N]][v[z[N]]] = v[D[N]];
                            end;
                            else
                            v[X[N]](A(v[D[N]], 1, v[D[N]].n));
                          end;
                          else
                            if g >= 171 then
                              if g ~= 172 then
                              d = n[X[N]];
                              v[z[N]] = d[4][d[6]][J[N]];
                              else
                              v[D[N]] = T[N] % v[z[N]];
                            end;
                            else
                            d, y, l = D[N], z[N], X[N];
                            h = d + y;
                            v[d] = B(v[d](A(v, d + 1, h)));
                          end;
                        end;
                      end;
                      else
                        if g >= 182 then
                          if g < 185 then
                            if g >= 183 then
                              if g == 184 then
                                if p then
                                  for Y in Q, p, nil do
                                  local c = p[Y];
                                    if c then
                                    c[4] = c;
                                    c[5] = v[Y];
                                    c[6] = 5;
                                    p[Y] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for Y, c in Q, e, nil do
                                  local r = c[5];
                                    if e then
                                    c = e[Y];
                                      if c then
                                      local Iu, uu = Y + r - 1, s(r);
                                      U(v, Y, Iu, 1, uu);
                                      c[4] = uu;
                                      c[6] = 1;
                                      e[Y] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return L[N], T[N];
                              else
                              v[D[N]](v[z[N]], A(v[X[N]], 1, v[X[N]].n));
                            end;
                            else
                            v[X[N]] = q;
                          end;
                          else
                            if g < 186 then
                            v[D[N]] = L[N] + v[X[N]];
                            else
                              if g ~= 187 then
                              d, y, l = z[N], D[N], X[N];
                              h, V = v[d], d + y;
                              k = v[V];
                              U(v, d + 1, V - 1, l + 1, h);
                              U(k, 1, k.n, l + y, h);
                              else
                              v[D[N]] = n[z[N]][T[N]];
                            end;
                          end;
                        end;
                        else
                          if g >= 179 then
                            if g < 180 then
                            N = z[N];
                            else
                              if g == 181 then
                              v[X[N]] = v[z[N]] > D[N];
                              else
                              a = i;
                              i, d = {[9] = a,[7] = W,[6] = m,[8] = C,[5] = w }, z[N];
                              W, w = v[d + 2] + 0, v[d + 1] + 0;
                              C = v[d] - W;
                              N = D[N];
                            end;
                          end;
                          else
                            if g < 177 then
                            v[D[N]] = v[z[N]] // v[X[N]];
                            else
                              if g == 178 then
                              N = if v[D[N]] <= v[z[N]] then
                              N
                              else
                              X[N];
                              else
                              v[z[N]] = v[X[N]] == J[N];
                            end;
                          end;
                        end;
                      end;
                    end;
                    else
                      if g >= 152 then
                        if g < 158 then
                          if g < 155 then
                            if g >= 153 then
                              if g == 154 then
                              v[X[N]] = I;
                              else
                              v[z[N]](T[N], J[N]);
                            end;
                            else
                            local Y, c, r = D[N], H(X[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911))), j[6];
                            local Iu = H(r[Y], 233644010);
                            r[Y] = Iu;
                            r, Y = j[5], Iu + 1;
                            Iu = _(r, Y);
                            local uu, ju;
                              if Iu < 128 then
                              uu, ju = Iu, Y + 1;
                              else
                              local Du = _(r, Y + 1);
                                if Du < 128 then
                                uu, ju = Iu - 128 + Du * 128, Y + 2;
                                else
                                local mu = _(r, Y + 2);
                                  if mu < 128 then
                                  uu, ju = Iu - 128 +(Du - 128) * 128 + mu * 16384, Y + 3;
                                  else
                                  local zu = _(r, Y + 3);
                                  uu, ju =(Iu - 128) * 2097152 +(Du - 128) * 16384 +(mu - 128) + zu % 128 * 128 +(zu - zu % 128) * 2097152, Y + 4;
                                end;
                              end;
                            end;
                            Y, Iu = c * 16843009, ju + uu;
                            local Du = Iu - uu % 4;
                              for uu = ju, Du - 1, 4 do
                              Z(r, uu,(H(P(r, uu), Y)));
                            end;
                              for Y = Du, Iu - 1, 1 do
                              F(r, Y,(H(_(r, Y), c)));
                            end;
                            D[N] = 203;
                            X[N] = 194;
                            z[N] = 244;
                            u[N] = 80;
                          end;
                          elseif g < 156 then
                          v[X[N]] = z[N] - v[D[N]];
                          elseif g == 157 then
                          v[D[N]] = v[X[N]](L[N]);
                          else
                          v[z[N]] = v[D[N]] <= v[X[N]];
                        end;
                        else
                          if g >= 161 then
                            if g >= 162 then
                              if g == 163 then
                              v[z[N]][D[N]] = T[N];
                              else
                              v[X[N]] = O[J[N]][L[N]];
                            end;
                            else
                            v[z[N]][J[N]] = X[N];
                          end;
                          else
                            if g < 159 then
                            v[X[N]] = L[N];
                            else
                              if g ~= 160 then
                              a = i;
                              i, d, y = {[9] = a,[7] = W,[6] = m,[8] = C,[5] = w }, X[N], E(o);
                              y(I, v[d], v[d + 1], v[d + 2]);
                              m = D[N];
                              N, C = z[N], y;
                              else
                              q = v[X[N]];
                            end;
                          end;
                        end;
                      end;
                      else
                        if g < 146 then
                          if g >= 143 then
                            if g >= 144 then
                              if g ~= 145 then
                              v[z[N]](T[N]);
                              else
                              v[X[N]] = v[z[N]] % v[D[N]];
                            end;
                            else
                            v[D[N]] = B(v[z[N]]());
                          end;
                          else
                            if g ~= 142 then
                            v[X[N]] = z[N] + v[D[N]];
                            else
                            d = D[N];
                            v[d], v[d + 1] = v[X[N]], z[N];
                          end;
                        end;
                        else
                          if g >= 149 then
                            if g >= 150 then
                              if g ~= 151 then
                              local a, Y, c = z[N], v[D[N]], v[X[N]];
                              local r, Iu = R(Y, 4294967295), R(c, 4294967295);
                              local Y, uu, ju, Du = R(r, 65535), x(r, 16), R(Iu, 65535), x(Iu, 16);
                              r = R(Y * ju + M(R(Y * Du + uu * ju, 65535), 16), 4294967295);
                              Iu = nil;
                                repeat
                                c = r % 4294967296;
                                  if c ~= c then
                                  Iu = 0;
                                  break;
                                end;
                                Iu = c - c % 1;
                              until true;
                              v[a] = Iu;
                              else
                              v[z[N]] = v[X[N]] ~= v[D[N]];
                            end;
                            else
                            N = if v[D[N]] <= z[N] then
                            N
                            else
                            X[N];
                          end;
                          else
                            if g < 147 then
                              if p then
                                for a in Q, p, nil do
                                local Y = p[a];
                                  if Y then
                                  Y[4] = Y;
                                  Y[5] = v[a];
                                  Y[6] = 5;
                                  p[a] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for a, Y in Q, e, nil do
                                local c = Y[5];
                                  if e then
                                  Y = e[a];
                                    if Y then
                                    local r = s(c);
                                    U(v, a, a + c - 1, 1, r);
                                    Y[4] = r;
                                    Y[6] = 1;
                                    e[a] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return T[N], v[z[N]];
                            elseif g ~= 148 then
                            v[z[N]] = v[X[N]] + v[D[N]];
                            else
                            v[z[N]] = T[N] .. v[D[N]];
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if g >= 117 then
                      if g >= 129 then
                        if g < 135 then
                          if g < 132 then
                            if g < 130 then
                              for a = z[N], X[N], 1 do
                              v[a] = nil;
                            end;
                            else
                              if g == 131 then
                                if p then
                                  for a in Q, p, nil do
                                  local Y = p[a];
                                    if Y then
                                    Y[4] = Y;
                                    Y[5] = v[a];
                                    Y[6] = 5;
                                    p[a] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for a, Y in Q, e, nil do
                                  local c = Y[5];
                                    if e then
                                    Y = e[a];
                                      if Y then
                                      local r = s(c);
                                      U(v, a, a + c - 1, 1, r);
                                      Y[4] = r;
                                      Y[6] = 1;
                                      e[a] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return v[X[N]];
                              else
                              N = if v[X[N]] ~= v[D[N]] then
                              z[N]
                              else
                              N;
                            end;
                          end;
                          else
                            if g < 133 then
                            v[X[N]] = v[z[N]](A(v[D[N]], 1, v[D[N]].n));
                            else
                              if g ~= 134 then
                              d = z[N];
                              v[d], v[d + 1] = T[N], D[N];
                              else
                              v[X[N]] = L[N];
                              v[X[N + 1]] = v[D[N + 1]];
                              N = N + 1;
                            end;
                          end;
                        end;
                        else
                          if g >= 138 then
                            if g < 139 then
                            v[X[N]] = M(v[z[N]], D[N]);
                            else
                              if g == 140 then
                              v[X[N]] = s(D[N]);
                              else
                              N = if X[N] <= v[z[N]] then
                              N
                              else
                              D[N];
                            end;
                          end;
                          else
                            if g >= 136 then
                              if g ~= 137 then
                              v[X[N]] = v[D[N]]();
                              else
                              N = if v[X[N]] then
                              D[N]
                              else
                              z[N];
                            end;
                            else
                            v[D[N]] = v[z[N]] ~= T[N];
                          end;
                        end;
                      end;
                      else
                        if g < 123 then
                          if g >= 120 then
                            if g >= 121 then
                              if g ~= 122 then
                              local a;
                              local Y, c, r = X[N], L[N], J[N];
                              local Iu = r[- 2];
                                if Iu then
                                local uu = #Iu / 3;
                                  if uu > 0 then
                                  a = { };
                                  local ju, Du = p, e;
                                    for mu = 1, uu, 1 do
                                    local uu =(mu - 1) * 3;
                                    local zu, gu = Iu[uu + 3], Iu[uu + 2];
                                      if zu == 0 then
                                      ju = ju or { };
                                      local Xu = ju[gu];
                                        if Xu then
                                        else
                                        Xu = {[6] = gu,[4] = v };
                                        ju[gu] = Xu;
                                      end;
                                      a[mu] = Xu;
                                      else
                                        if zu == 3 then
                                        a[mu] = v[gu];
                                        else
                                          if zu == 2 then
                                          a[mu] = n[gu];
                                          else
                                            if zu == 1 then
                                            Du = Du or { };
                                            local zu = Du[gu];
                                              if zu then
                                              else
                                              zu = {[4] = v,[5] = Iu[uu + 1],[6] = gu };
                                              Du[gu] = zu;
                                            end;
                                            a[mu] = zu;
                                            else
                                          end;
                                        end;
                                      end;
                                    end;
                                  end;
                                  p, e = ju, Du;
                                  else
                                end;
                                else
                              end;
                              Iu = r[- 1];
                              r[Iu] = a;
                              local a = c(A(r, 1, r[0]));
                              r[Iu] = nil;
                              v[Y] = a;
                              else
                              v[X[N]][v[z[N]]] = J[N];
                            end;
                            else
                            v[X[N]] = v[z[N]] <= D[N];
                          end;
                          else
                            if g < 118 then
                            d, y, l = z[N], D[N], X[N];
                            h, V = d + l - 1, d + y;
                            k = v[V];
                            G = k.n;
                            f = y + G - 1;
                            k.n = f;
                            U(k, 1, G, y, k);
                            U(v, d + 1, V - 1, 1, k);
                            K = B(v[d](A(k, 1, k.n)));
                            U(K, 1, l, d, v);
                            else
                              if g == 119 then
                              v[X[N]] = v[D[N]];
                              else
                              v[D[N]][X[N]] = z[N];
                            end;
                          end;
                        end;
                        else
                          if g >= 126 then
                            if g >= 127 then
                              if g == 128 then
                              v[D[N]] = X[N];
                              v[X[N + 1]] = v[D[N + 1]];
                              N += 1;
                              else
                              v[D[N]] = T[N] + L[N];
                            end;
                            else
                            v[D[N]] = X[N];
                          end;
                          else
                            if g < 124 then
                            v[z[N]] = n[X[N]];
                            else
                              if g == 125 then
                              d = z[N];
                              local a, Y, c = C();
                                if a then
                                v[d] = Y;
                                v[d + 1] = c;
                                N = D[N];
                                else
                                N = X[N];
                              end;
                              y, l, h = a, Y, c;
                              else
                              d, y, l = z[N], D[N], X[N];
                              h = d + y;
                              V = v[h];
                              k = V.n;
                              G = y + k - 1;
                              V.n = G;
                              U(V, 1, k, y, V);
                              U(v, d + 1, h - 1, 1, V);
                              v[d] = B(v[d](A(V, 1, V.n)));
                            end;
                          end;
                        end;
                      end;
                    end;
                    else
                      if g < 105 then
                        if g >= 99 then
                          if g < 102 then
                            if g < 100 then
                              if p then
                              local a = z[N];
                              local Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                              a = X[N];
                              Y = p[a];
                                if Y then
                                Y[4] = Y;
                                Y[5] = v[a];
                                Y[6] = 5;
                                p[a] = nil;
                              end;
                            end;
                            elseif g == 101 then
                            v[X[N]][v[z[N]]] = D[N];
                            else
                            v[X[N]] = D[N] ^ v[z[N]];
                          end;
                          else
                            if g >= 103 then
                              if g ~= 104 then
                              d, y = z[N], v[D[N]];
                              v[d + 1] = y;
                              v[d] = y[T[N]];
                              else
                              v[D[N]] = v[X[N]] .. v[z[N]];
                            end;
                            else
                            N = v[z[N]];
                          end;
                        end;
                        else
                          if g >= 96 then
                            if g < 97 then
                            v[z[N]] = { };
                            elseif g ~= 98 then
                            v[D[N]] = v[z[N]] % X[N];
                            else
                            v[X[N]](L[N], v[D[N]]);
                          end;
                          elseif g == 95 then
                          v[D[N]] = R(T[N], v[z[N]]);
                          else
                          v[D[N]][L[N]] = T[N];
                        end;
                      end;
                      else
                        if g < 111 then
                          if g < 108 then
                            if g >= 106 then
                              if g ~= 107 then
                              local a, Y, c = D[N], H(X[N],(R(H(q,(R(x(q, 29), 7))), 536870911))), j[6];
                              local r = H(c[a], 233644010);
                              c[a] = r;
                              c, a = j[5], r + 1;
                              r = _(c, a);
                              local Iu, uu;
                                if r < 128 then
                                Iu, uu = r, a + 1;
                                else
                                local ju = _(c, a + 1);
                                  if ju < 128 then
                                  Iu, uu = r - 128 + ju * 128, a + 2;
                                  else
                                  local Du = _(c, a + 2);
                                    if Du < 128 then
                                    Iu, uu = r - 128 +(ju - 128) * 128 + Du * 16384, a + 3;
                                    else
                                    local mu = _(c, a + 3);
                                    Iu, uu =(r - 128) * 2097152 +(ju - 128) * 16384 +(Du - 128) + mu % 128 * 128 +(mu - mu % 128) * 2097152, a + 4;
                                  end;
                                end;
                              end;
                              a, r = Y * 16843009, uu + Iu;
                              local ju = r - Iu % 4;
                                for Iu = uu, ju - 1, 4 do
                                Z(c, Iu,(H(P(c, Iu), a)));
                              end;
                                for a = ju, r - 1, 1 do
                                F(c, a,(H(_(c, a), Y)));
                              end;
                              D[N] = 175;
                              X[N] = 8;
                              z[N] = 159;
                              u[N] = 80;
                              else
                              v[z[N]][X[N]] = v[D[N]];
                            end;
                            else
                            v[D[N]] = I[z[N]];
                          end;
                          else
                            if g < 109 then
                            v[D[N]] = R(v[X[N]], v[z[N]]);
                            else
                              if g == 110 then
                              v[D[N]] = I[z[N]];
                              v[D[N + 1]](v[X[N + 1]], L[N + 1]);
                              v[D[N + 2]] = I[z[N + 2]];
                              N += 2;
                              else
                              N = if v[z[N]] < J[N] then
                              N
                              else
                              X[N];
                            end;
                          end;
                        end;
                        else
                          if g >= 114 then
                            if g < 115 then
                            v[X[N]] = R(v[z[N]], J[N]);
                            elseif g == 116 then
                            v[X[N]] = H(v[z[N]], D[N]);
                            else
                            v[z[N]] = Lu;
                          end;
                          elseif g >= 112 then
                            if g == 113 then
                            v[X[N]][L[N]] = v[D[N]];
                            else
                            v[z[N]] = v[X[N]] < D[N];
                          end;
                          else
                          v[D[N]](v[X[N]], L[N]);
                        end;
                      end;
                    end;
                  end;
                end;
              end;
              N = N + 1;
            end;
            else
          end;
            if t == 59 then
              while true do
              local L, g, a, t = z[N];
                if L < 71 then
                  if L < 35 then
                  local Y;
                    if L >= 17 then
                      if L >= 26 then
                        if L >= 30 then
                          if L < 32 then
                          g, a, t = d, y, l;
                            if L == 31 then
                            d = u[N];
                            l = d + X[N];
                              if p then
                                for c in Q, p, nil do
                                local r = p[c];
                                  if r then
                                  r[4] = r;
                                  r[5] = v[c];
                                  r[6] = 5;
                                  p[c] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for c, r in Q, e, nil do
                                local Iu = r[5];
                                  if e then
                                  r = e[c];
                                    if r then
                                    local uu, ju = c + Iu, s(Iu);
                                    U(v, c, uu - 1, 1, ju);
                                    r[4] = ju;
                                    r[6] = 1;
                                    e[c] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[d](A(v, d + 1, l));
                            else
                            v[D[N]][X[N]] = v[u[N]];
                          end;
                          d, y, l = g, a, t;
                          else
                            if L < 33 then
                            y, d = u[N], D[N] + 1;
                              for c = 1, X[N], 1 do
                              y = R(H(y,(M(y, 13))), 536870911);
                              y = H(y,(x(y, 13)));
                              y = R(H(y,(M(y, 14))), 536870911);
                              u[d] = H(u[d],(R(x(y, 0), 127)));
                              D[d] = H(D[d],(R(x(y, 7), 127)));
                              X[d] = H(X[d],(R(x(y, 14), 127)));
                              z[d] = H(z[d],(R(x(y, 21), 127)));
                              d = d + 1;
                            end;
                            z[N] = 12;
                            else
                              if L == 34 then
                              v[X[N]][J[N]] = S[N];
                              else
                              d = X[N];
                              y, l, h = v[d], v[d + 1], v[d + 2];
                              v[d] = y(l, h);
                            end;
                          end;
                        end;
                        else
                          if L < 28 then
                            if L == 27 then
                            v[D[N]] = v[u[N]] - T[N];
                            else
                            Y = i;
                            i, d = {[9] = Y,[7] = W,[6] = m,[8] = C,[5] = w }, X[N];
                            W, w = v[d + 2] + 0, v[d + 1] + 0;
                            C = v[d] - W;
                            N = D[N];
                          end;
                          else
                            if L ~= 29 then
                            v[u[N]] = v[D[N]](A(v[X[N]], 1, v[X[N]].n));
                            else
                            I[T[N]] = v[D[N]];
                          end;
                        end;
                      end;
                      else
                        if L < 21 then
                          if L < 19 then
                            if L ~= 18 then
                            d = D[N];
                            local c, r, Iu = C();
                              if c then
                              v[d] = r;
                              v[d + 1] = Iu;
                              N = X[N];
                              else
                              N = u[N];
                            end;
                            y, l, h = c, r, Iu;
                            else
                            v[X[N]] = v[D[N]] * v[u[N]];
                          end;
                          else
                            if L ~= 20 then
                            d = u[N];
                            v[d], v[d + 1] = D[N], T[N];
                            else
                            v[X[N]] = v[D[N]] < u[N];
                          end;
                        end;
                        else
                          if L < 23 then
                            if L == 22 then
                            C, w, W, m, i = i[8], i[5], i[7], i[6], i[9];
                            else
                              if p then
                                for c in Q, p, nil do
                                local r = p[c];
                                  if r then
                                  r[4] = r;
                                  r[5] = v[c];
                                  r[6] = 5;
                                  p[c] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for c, r in Q, e, nil do
                                local Iu = r[5];
                                  if e then
                                  r = e[c];
                                    if r then
                                    local uu = s(Iu);
                                    U(v, c, c + Iu - 1, 1, uu);
                                    r[4] = uu;
                                    r[6] = 1;
                                    e[c] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return T[N];
                          end;
                          else
                            if L >= 24 then
                              if L == 25 then
                              N = if v[D[N]] < X[N] then
                              N
                              else
                              u[N];
                              else
                              v[u[N]] = n[D[N]];
                            end;
                            else
                            d = X[N];
                            v[d], v[d + 1] = J[N], u[N];
                          end;
                        end;
                      end;
                    end;
                    else
                      if L < 8 then
                        if L >= 4 then
                          if L >= 6 then
                            if L == 7 then
                            d = u[N];
                            local c, r = C();
                              if c then
                              v[d] = r;
                              N = X[N];
                              else
                              N = D[N];
                            end;
                            y, l = c, r;
                            else
                            v[u[N]] = M(v[X[N]], D[N]);
                          end;
                          else
                            if L == 5 then
                            d = D[N];
                            v[d], v[d + 1] = v[u[N]], v[X[N]];
                            else
                            v[X[N]] = v[u[N]][v[D[N]]];
                          end;
                        end;
                        else
                          if L < 2 then
                            if L == 1 then
                            n[u[N]][T[N]] = D[N];
                            else
                            d = n[D[N]];
                            d[4][d[6]] = S[N];
                          end;
                          else
                            if L ~= 3 then
                            v[u[N]][J[N]] = v[X[N]];
                            else
                            Y = i;
                            i, d, y = {[9] = Y,[7] = W,[6] = m,[8] = C,[5] = w }, D[N], E(o);
                            y(I, v[d], v[d + 1], v[d + 2]);
                            m = X[N];
                            N, C = u[N], y;
                          end;
                        end;
                      end;
                      else
                        if L >= 12 then
                          if L < 14 then
                            if L == 13 then
                            d, y = u[N], v[X[N]];
                            v[d + 1] = y;
                            v[d] = y[J[N]];
                            else
                          end;
                          else
                            if L >= 15 then
                              if L == 16 then
                              v[X[N]] = u[N];
                              else
                              v[D[N]] = I;
                            end;
                            else
                            v[X[N]](S[N], v[D[N]]);
                          end;
                        end;
                        else
                          if L >= 10 then
                            if L ~= 11 then
                            d, y, l = D[N], u[N], X[N];
                            h, V = v[d], d + y;
                            k = v[V];
                            U(v, d + 1, V - 1, l + 1, h);
                            U(k, 1, k.n, l + y, h);
                            else
                            v[D[N]] = I[T[N]];
                          end;
                          else
                            if L == 9 then
                            v[X[N]] = v[D[N]] / u[N];
                            else
                            local m, i, Y = u[N], v[X[N]];
                              repeat
                              local c = i % 4294967296;
                                if c ~= c then
                                Y = 0;
                                break;
                              end;
                              Y = c - c % 1;
                            until true;
                            v[m] = Y;
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if L < 53 then
                      if L >= 44 then
                        if L >= 48 then
                          if L < 50 then
                            if L ~= 49 then
                            v[u[N]] = not v[X[N]];
                            else
                            v[X[N]] = v[u[N]]();
                          end;
                          else
                            if L < 51 then
                            v[X[N]](v[D[N]], v[u[N]]);
                            else
                              if L ~= 52 then
                                if p then
                                  for m in Q, p, nil do
                                  local i = p[m];
                                    if i then
                                    i[4] = i;
                                    i[5] = v[m];
                                    i[6] = 5;
                                    p[m] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for m, i in Q, e, nil do
                                  local Y = i[5];
                                    if e then
                                    i = e[m];
                                      if i then
                                      local c, E = m + Y - 1, s(Y);
                                      U(v, m, c, 1, E);
                                      i[4] = E;
                                      i[6] = 1;
                                      e[m] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return v[X[N]];
                              else
                              N = u[N];
                            end;
                          end;
                        end;
                        else
                          if L >= 46 then
                            if L == 47 then
                            local m, i, Y = X[N], v[D[N]], v[u[N]];
                            local c, E = R(i, 4294967295), R(Y, 4294967295);
                            local i, Y, o, r = R(c, 65535), x(c, 16), R(E, 65535), x(E, 16);
                            E = R(i * o + M(R(i * r + Y * o, 65535), 16), 4294967295);
                            r = nil;
                              repeat
                              Y = E % 4294967296;
                                if Y ~= Y then
                                r = 0;
                                break;
                              end;
                              r = Y - Y % 1;
                            until true;
                            v[m] = r;
                            else
                            local m, i, Y = D[N], u[N], j[6];
                            local c = H(Y[m], 233644010);
                            Y[m] = c;
                            Y, m = j[5], c + 1;
                            c = _(Y, m);
                            local E, o;
                              if c < 128 then
                              E, o = c, m + 1;
                              else
                              local r = _(Y, m + 1);
                                if r < 128 then
                                E, o = c - 128 + r * 128, m + 2;
                                else
                                local Iu = _(Y, m + 2);
                                  if Iu < 128 then
                                  E, o = c - 128 +(r - 128) * 128 + Iu * 16384, m + 3;
                                  else
                                  local uu = _(Y, m + 3);
                                  E, o =(c - 128) * 2097152 +(r - 128) * 16384 +(Iu - 128) + uu % 128 * 128 +(uu - uu % 128) * 2097152, m + 4;
                                end;
                              end;
                            end;
                            m, c = i * 16843009, o + E;
                            local r = c - E % 4;
                              for E = o, r - 1, 4 do
                              Z(Y, E,(H(P(Y, E), m)));
                            end;
                              for m = r, c - 1, 1 do
                              F(Y, m,(H(_(Y, m), i)));
                            end;
                            D[N] = 249;
                            u[N] = 34;
                            X[N] = 251;
                            z[N] = 12;
                          end;
                          else
                            if L == 45 then
                              if p then
                              local m = D[N];
                              local i = p[m];
                                if i then
                                i[4] = i;
                                i[5] = v[m];
                                i[6] = 5;
                                p[m] = nil;
                              end;
                            end;
                            else
                            d = D[N];
                            v[d], v[d + 1] = v[X[N]], u[N];
                          end;
                        end;
                      end;
                      else
                        if L >= 39 then
                          if L >= 41 then
                            if L < 42 then
                            d, y, l, h = D[N], X[N], u[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15)));
                            V = l < 16384 and 7 or(l < 2097152 and 14 or 21);
                            k, G = R(l, M(1, V) - 1), x(l, V);
                            X[N] = H(y, 72,(R(x(h, 14), 127)));
                            u[N] = H(k, 73,(R(h, 127)));
                            D[N] = H(d, 109,(R(x(h, 7), 127)));
                            z[N] = H(G, 10,(R(x(h, 21), 127)));
                            N = N - 1;
                            else
                              if L == 43 then
                              v[D[N]] = H(v[u[N]], X[N]);
                              else
                              v[D[N]](v[X[N]], S[N]);
                            end;
                          end;
                          else
                            if L == 40 then
                              if p then
                                for m in Q, p, nil do
                                local i = p[m];
                                  if i then
                                  i[4] = i;
                                  i[5] = v[m];
                                  i[6] = 5;
                                  p[m] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for m, i in Q, e, nil do
                                local Y = i[5];
                                  if e then
                                  i = e[m];
                                    if i then
                                    local c = s(Y);
                                    U(v, m, m + Y - 1, 1, c);
                                    i[4] = c;
                                    i[6] = 1;
                                    e[m] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return J[N], v[X[N]];
                            else
                            v[D[N]] = R(v[X[N]], u[N]);
                          end;
                        end;
                        else
                          if L >= 37 then
                            if L == 38 then
                            N = if v[X[N]] ~= D[N] then
                            u[N]
                            else
                            N;
                            else
                            v[D[N]] = v[X[N]] < S[N];
                          end;
                          else
                            if L == 36 then
                            v[u[N]](v[D[N]]);
                            else
                            v[u[N]][J[N]] = X[N];
                          end;
                        end;
                      end;
                    end;
                    else
                      if L < 62 then
                        if L < 57 then
                          if L < 55 then
                            if L ~= 54 then
                            v[u[N]] = v[D[N]](T[N]);
                            else
                            d = X[N];
                            v[d], v[d + 1] = S[N], J[N];
                          end;
                          else
                            if L == 56 then
                            d = n[u[N]];
                            d[4][d[6]] = v[D[N]];
                            else
                              if p then
                                for m in Q, p, nil do
                                local i = p[m];
                                  if i then
                                  i[4] = i;
                                  i[5] = v[m];
                                  i[6] = 5;
                                  p[m] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for m, i in Q, e, nil do
                                local Y = i[5];
                                  if e then
                                  i = e[m];
                                    if i then
                                    local c = s(Y);
                                    U(v, m, m + Y - 1, 1, c);
                                    i[4] = c;
                                    i[6] = 1;
                                    e[m] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[X[N]](A(v[D[N]], 1, v[D[N]].n));
                          end;
                        end;
                        else
                          if L >= 59 then
                            if L >= 60 then
                              if L ~= 61 then
                              v[D[N]] = q;
                              else
                              d, y, l = D[N], X[N], u[N];
                              h, V, k = d + l - 1, d + y, B(v[d](A(v, d + 1, d + y)));
                              U(k, 1, l, d, v);
                            end;
                            else
                            v[D[N]] = B(v[u[N]](v[X[N]]));
                          end;
                          else
                            if L ~= 58 then
                            y, d =(H(D[N],(R(H(Lu,(R(x(Lu, 29), 7))), 536870911)))), u[N] + 1;
                              for m = 1, X[N], 1 do
                              y = R(H(y,(M(y, 13))), 536870911);
                              y = H(y,(x(y, 13)));
                              y = R(H(y,(M(y, 14))), 536870911);
                              u[d] = H(u[d],(R(x(y, 0), 127)));
                              D[d] = H(D[d],(R(x(y, 7), 127)));
                              X[d] = H(X[d],(R(x(y, 14), 127)));
                              z[d] = H(z[d],(R(x(y, 21), 127)));
                              d = d + 1;
                            end;
                            z[N] = 12;
                            else
                            N = if v[D[N]] < S[N] then
                            N
                            else
                            X[N];
                          end;
                        end;
                      end;
                      else
                        if L < 66 then
                          if L >= 64 then
                            if L ~= 65 then
                            I[u[N]] = v[D[N]];
                            else
                            N = if v[D[N]] then
                            X[N]
                            else
                            u[N];
                          end;
                          else
                            if L ~= 63 then
                            v[u[N]] = v[X[N]] == J[N];
                            else
                            Lu = v[X[N]];
                          end;
                        end;
                        else
                          if L < 68 then
                            if L == 67 then
                            v[X[N]] = x(v[D[N]], u[N]);
                            else
                            v[X[N]] = v[D[N]][S[N]];
                          end;
                          else
                            if L < 69 then
                            q = v[D[N]];
                            else
                              if L ~= 70 then
                              N = v[X[N]];
                              else
                                if p then
                                  for m in Q, p, nil do
                                  local i = p[m];
                                    if i then
                                    i[4] = i;
                                    i[5] = v[m];
                                    i[6] = 5;
                                    p[m] = nil;
                                  end;
                                end;
                              end;
                                if e then
                                  for m, i in Q, e, nil do
                                  local Y = i[5];
                                    if e then
                                    i = e[m];
                                      if i then
                                      local c, E = m + Y, s(Y);
                                      U(v, m, c - 1, 1, E);
                                      i[4] = E;
                                      i[6] = 1;
                                      e[m] = nil;
                                    end;
                                  end;
                                end;
                              end;
                              return v[D[N]](v[u[N]]);
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
                else
                  if L < 106 then
                    if L < 88 then
                      if L >= 79 then
                        if L < 83 then
                          if L >= 81 then
                            if L ~= 82 then
                            v[D[N]] = v[X[N]] + S[N];
                            else
                            v[X[N]] = b(v[u[N]], D[N]);
                          end;
                          else
                            if L == 80 then
                            v[u[N]](T[N]);
                            else
                            local m;
                            local i, Y, c = D[N], T[N], S[N];
                            local E = c[- 2];
                              if E then
                              local o = #E / 3;
                                if o > 0 then
                                m = { };
                                local r, Iu = p, e;
                                  for uu = 1, o, 1 do
                                  local o =(uu - 1) * 3;
                                  local ju, Du = E[o + 3], E[o + 2];
                                    if ju == 0 then
                                    r = r or { };
                                    local mu = r[Du];
                                      if mu then
                                      else
                                      mu = {[6] = Du,[4] = v };
                                      r[Du] = mu;
                                    end;
                                    m[uu] = mu;
                                    else
                                      if ju == 3 then
                                      m[uu] = v[Du];
                                      else
                                        if ju == 2 then
                                        m[uu] = n[Du];
                                        else
                                          if ju == 1 then
                                          Iu = Iu or { };
                                          local ju = Iu[Du];
                                            if ju then
                                            else
                                            ju = {[4] = v,[5] = E[o + 1],[6] = Du };
                                            Iu[Du] = ju;
                                          end;
                                          m[uu] = ju;
                                          else
                                        end;
                                      end;
                                    end;
                                  end;
                                end;
                                p, e = r, Iu;
                                else
                              end;
                              else
                            end;
                            E = c[- 1];
                            c[E] = m;
                            local m = Y(A(c, 1, c[0]));
                            c[E] = nil;
                            v[i] = m;
                          end;
                        end;
                        else
                          if L < 85 then
                            if L ~= 84 then
                            d, y, l, h = D[N], H(q, R(x(q, 14), 262143),(R(x(q, 28), 15))), X[N], u[N];
                            V = h < 2097152 and 7 or 14;
                            k, G = R(h, M(1, V) - 1), x(h, V);
                            z[N] = H(G, 47,(R(x(y, 21), 127)));
                            X[N] = H(l, 64,(R(x(y, 14), 127)));
                            D[N] = H(d, 121,(R(x(y, 7), 127)));
                            u[N] = H(k, 95,(R(y, 127)));
                            N = N - 1;
                            else
                            v[X[N]] = n[D[N]][S[N]];
                          end;
                          else
                            if L >= 86 then
                              if L ~= 87 then
                              v[u[N]] = X[N] * v[D[N]];
                              else
                              N = if v[u[N]] ~= J[N] then
                              X[N]
                              else
                              N;
                            end;
                            else
                              if p then
                                for m in Q, p, nil do
                                local i = p[m];
                                  if i then
                                  i[4] = i;
                                  i[5] = v[m];
                                  i[6] = 5;
                                  p[m] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for m, i in Q, e, nil do
                                local Y = i[5];
                                  if e then
                                  i = e[m];
                                    if i then
                                    local c = s(Y);
                                    U(v, m, m + Y - 1, 1, c);
                                    i[4] = c;
                                    i[6] = 1;
                                    e[m] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return v[D[N]](v[u[N]], v[X[N]]);
                          end;
                        end;
                      end;
                      else
                        if L >= 75 then
                          if L >= 77 then
                            if L == 78 then
                            v[X[N]] = O[S[N]][J[N]];
                            else
                            v[X[N]] = Lu;
                          end;
                          elseif L == 76 then
                          v[X[N]] = S[N] + v[D[N]];
                          else
                          v[X[N]] = v[D[N]] + u[N];
                        end;
                        else
                          if L >= 73 then
                            if L ~= 74 then
                            v[u[N]] = v[X[N]] ~= J[N];
                            else
                            d, y, l = D[N], X[N], u[N];
                            h = d + y;
                            v[d] = B(v[d](A(v, d + 1, h)));
                          end;
                          else
                            if L == 72 then
                            v[D[N]][v[u[N]]] = v[X[N]];
                            else
                            v[u[N]] = v[X[N]] // v[D[N]];
                          end;
                        end;
                      end;
                    end;
                    else
                      if L >= 97 then
                        if L < 101 then
                          if L < 99 then
                            if L ~= 98 then
                            local m, i, Y = D[N], v[X[N]], u[N];
                            local c, E = R(i, 4294967295), R(Y, 4294967295);
                            local i, Y, o, r = R(c, 65535), x(c, 16), R(E, 65535), x(E, 16);
                            c = R(i * o + M(R(i * r + Y * o, 65535), 16), 4294967295);
                            r = nil;
                              repeat
                              E = c % 4294967296;
                                if E ~= E then
                                r = 0;
                                break;
                              end;
                              r = E - E % 1;
                            until true;
                            v[m] = r;
                            else
                            d = n[u[N]];
                            v[X[N]] = d[4][d[6]];
                          end;
                          else
                            if L ~= 100 then
                            d = n[D[N]];
                            v[u[N]] = d[4][d[6]][T[N]];
                            else
                            v[u[N]] = I[D[N]];
                          end;
                        end;
                        else
                          if L >= 103 then
                            if L < 104 then
                              if p then
                                for I in Q, p, nil do
                                local m = p[I];
                                  if m then
                                  m[4] = m;
                                  m[5] = v[I];
                                  m[6] = 5;
                                  p[I] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for I, m in Q, e, nil do
                                local i = m[5];
                                  if e then
                                  m = e[I];
                                    if m then
                                    local Y, c = I + i - 1, s(i);
                                    U(v, I, Y, 1, c);
                                    m[4] = c;
                                    m[6] = 1;
                                    e[I] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return A(v[D[N]], 1, v[D[N]].n);
                            elseif L == 105 then
                            v[D[N]] = B(v[X[N]]());
                            else
                            local I, m, i = u[N], H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911))), j[6];
                            local Y = H(i[I], 233644010);
                            i[I] = Y;
                            i, I = j[5], Y + 1;
                            Y = _(i, I);
                            local j, c;
                              if Y < 128 then
                              j, c = Y, I + 1;
                              else
                              local E = _(i, I + 1);
                                if E < 128 then
                                j, c = Y - 128 + E * 128, I + 2;
                                else
                                local o = _(i, I + 2);
                                  if o < 128 then
                                  j, c = Y - 128 +(E - 128) * 128 + o * 16384, I + 3;
                                  else
                                  local r = _(i, I + 3);
                                  j, c =(Y - 128) * 2097152 +(E - 128) * 16384 +(o - 128) + r % 128 * 128 +(r - r % 128) * 2097152, I + 4;
                                end;
                              end;
                            end;
                            Y, I = m * 16843009, c + j;
                            local E = I - j % 4;
                              for j = c, E - 1, 4 do
                              Z(i, j,(H(P(i, j), Y)));
                            end;
                              for j = E, I - 1, 1 do
                              F(i, j,(H(_(i, j), m)));
                            end;
                            u[N] = 19;
                            D[N] = 210;
                            X[N] = 59;
                            z[N] = 12;
                          end;
                          elseif L == 102 then
                            if p then
                              for I in Q, p, nil do
                              local j = p[I];
                                if j then
                                j[4] = j;
                                j[5] = v[I];
                                j[6] = 5;
                                p[I] = nil;
                              end;
                            end;
                          end;
                            if e then
                              for I, j in Q, e, nil do
                              local m = j[5];
                                if e then
                                j = e[I];
                                  if j then
                                  local i, Y = I + m - 1, s(m);
                                  U(v, I, i, 1, Y);
                                  j[4] = Y;
                                  j[6] = 1;
                                  e[I] = nil;
                                end;
                              end;
                            end;
                          end;
                          return v[X[N]], v[u[N]];
                          else
                          v[D[N]] = H(v[X[N]], v[u[N]]);
                        end;
                      end;
                      else
                        if L >= 92 then
                          if L >= 94 then
                            if L < 95 then
                            v[X[N]] = #v[u[N]];
                            else
                              if L == 96 then
                              d = n[u[N]];
                              v[X[N]] = d[4][d[6]][D[N]];
                              else
                              N = if v[u[N]] <= D[N] then
                              N
                              else
                              X[N];
                            end;
                          end;
                          else
                            if L == 93 then
                              if p then
                                for I in Q, p, nil do
                                local j = p[I];
                                  if j then
                                  j[4] = j;
                                  j[5] = v[I];
                                  j[6] = 5;
                                  p[I] = nil;
                                end;
                              end;
                            end;
                              if e then
                                for I, j in Q, e, nil do
                                local m = j[5];
                                  if e then
                                  j = e[I];
                                    if j then
                                    local i = s(m);
                                    U(v, I, I + m - 1, 1, i);
                                    j[4] = i;
                                    j[6] = 1;
                                    e[I] = nil;
                                  end;
                                end;
                              end;
                            end;
                            return;
                            else
                            v[X[N]] = v[u[N]] ~= D[N];
                          end;
                        end;
                        else
                          if L >= 90 then
                            if L == 91 then
                            N = if v[X[N]] < v[u[N]] then
                            N
                            else
                            D[N];
                            else
                            v[X[N]] = H(v[D[N]], S[N]);
                          end;
                          else
                            if L == 89 then
                            v[X[N]] = J[N] .. v[u[N]];
                            else
                            v[D[N]](v[u[N]], A(v[X[N]], 1, v[X[N]].n));
                          end;
                        end;
                      end;
                    end;
                  end;
                  else
                    if L < 124 then
                    a, t = y, l;
                    local I, j, m = h, V, k;
                      if L >= 115 then
                        if L < 119 then
                          if L >= 117 then
                          N = if L ~= 118 then
                            if u[N] < v[D[N]] then
                            N
                            else
                            X[N]
                            else
                              if v[D[N]] then
                              u[N]
                              else
                              X[N];
                              else
                                if L ~= 116 then
                                  if p then
                                    for i in Q, p, nil do
                                    local Y = p[i];
                                      if Y then
                                      Y[4] = Y;
                                      Y[5] = v[i];
                                      Y[6] = 5;
                                      p[i] = nil;
                                    end;
                                  end;
                                end;
                                  if e then
                                    for i, Y in Q, e, nil do
                                    local c = Y[5];
                                      if e then
                                      Y = e[i];
                                        if Y then
                                        local E = s(c);
                                        U(v, i, i + c - 1, 1, E);
                                        Y[4] = E;
                                        Y[6] = 1;
                                        e[i] = nil;
                                      end;
                                    end;
                                  end;
                                end;
                                return T[N], S[N];
                                else
                                v[u[N]] = v[X[N]] + v[D[N]];
                              end;
                            end;
                            else
                              if L < 121 then
                                if L == 120 then
                                v[u[N]] = v[X[N]] // D[N];
                                else
                                v[u[N]] = v[X[N]];
                              end;
                              elseif L >= 122 then
                                if L == 123 then
                                v[D[N]] = v[X[N]] < v[u[N]];
                                else
                                v[X[N]]();
                              end;
                              else
                              local i, Y, c = X[N], D[N], v[u[N]];
                              local E, o = R(Y, 4294967295), R(c, 4294967295);
                              local Y, _, Z, P = R(E, 65535), x(E, 16), R(o, 65535), x(o, 16);
                              c = R(Y * Z + M(R(Y * P + _ * Z, 65535), 16), 4294967295);
                              o = nil;
                                repeat
                                Z = c % 4294967296;
                                  if Z ~= Z then
                                  o = 0;
                                  break;
                                end;
                                o = Z - Z % 1;
                              until true;
                              v[i] = o;
                            end;
                          end;
                          else
                            if L >= 110 then
                              if L < 112 then
                              g = d;
                                if L ~= 111 then
                                d, y = X[N], D[N];
                                l = d + y;
                                h = v[l];
                                V = h.n;
                                  if p then
                                    for i in Q, p, nil do
                                    local Y = p[i];
                                      if Y then
                                      Y[4] = Y;
                                      Y[5] = v[i];
                                      Y[6] = 5;
                                      p[i] = nil;
                                    end;
                                  end;
                                end;
                                  if e then
                                    for i, Y in Q, e, nil do
                                    local c = Y[5];
                                      if e then
                                      Y = e[i];
                                        if Y then
                                        local E, o = i + c, s(c);
                                        U(v, i, E - 1, 1, o);
                                        Y[4] = o;
                                        Y[6] = 1;
                                        e[i] = nil;
                                      end;
                                    end;
                                  end;
                                end;
                                h.n = y + V - 1;
                                U(h, 1, V, y, h);
                                U(v, d + 1, l - 1, 1, h);
                                return v[d](A(h, 1, h.n));
                                else
                                local i, Y, c = D[N], v[X[N]], S[N];
                                local E, o = R(Y, 4294967295), R(c, 4294967295);
                                local c, _, Z, P = R(E, 65535), x(E, 16), R(o, 65535), x(o, 16);
                                Y = R(c * Z + M(R(c * P + _ * Z, 65535), 16), 4294967295);
                                o = nil;
                                  repeat
                                  _ = Y % 4294967296;
                                    if _ ~= _ then
                                    o = 0;
                                    break;
                                  end;
                                  o = _ - _ % 1;
                                until true;
                                v[i] = o;
                              end;
                              d = g;
                              else
                                if L >= 113 then
                                  if L == 114 then
                                  v[X[N]] = b(v[u[N]], v[D[N]]);
                                  else
                                  N = if u[N] <= v[D[N]] then
                                  N
                                  else
                                  X[N];
                                end;
                                else
                                d = u[N];
                                v[d], v[d + 1] = D[N], X[N];
                              end;
                            end;
                            else
                              if L >= 108 then
                                if L == 109 then
                                N = if v[X[N]] <= v[u[N]] then
                                N
                                else
                                D[N];
                                else
                                v[u[N]] = v[X[N]] == v[D[N]];
                              end;
                              else
                                if L ~= 107 then
                                v[X[N]] = D[N] + v[u[N]];
                                else
                                N = if v[D[N]] ~= v[u[N]] then
                                X[N]
                                else
                                N;
                              end;
                            end;
                          end;
                        end;
                        y, l, h, V, k = a, t, I, j, m;
                        else
                          if L < 133 then
                            if L >= 128 then
                              if L < 130 then
                                if L == 129 then
                                d, y, l = X[N], u[N], D[N];
                                h, V = d + l - 1, d + y;
                                k = v[V];
                                G = k.n;
                                f = y + G - 1;
                                k.n = f;
                                U(k, 1, G, y, k);
                                U(v, d + 1, V - 1, 1, k);
                                K = B(v[d](A(k, 1, k.n)));
                                U(K, 1, l, d, v);
                                else
                                v[X[N]] = v[D[N]] % u[N];
                              end;
                              else
                                if L >= 131 then
                                  if L == 132 then
                                  d, y, l = X[N], D[N], u[N];
                                  h = v[d];
                                  U(v, d + 1, d + y, l + 1, h);
                                  else
                                  v[D[N]] = v[X[N]] == u[N];
                                end;
                                else
                                y, d =(H(D[N],(R(H(q,(R(x(q, 29), 7))), 536870911)))), u[N] + 1;
                                  for I = 1, X[N], 1 do
                                  y = R(H(y,(M(y, 13))), 536870911);
                                  y = H(y,(x(y, 13)));
                                  y = R(H(y,(M(y, 14))), 536870911);
                                  u[d] = H(u[d],(R(x(y, 0), 127)));
                                  D[d] = H(D[d],(R(x(y, 7), 127)));
                                  X[d] = H(X[d],(R(x(y, 14), 127)));
                                  z[d] = H(z[d],(R(x(y, 21), 127)));
                                  d = d + 1;
                                end;
                                z[N] = 12;
                              end;
                            end;
                            else
                              if L >= 126 then
                                if L == 127 then
                                v[X[N]](S[N], J[N]);
                                else
                                v[u[N]] = v[X[N]] - v[D[N]];
                              end;
                              else
                                if L == 125 then
                                v[D[N]] = { };
                                else
                                C += W;
                                d = if W <= 0 then
                                C >= w
                                else
                                C <= w;
                                  if d then
                                  v[u[N]] = C;
                                  N = X[N];
                                  else
                                  N = D[N];
                                end;
                              end;
                            end;
                          end;
                          else
                            if L >= 137 then
                              if L >= 139 then
                                if L < 140 then
                                v[X[N]] = v[u[N]] > D[N];
                                else
                                  if L ~= 141 then
                                  v[u[N]] = v[X[N]](v[D[N]]);
                                  else
                                  d = n[X[N]];
                                  v[D[N]] = d[4][d[6]][v[u[N]]];
                                end;
                              end;
                              else
                                if L == 138 then
                                  if p then
                                    for I in Q, p, nil do
                                    local j = p[I];
                                      if j then
                                      j[4] = j;
                                      j[5] = v[I];
                                      j[6] = 5;
                                      p[I] = nil;
                                    end;
                                  end;
                                end;
                                  if e then
                                    for I, j in Q, e, nil do
                                    local m = j[5];
                                      if e then
                                      j = e[I];
                                        if j then
                                        local z = s(m);
                                        U(v, I, I + m - 1, 1, z);
                                        j[4] = z;
                                        j[6] = 1;
                                        e[I] = nil;
                                      end;
                                    end;
                                  end;
                                end;
                                return v[D[N]]();
                                else
                                v[u[N]] = v[X[N]] * D[N];
                              end;
                            end;
                            else
                              if L >= 135 then
                                if L == 136 then
                                v[u[N]] = T[N];
                                else
                                v[X[N]] = O[J[N]];
                              end;
                              elseif L ~= 134 then
                              v[X[N]] = - v[D[N]];
                              else
                              v[u[N]] = v[X[N]] - D[N];
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                  N = N + 1;
                end;
              end;
            end;
          end;
          end
