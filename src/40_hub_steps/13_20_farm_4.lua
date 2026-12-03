-- hub step 13  20_farm#4  (e107_91.lua line 7975, 10388 chars)
S("20_farm#4", function() local Tu, fu, Wu = { Boss = "Fractured", Scrambled = "Scrambled", Enchanted = "Enchanted", Nitro = "Nitro", Spectral = "Spectral", Alien = "Abducted", DarkMatter = "Dark Matter", Thunderous = "Thunderous", Blacklisted = "Blacklisted", Copper = "Copper", GreatBloom = "Spirit Bloom", Maple = "Maple", Arctic = "Arctic", Frostbite = "Frostbite", Aurora = "Aurora" }, { "Fractured", "Scrambled", "Enchanted", "Nitro", "Spectral", "Abducted", "Dark Matter", "Thunderous", "Blacklisted", "Copper", "Spirit Bloom", "Maple", "Arctic", "Frostbite", "Aurora" }, { };
  Wu.Fractured = s.fractured;
  Wu.Scrambled = s.scramble;
  Wu.Enchanted = s.essence;
  Wu.Nitro = s.nitro;
  Wu.Spectral = s.spectral;
  Wu.Abducted = "rbxassetid://99395515128275";
  Wu["Dark Matter"] = "rbxassetid://93377699933947";
  Wu.Blacklisted = "rbxassetid://110752639580758";
  Wu["Spirit Bloom"] = "rbxassetid://70859376044018";
  Wu.Arctic = "rbxassetid://119796579192511";
  Wu.Frostbite = "rbxassetid://128405260463736";
  Wu.Aurora = "rbxassetid://81294076004932";
    local function lu(Gu) if Wu[Gu] then
    return Wu[Gu];
  end;
  local Vu, Ku, hu = ipairs, { }, D[1];
  I:ly(Ku, 0, hu.Character, E());
    for hu, hu in Vu(Ku) do
      for Vu, Vu in ipairs(hu and hu:GetChildren() or { }) do
        if Vu:IsA("Tool") then
          if Vu:GetAttribute("ItemType") == "MutationConsumable" then
            if Tu[Vu:GetAttribute("MutationId") or Vu:GetAttribute("MutationTemplate") or "Boss"] == Gu then
              if Vu.TextureId ~= "" then
              Wu[Gu] = Vu.TextureId;
              return Vu.TextureId;
            end;
          end;
        end;
      end;
    end;
  end;
end;
local Wu, Gu = b(fu, lu);
local Vu = { Arctic = true, Frostbite = true, Aurora = true };
local Ku = Lu({ name = "Mutate", mover = true, gap = 1, pri = 3, soft = true, bad = { } });
lu = Xu["Auto Mutation"];
  local hu = P(lu, "Auto Mutate", "mutate", false, function(wu) if not(wu) then
  uu(Ku);
end;
end);
local wu, yu = B("mst", lu:Text("Mutate Status", "Off", hu)), { };
  for iu in next, Tu, nil do
  yu[iu] = true;
end;
    local iu = lu:Dropdown("Mutations To Use", Wu, fu, function(fu) for Wu, ku in next, Tu, nil do
    yu[Wu] = table.find(fu, ku) ~= nil;
  end;
end, true, nil, hu);
Gu(iu);
  task.delay(5, function() local fu = "ChilliLibrary/SAE_alien.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = yu.Alien;
    if if Wu then
    not Wu
    else
      next(yu) then
      local Wu = table.clone(iu.Value or { });
      Wu[#Wu + 1] = "Abducted";
        O("addAlien", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
  fu = "ChilliLibrary/SAE_darkmatter.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = yu.DarkMatter;
    if if Wu then
    not Wu
    else
      next(yu) then
      local Wu = table.clone(iu.Value or { });
      Wu[#Wu + 1] = "Dark Matter";
        O("addDM", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
  fu = "ChilliLibrary/SAE_storm.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = table.clone(iu.Value or { });
      for ku in next, Vu, nil do
        if not(table.find(Wu, Tu[ku])) then
        Wu[#Wu + 1] = Tu[ku];
      end;
    end;
      if next(yu) then
        O("addStorm", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
end);
local fu, Wu, Vu = { }, { }, D[20];
  local function iu(ku) local Cu = D[20];
  fu.rar = Cu.minRar(ku);
  Z();
end;
lu:Dropdown("Mutate Min Rarity", Vu.RANY, "Any", iu, false, "Only eggs of this rarity and above get mutated", hu);
  lu:Slider("Mutate Min Value", 0, 0, 0, function(Vu) fu.minV = Vu > 0 and Vu or nil;
  Z();
end, "log", nil, "Skip eggs worth less than this (0 = off)", hu);
Gu = D[20];
  local function Vu(iu) local ku = D[20];
  fu.sp = ku.names(iu);
  Z();
end;
lu:Dropdown("Mutate Target Eggs", Gu.eggList, { }, Vu, true, "Only mutate these eggs (empty = all)", hu);
local Gu, Vu = {["Highest Value"] = "Best value",["Best Rarity"] = "Best rarity",["Biggest Size"] = "Biggest" }, D[25];
Vu.mutFirst = "Best value";
  lu:Dropdown("Mutate Priority", { "Highest Value", "Best Rarity", "Biggest Size" }, "Highest Value", function(Vu) local iu = D[25];
  iu.mutFirst = Gu[Vu] or "Best value";
end, false, "Which egg gets mutated first", hu);
hu = D[20];
local Gu = hu.nostat;
  local function Vu() local hu, iu, ku, Cu, vu, Nu = { }, { Boss = 0, Scrambled = 0, Enchanted = 0, Nitro = 0, Spectral = 0, Alien = 0, DarkMatter = 0 }, ipairs, { }, D[1], D[1];
  I:ly(Cu, 0, vu.Character or(E()), Nu.Character and(E()));
    for vu, vu in ku(Cu) do
      for ku, Cu in ipairs(vu and vu:GetChildren() or { }) do
        if Cu:IsA("Tool") then
          if Cu:GetAttribute("ItemType") == "MutationConsumable" then
          ku = Cu:GetAttribute("MutationId") or Cu:GetAttribute("MutationTemplate") or "Boss";
          hu[ku] = hu[ku] or Cu;
          iu[ku] =(iu[ku] or 0) +(tonumber(Cu:GetAttribute("Uses")) or tonumber(Cu.Name:match("%[X(%d+)%]")) or 1);
        end;
      end;
    end;
  end;
  return hu, iu;
end;
lu = D[20];
lu.mutItems = Vu;
local lu = Lu({ name = "Bag", gap = 2, info = true });
  lu.on = function() return au("Farm");
end;
  lu.fn = function() local lu, lu = Vu();
  _("bag", Gu, { Fractured = tostring(lu.Boss), Scrambled = tostring(lu.Scrambled), Enchanted = tostring(lu.Enchanted), Nitro = tostring(lu.Nitro), Spectral = tostring(lu.Spectral), Abducted = tostring(lu.Alien),["Dark Matter"] = tostring(lu.DarkMatter) });
end;
  local function lu(Gu) Gu = Gu or(Vu());
    if not(next(Gu)) then
    wu("No consumables in your bag");
    return;
  end;
  local hu, iu, ku = { }, pairs, I[118](Q());
    for Cu, vu in iu(I:Vy(ku)) do
    local ku, Nu = type(vu) == "table" and vu.Placement;
      if ku then
      local qu = D[20];
      Nu = not qu.reserved[Cu];
      else
      Nu = ku;
    end;
      if Nu then
      local Nu, qu = Y(vu), false;
        for vu, vu in ipairs(Nu.m) do
        qu = qu or Wu[vu] == true;
      end;
      ku = D[70];
        if ku(fu, Nu) and not qu then
          for fu, Wu in next, Gu, nil do
            if yu[fu] then
              if not(Nu.ms[fu]) then
                if(Ku.bad[Cu .. fu] or 0) < os.clock() then
                Nu.uid = Cu;
                Nu.k = fu;
                Nu.tool = Wu;
                hu[#hu + 1] = Nu;
                break;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
    if #hu == 0 then
    wu("Waiting  |  No egg to mutate");
    return;
  end;
  wu(#hu .. " egg(s) can be mutated");
  iu = D[25];
  return pu(hu, iu.mutFirst)[1];
end;
local fu = Lu({ name = "MutateInfo", gap = 2, info = true });
  fu.on = function() return au("Farm");
end;
  fu.fn = function() lu();
end;
  Ku.want = function() local fu = D[20];
  local pu = fu.mutPick;
    if pu then
    local Wu, Gu = Q()[pu.uid], Vu();
    fu = type(Wu) == "table" and Wu.Placement and Y(Wu);
      for hu, hu in ipairs(fu and pu.ks or { }) do
        if Gu[hu] then
          if not(fu.ms[hu]) then
            if(Ku.bad[pu.uid .. hu] or 0) < os.clock() then
            fu.uid, fu.k, fu.tool = pu.uid, hu, Gu[hu];
            fu.pick = true;
            return fu;
          end;
        end;
      end;
    end;
    Wu = D[20];
    Wu.mutPick = nil;
    Ku.urgent = nil;
    Ku.soft = true;
    wu(fu and "Done with " .. fu.n or "The chosen egg is gone");
  end;
  pu = D[25];
    if not(pu.mutate) then
    return;
  end;
  pu = lu(Vu());
    if not pu then
    Ku.at = os.clock() + 5;
  end;
  return pu;
end;
local fu = { Boss = 10, Scrambled = 10, Nitro = 10, Enchanted = 100, Spectral = 25, Alien = 15, DarkMatter = 30, Thunderous = 100, Blacklisted = 25, Copper = 30, GreatBloom = 100, Maple = 10 };
  pcall(function() local pu, Wu = X.Shared:FindFirstChild("BossMasteryFlags", true), X.Shared:FindFirstChild("ScrambleMutationFlags", true);
  fu.Boss = require(pu).MutationConsumableSuccessPercent:Get();
  fu.Nitro = fu.Boss;
  fu.Scrambled = require(Wu).SuccessPercent:Get();
end);
  local function pu(Wu, Gu) local Vu, hu = ju(Wu.uid), D[20];
  local yu = hu.eggPos(Wu.uid);
    if Vu then
    else
      if yu then
      wu("Going to " .. Wu.n);
      hu = D[28];
        if not(Du(yu + hu(0, 3, 4), Gu)) then
        return;
      end;
      local iu = Vu;
        for ku = 1, 15, 1 do
        iu = ju(Wu.uid);
          if iu then
          break;
        end;
        task.wait(0.2);
      end;
      Vu = iu;
      else
    end;
  end;
    if not(Vu) then
    Ku.bad[Wu.uid .. Wu.k] = os.clock() + 30;
    return wu(Wu.n .. " is not in your pen");
  end;
  yu = D[20];
    if not(yu.needBody()) then
    return wu("Turning visible to use " .. Tu[Wu.k]);
  end;
  wu("Mutating " .. Wu.n .. " with " .. Tu[Wu.k]);
  yu = D[11];
  yu("Mutating " .. Wu.n);
  yu, hu = D[28], Vu:GetPivot().Position + D[28](0, 3, 4);
    if not(Du(hu, Gu)) then
    return;
  end;
  hu = D[8];
  Gu = hu();
    if Gu then
    pcall(Gu.EquipTool, Gu, Wu.tool);
  end;
  hu = D[1];
    if Wu.tool.Parent ~= hu.Character then
      pcall(function() local ju;
      ju, Wu.tool.Parent = D[1], D[1].Character;
    end);
  end;
  task.wait(0.3);
  local ju, Vu = os.clock(), D[9];
  local hu, yu = Vu("RF/BossMastery/AskUseMutationConsumable", Wu.uid);
    if hu and type(yu) == "table" and yu.Success then
      if yu.Mutated then
      wu(Wu.n .. " got " .. Tu[Wu.k]);
      c("Mutated", Wu.n .. " got " .. Tu[Wu.k], "ok");
      else
      wu(("%s roll missed on %s (%s%% chance)"):format(Tu[Wu.k], Wu.n, tostring(fu[Wu.k] or "?")));
    end;
    else
    Ku.bad[Wu.uid .. Wu.k] = os.clock() + 600;
    wu(("%s refused on %s: %s"):format(Tu[Wu.k], Wu.n, type(yu) == "table" and tostring(yu.Message or "no reason") or "no answer"));
  end;
  task.wait(math.max(0, 1 -(os.clock() - ju)));
    if Gu then
    pcall(Gu.UnequipTools, Gu);
  end;
  return true;
end;
  Ku.run = function(ju, Tu) if ju.pick then
  return pu(ju, Tu);
end;
local fu;
  while ju and(Tu()) do
  fu = pu(ju, Tu);
  ju = fu and Tu() and lu();
end;
return fu;
end;
  Ku.on = function() local ju = D[25];
  local Tu, fu = ju.mutate;
    if Tu then
    fu = Tu;
    else
    ju = D[20];
    fu = ju.mutPick ~= nil;
  end;
  return fu;
end;
end)
