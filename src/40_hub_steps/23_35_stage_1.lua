-- hub step 23  35_stage#1  (e107_91.lua line 12731, 2133 chars)
S("35_stage#1", function() local K = Lu({ name = "Stage", mover = true, gap = 0.5, pri = 50, soft = true, aux = true });
    local function N() local o = D[20];
    local U, x = o.starWants;
      if U then
      o = D[20];
      x = o.starWants();
      else
      x = U;
    end;
      if x then
      return "field";
      else
      o = D[20];
        if o.bloomWants then
        U = D[20];
          if U.bloomWants() then
          return "field";
        end;
      end;
    end;
    x, U, o = D[20], pcall(D[20].targetsSoon);
    local x = D[25];
    local R, ju = x.steal and U and type(o) == "table";
      if R then
      x = D[20];
      ju = x.fieldFresh;
      else
      ju = R;
    end;
    return(ju and o[1] or nil) and "field" or nil;
  end;
    K.on = function() local o = D[22];
    local U = o("Cycle", "IsNightPhase", V());
    local x, R = not U;
      if U then
      R = x;
      else
      o = D[22];
      R = o("Wall", "IsSealed") == true;
    end;
    U, x = R and 0.5 or 50, D[20];
      if x.rank.Stage ~= U then
      o = D[20];
      o.rank.Stage = U;
    end;
    return R and N() ~= nil;
  end;
    K.want = function() local o = D[21];
      if not(o()) then
      local o = D[15];
        if o() then
        return N();
      end;
    end;
  end;
    K.run = function(K, N) K = D[20];
      if K.inFuse then
      local o = D[20];
        if o.inFuse() then
        local o = D[11];
        o("Leaving the portal zone before the field opens");
        o = D[20];
        o.leaveFuse();
      end;
    end;
      if not(D[13](N)) then
      return;
    end;
    K = D[15];
    local o, U = K(), D[47];
    local x, x = D[28], U() + D[28](0, 3, 0);
      if o then
      U = D[16];
        if U(o.Position) then
          if(o.Position - x).Magnitude > 8 then
          K = D[11];
          K("To the safe zone before the field opens");
          local o = D[53];
            if not(o(x, N, 250)) then
            return;
          end;
        end;
      end;
    end;
    x = D[17];
    x(N, "Ready in the safe zone", 0);
    K = D[11];
    K("Field open, the top task goes first");
  end;
end)
