-- hub step 51  57_fake#1  (e107_91.lua line 32039, 1520 chars)
S("57_fake#1", function() local function L(j, g) local X, a = j and j.Parent and j.Text ~= g;
      if X then
      local W, l = j.Text, D[20];
      local j, V = l.tr;
        if j then
        l = D[20];
        V = l.tr(g);
        else
        V = j;
      end;
      a = W ~=(V or g);
      else
      a = X;
    end;
    return a;
  end;
  local j, g = setmetatable, { __mode = "k" };
  local X = j({ }, g);
    local function j(g, a) if L(g, a) then
    local W = X[g];
      if W then
        if W >= 5 then
        return;
      end;
    end;
    else
    return;
  end;
  X[g] =(X[g] or 0) + 1;
  local X, W = pcall(getconnections, g:GetPropertyChangedSignal("Text"));
    if X then
      for X, X in ipairs(W) do
      pcall(X.Disable, X);
    end;
  end;
  g.Text = a;
end;
    task.spawn(function() while true do
    local g = D[56];
      if not g then
      break;
    end;
    g = D[20];
      if not(g.fake) then
        if L(M.tl, M.t0) then
        local X = D[20];
        X.fake = true;
        else
        local X = D[20];
          if L(X.fbL, "Finder") then
          local L = D[20];
          L.fake = true;
          else
          local L = D[20];
            if L.fakeG then
            local L = D[20];
              if L.fakeG() then
              local L = D[20];
              L.fake = true;
            end;
          end;
        end;
      end;
    end;
    g = D[20];
      if g.fake then
      local L = D[20];
      j(L.fbL, "Finder");
    end;
    task.wait(1);
  end;
end);
end)
