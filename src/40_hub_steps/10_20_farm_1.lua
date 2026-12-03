-- hub step 10  20_farm#1  (e107_91.lua line 7539, 8121 chars)
S("20_farm#1", function() local Wu = Lu({ name = "Place", mover = true, gap = 8, pri = 4, soft = true, bad = { } });
  local lu = Xu["Auto Place Egg"];
  local Gu = B("pen", lu:Text("Pen Status", "Pen status unknown"));
    local Vu = P(lu, "Auto Place Egg", "place", false, function(Ku) if not(Ku) then
    uu(Wu);
  end;
end);
P(lu, "Place And Hatch Missing Index Eggs", "placeIdx");
P(lu, "Place And Hatch Limited Tundra Boss Index Eggs", "placeLim", false);
local Ku, hu, wu, yu = { Always = "Always",["Steal Idle"] = "Steal is idle",["After Steal"] = "Right after a steal",["Night Only"] = "Only at night" }, {["Biggest Size"] = "Biggest",["Highest Value"] = "Best value",["Smallest Size"] = "Smallest",["Lowest Value"] = "Lowest value",["Backpack Order"] = "Backpack" }, D[25], D[25];
wu.placeWhen = "Always";
yu.placeFirst = "Best value";
  lu:Dropdown("Place Egg Rule", { "Always", "Steal Idle", "After Steal", "Night Only" }, "Always", function(iu) local ku = D[25];
  ku.placeWhen = Ku[iu] or "Always";
end, false, nil, Vu);
  lu:Dropdown("Place Egg Order", { "Biggest Size", "Highest Value", "Smallest Size", "Lowest Value", "Backpack Order" }, "Highest Value", function(Ku) local iu = D[25];
  iu.placeFirst = hu[Ku] or "Best value";
end, false, nil, Vu);
local Ku, hu, iu = { }, { }, D[20];
wu = #iu.RANY;
  for iu = 2, wu, 1 do
  yu = nil;
  yu, hu[#hu + 1] = D[20], D[20].RANY[iu];
end;
  local function wu(yu) local iu, ku = ipairs;
    for Cu, vu in iu(yu) do
    ku = ku or { };
    Cu = D[20];
    ku[Cu.RIDX[vu] or 0] = true;
  end;
  Ku.rar = ku;
end;
lu:Dropdown("Place Rarities", hu, { }, wu, true, "Only place eggs of the picked rarities (empty = all)", Vu);
hu = D[20];
  local function wu(yu) local iu = D[20];
  Ku.sp = iu.names(yu);
end;
lu:Dropdown("Place Specific Eggs", hu.eggList, { }, wu, true, "Only place these eggs (empty = all)", Vu);
  lu:Slider("Min Place Value", 0, 0, 0, function(hu) Ku.minV = hu > 0 and hu or nil;
end, "log", nil, "Skip eggs worth less than this (0 = off)", Vu);
  lu:Slider("Max Place Value", 0, 0, 1000, function(lu) Ku.maxV = lu > 0 and lu < 1000000000000 and lu or nil;
end, "log", nil, "Only place eggs worth less than this, keep the better ones (far right = no limit)", Vu);
local lu, hu = 0, D[20];
local wu, yu = hu.onSteal, D[20];
  yu.onSteal = function(hu) lu = os.clock();
    if wu then
    wu(hu);
  end;
end;
  local function hu() local wu = D[66];
  local yu, iu, ku, Cu, vu = wu(), D[33], next, { }, D[20];
  I:ly(Cu, 0, workspace:FindFirstChild("PlacedEggRenders"), vu.hidden);
  vu = 0;
    for Nu, qu in ku, Cu, nil do
    wu, Nu = ipairs, I[118](qu:GetChildren());
      for ku, Cu in wu(I:Vy(Nu)) do
        if Cu:IsA("Model") then
        qu, ku = D[1], Cu.Name:find(D[1].UserId .. "_", 1, true);
          if ku == 1 then
          local wu, ku = vu + 1, iu + Cu:GetPivot().Position;
          vu, iu = wu, ku;
          else
        end;
        else
      end;
    end;
  end;
    if vu > 0 then
    return iu / vu;
  end;
  return yu and yu.PetArea and yu.PetArea.Position;
end;
local wu = I:Jy(19, 20, {[66] = D,[28] = D,[27] = D }, L, u, nil);
  local function yu(iu) local ku = D[22];
    if ku("Egg", "WearEggTool", iu) == false then
    return false;
  end;
  ku = os.clock() + 2;
    while os.clock() < ku do
      if x() == iu then
      return true;
    end;
      if os.clock() > ku - 1.3 then
      local ku, Cu = ipairs, E() and E():GetChildren() or { };
        for vu, vu in ku(Cu) do
          if vu:GetAttribute("UID") == iu then
          local iu, iu = D[8], D[8];
          pcall(D[8]().EquipTool, D[8](), vu);
        end;
      end;
    end;
    task.wait(0.1);
  end;
  return false;
end;
Vu = D[20];
Vu.wear = yu;
  local function Vu() local iu = D[25];
  local ku = iu.placeWhen;
    if ku == "Steal is idle" then
    iu = D[25];
    local Cu = iu.steal;
    return if Cu then
    Tu.empty ~= nil
    else
    not Cu;
  end;
    if ku == "Right after a steal" then
    iu = os.clock() - lu;
    return iu < 12;
  end;
    if ku == "Only at night" then
    return H() < 14;
  end;
  return true;
end;
  local function Tu() local lu, iu, ku, Cu = Q(), { }, { }, D[20];
  local vu, Nu, qu = Cu.missAll(), { }, 0;
    for tu, Yu in pairs(lu) do
      if type(Yu) == "table" then
        if Yu.Placement then
        tu = qu + 1;
        Nu[Yu.AssetCategory or Yu.Category or ""] = true;
        qu = tu;
        else
      end;
      else
    end;
  end;
  Cu = pairs;
    for tu, Yu in Cu(lu) do
      if type(Yu) == "table" then
        if not(Yu.Placement) then
          if(Wu.bad[tu] or 0) < os.clock() then
          local cu = D[20];
            if not(cu.reserved[tu]) then
            local cu = D[20];
              if not(cu.protect(tu, Yu)) then
              local cu = Y(Yu);
              cu.uid = tu;
                if vu[cu.cat] and not Nu[cu.cat] then
                Nu[cu.cat] = true;
                ku[#ku + 1] = cu;
                else
                local tu = D[25];
                  if tu.place then
                  local tu = D[70];
                    if tu(Ku, cu) then
                    iu[#iu + 1] = cu;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  vu = D[67];
  local tu, Yu = vu(), 0;
    for cu in next, tu and type(tu.EquippedAssets) == "table" and tu.EquippedAssets or { }, nil do
    Yu += 1;
  end;
  Nu = 0;
    for cu, cu in pairs(lu) do
    Nu = if type(cu) == "table" then
      if cu.Placement then
      Nu
      else
      Nu + 1
      else
      Nu;
    end;
      Cu, vu = pcall(function() local cu = D[34];
      return cu.Bases.GetAssetEquipCapacity(tu and tonumber(tu.BaseUpgradeLevel) or 0);
    end);
    Gu(Ku.maxV and Ku.maxV <=(Ku.minV or 0) and "Max Place Value must be above Min Place Value, nothing will be placed" or("Eggs placed %d/%d  -  %d/%d pets equipped, %d in bag"):format(qu, 30, Yu, Cu and tonumber(vu) or 0, Nu));
    return qu, iu, lu, ku;
  end;
  local lu = Lu({ name = "PlaceInfo", gap = 2, info = true });
    lu.on = function() return au("Farm");
  end;
  lu.fn = Tu;
    Wu.want = function() local lu, Gu, Ku, iu = Tu();
      if lu >= 30 then
      return;
      elseif #Gu + #iu == 0 then
      return;
      elseif #iu == 0 then
        if not(Vu()) then
        return;
      end;
    end;
    local Tu = D[25];
      if Tu.placeFirst ~= "Backpack" then
      local Tu = D[25];
      pu(Gu, Tu.placeFirst);
    end;
      for Tu, Vu in ipairs(iu) do
      table.insert(Gu, Tu, Vu);
    end;
    return { list = Gu, room = 30 - lu, recs = Ku };
  end;
    Wu.run = function(Tu, lu) local Gu = hu();
      if not(Gu) then
      return;
    end;
    local Vu = D[11];
    Vu("Walking to your pen");
    Vu = D[28];
      if not(Du(Gu + Vu(0, 3, 0), lu)) then
      return;
    end;
    local Ku, hu, iu, ku = wu(Tu.recs), math.min(Tu.room, #Tu.list), 0, 0;
      for wu = 1, hu, 1 do
        if not(lu()) then
        break;
      end;
      Vu = Tu.list[wu];
        if yu(Vu.uid) then
        Gu = false;
          for lu = 1, 8, 1 do
          iu += 1;
          lu = Ku[iu];
            if not lu then
            break;
          end;
          wu = D[75];
            if wu("RF/EggWorld/AskPlaceEgg", { Uid = Vu.uid, LocalCFrame = lu[1] }) then
            ku += 1;
            local lu = D[46];
            lu.placed = lu.placed + 1;
            Gu = true;
            break;
          end;
        end;
          if not Gu then
          Wu.bad[Vu.uid] = os.clock() + 60;
        end;
        task.wait(0.25);
        else
        Wu.bad[Vu.uid] = os.clock() + 20;
      end;
    end;
    Tu = D[22];
    Tu("Egg", "DoffEggTool");
      if ku > 0 then
      Vu = D[11];
      Vu("Placed " .. ku .. " egg(s)", "ok");
    end;
  end;
    Wu.on = function() local Tu = D[25];
    local Wu, lu = Tu.place;
      if Wu then
      lu = Wu;
      else
      Tu = D[25];
      lu = Tu.placeIdx;
    end;
    Wu = nil;
      if lu then
      Wu = lu;
      else
      Tu = D[25];
      Wu = Tu.placeLim;
    end;
    return Wu;
  end;
end)
