-- hub step 11  20_farm#2  (e107_91.lua line 7808, 3558 chars)
S("20_farm#2", function() local Tu = Lu({ name = "Hatch", gap = 2, bad = { }, info = true });
  local Wu = Xu["Auto Hatch & Equip"];
  local lu, Gu = P(Wu, "Auto Hatch", "hatch", false), D[20];
  local Vu, Ku, hu = Gu.nostat, { }, D[20];
    local function wu(yu) local iu = D[20];
    Ku.rar = iu.minRar(yu);
  end;
  Wu:Dropdown("Hatch Min Rarity", hu.RANY, "Any", wu, false, "Hatch eggs of the chosen rarity and every rarity above it", lu);
    Wu:Slider("Min Hatch Value", 0, 0, 0, function(hu) Ku.minV = hu > 0 and hu or nil;
  end, "log", nil, "Skip eggs worth less than this (0 = off)", lu);
    Wu:Slider("Max Hatch Value", 0, 0, 1000, function(hu) Ku.maxV = hu > 0 and hu < 1000000000000 and hu or nil;
  end, "log", nil, "Only hatch eggs worth less than this, keep the better ones (far right = no limit)", lu);
  Gu = D[20];
    local function hu(wu) local yu = D[20];
    Ku.sp = yu.names(wu);
  end;
  Wu:Dropdown("Hatch Specific Eggs", Gu.eggList, { }, hu, true, "Only hatch these eggs (empty = all)", lu);
  P(Wu, "Auto Equip Best", "equip", false, nil, "Equip Best when a better pet appears");
    Tu.on = function() local Wu = D[25];
    local lu, Gu = Wu.hatch;
      if lu then
      Gu = lu;
      else
      Wu = D[25];
      Gu = Wu.placeIdx;
    end;
    Wu = nil;
      if Gu then
      Wu = Gu;
      else
      lu = D[25];
      Wu = lu.placeLim;
    end;
    return Wu or(au("Farm"));
  end;
    Tu.fn = function() local Wu, lu, Gu = { }, pairs, I[118](Q());
      for hu, wu in lu(I:Vy(Gu)) do
        if type(wu) == "table" then
          if wu.Placement then
          local yu = D[22];
            if yu("Egg", "IsReadyToHatch", hu) == true then
            Wu[#Wu + 1] = { hu, wu };
          end;
        end;
      end;
    end;
    lu, Gu = {["Ready now"] = tostring(#Wu) };
    Gu, lu.Hatched = D[46], tostring(D[46].hatched);
    _("hs", Vu, lu);
    Gu = D[25];
      if not(Gu.hatch) then
      lu = D[25];
        if not(lu.placeIdx) then
        local Vu = D[25];
          if not(Vu.placeLim) then
          return;
        end;
      end;
    end;
    Gu = D[25];
      if Gu.hatch then
        if Ku.maxV then
          if Ku.maxV <=(Ku.minV or 0) then
          lu = D[11];
          lu("Max Hatch Value must be above Min Hatch Value, nothing will hatch", "warn");
        end;
      end;
    end;
    Gu = D[20];
    local Vu, hu, wu = Gu.missAll(), ipairs, 0;
      for yu, iu in hu(Wu) do
        if wu >= 4 then
        break;
      end;
      yu, lu = iu[1], Y(iu[2]);
      local Wu, hu =(Tu.bad[yu] or 0) < os.clock();
        if Wu then
        Gu = D[25];
        local ku, Cu = Gu.hatch;
          if ku then
          local Gu = D[70];
          Cu =(Gu(Ku, lu));
          else
          Cu = ku;
        end;
        hu = Cu or Vu[lu.cat];
        else
        hu = Wu;
      end;
        if hu then
        Wu = D[20];
          if Wu.protect(yu, iu[2]) then
          else
          local Wu = wu + 1;
            if fu(yu) then
            local fu = D[46];
            fu.hatched = fu.hatched + 1;
            else
            Tu.bad[yu] = os.clock() + 10;
          end;
          task.wait(0.2);
          wu = Wu;
        end;
        else
      end;
    end;
  end;
  local Tu = Lu({ name = "Equip", gap = 8 });
    Tu.on = function() local fu = D[25];
    return fu.equip;
  end;
    Tu.fn = function() local Tu = D[9];
    local fu, Wu = Tu("RF/Haul/FetchWearBestStatus");
      if fu then
        if Wu then
        Tu = D[9];
        Tu("RF/Haul/WearBest");
      end;
    end;
  end;
end)
