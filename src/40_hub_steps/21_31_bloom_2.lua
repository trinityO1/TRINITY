-- hub step 21  31_bloom#2  (e107_91.lua line 12020, 9565 chars)
S("31_bloom#2", function() local K, o = Lu({ name = "Wisp", gap = 3 }), Xu["Butterfly Bloom"];
  local U = B("wt", o:Text("Wisp Status", "Off"));
  P(o, "Auto Wisp", "wisp", false);
  P(o, "Auto Banjo Cricket", "banjo", false);
  o = D[20];
  o.wispSay = U;
  o = D[20];
  local x = o.nostat;
    K.on = function() local R = D[25];
    return R.wisp or au("Event");
  end;
  o = D[34];
  local R = o.Wisp;
    local function ju() local Du = D[67];
    local zu = Du();
    Du = zu and zu.WispCompanion;
    return zu, type(Du) == "table" and Du or nil;
  end;
    local function Du(zu) if zu then
      if zu.Accepted then
        if zu.Unlocked then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  return(type(R) == "table" and R.List or { })[tonumber(zu.Stage) or 1];
end;
  local function zu(Su, Tu) return type(Su.Progress) == "table" and tonumber(Su.Progress[Tu.Id]) or 0;
end;
  local function Su(Tu, fu) return type(Tu.Claimed) == "table" and Tu.Claimed[fu.Id];
end;
local Tu = { };
  local function fu(pu) if not(Tu[pu]) then
  local Wu = { };
      pcall(function() for lu, lu in ipairs(require(X.Data.Areas.Configs[pu]).DropTable) do
      Wu[tostring(lu[1] or lu.Category)] = true;
    end;
  end);
  Tu[pu] = Wu;
end;
return Tu[pu];
end;
local Tu = { at = 0 };
  local function pu(Wu) if Tu.q == Wu then
    if os.clock() - Tu.at < 2 then
    local lu = Tu;
    return lu;
  end;
end;
local lu = D[67];
local Gu, Vu = lu(), fu(type(Wu.Match) == "table" and Wu.Match.AreaId);
local fu, Ku, hu = N(Gu or { }), { }, { };
  for N, wu in next, Gu and type(Gu.Inventory) == "table" and Gu.Inventory or { }, nil do
  lu = type(wu) == "table" and(wu.Category or wu.AssetCategory);
  lu = lu and tostring(lu);
    if lu then
      if Vu[lu] then
        if not(wu.IsFavorite) then
          if not(wu.InFuse) then
            if not(fu[N]) then
            Ku[lu] = Ku[lu] or { };
            table.insert(Ku[lu], N);
            hu[lu] =(hu[lu] or 0) + 1;
          end;
        end;
      end;
    end;
  end;
end;
  for N, N in pairs(Q()) do
  fu = type(N) == "table" and tostring(N.AssetCategory);
    if fu then
      if Vu[fu] then
      hu[fu] =(hu[fu] or 0) + 1;
    end;
  end;
end;
Tu = { q = Wu, at = os.clock(), supply = 0 };
  for N, Wu in next, Ku, nil do
    if #Wu >= 3 then
    fu, Vu = Tu, Tu;
    fu.ready = { Wu[1], Wu[2], Wu[3] };
    Vu.cat = N;
  end;
end;
  for N, fu in next, hu, nil do
  N = Tu;
  N.supply = math.max(Tu.supply, fu);
end;
lu = Tu;
return lu;
end;
  local function N(fu) local Wu, Wu = ju();
  local lu = Du(Wu);
    if lu then
      if Su(Wu, lu) then
      return false;
    end;
    else
    return false;
  end;
  local Gu = type(lu.Match) == "table" and lu.Match or { };
    if lu.Event == "PetFused" then
    return fu.a == Gu.AreaId and pu(lu).supply < 3;
  end;
    if lu.Event ~= "EggSecured" then
    return false;
    elseif zu(Wu, lu) >=(tonumber(lu.Target) or 1) then
    return false;
  end;
    for lu, Vu in next, Gu, nil do
      if lu == "AreaId" then
        if Vu ~= fu.a then
        return false;
      end;
      elseif lu == "Rarity" then
      Wu = v(fu.cat);
      Wu = Wu and Wu.Rarity;
        if Wu then
          if not(Wu.DisplayName == Vu) then
            if not(Wu._id == Vu) then
            return false;
          end;
        end;
        else
        return false;
      end;
      else
      return false;
    end;
  end;
  return true;
end;
local fu = D[20];
  fu.wispSteals = function() local fu = D[25];
    if not(fu.wisp) then
    return false;
  end;
  local Wu, Wu = ju();
  fu = Du(Wu);
    if fu then
      if Su(Wu, fu) then
      return false;
    end;
    else
    return false;
  end;
    if fu.Event == "EggSecured" then
    return zu(Wu, fu) <(tonumber(fu.Target) or 1);
  end;
  return fu.Event == "PetFused" and pu(fu).supply < 3;
end;
o = D[20];
local fu, Wu = o.wantEgg, D[20];
  Wu.wantEgg = function(o) local Wu = D[25];
    if Wu.wisp then
      if N(o) then
      return "wisp";
    end;
  end;
  return fu and(fu(o));
end;
  local function N(...) local o = D[54];
  local fu = o("Build", ...);
  return fu and(fu:IsA("BasePart") and fu.Position or fu:IsA("Model") and fu:GetPivot().Position);
end;
  local function o(fu) local Wu = D[67];
  local lu = Wu();
    if not(lu) then
    return;
  end;
    if lu.FusionLocked then
      if type(lu.FusionEggReward) == "table" then
      Wu = D[9];
      Wu("RF/Fusery/FinishReveal");
    end;
    return U("Fusing for the wisp quest");
  end;
  Wu = pu(fu);
    if not(Wu.ready) then
    return U(Wu.supply >= 3 and "Hatching eggs for the fuse quest" or "Stealing eggs for the fuse quest");
  end;
  local pu, Gu = { }, { };
    for Vu, Vu in ipairs(Wu.ready) do
    pu[Vu] = true;
  end;
  local Vu, Ku = ipairs, type(lu.FusionSlots) == "table" and lu.FusionSlots or { };
    for hu, wu in Vu(Ku) do
      if pu[wu] then
      Gu[wu] = true;
      else
      hu = D[9];
      hu("RF/Fusery/EjectPet", wu);
      task.wait(0.35);
    end;
  end;
    if lu.FusionInfoAcknowledged == false then
    Vu = D[9];
    Vu("RF/Fusery/ConfirmBriefing");
    task.wait(0.35);
  end;
  lu, Vu = ipairs, Wu.ready;
    for pu, pu in lu(Vu) do
      if not(Gu[pu]) then
      fu = D[9];
      fu("RF/Fusery/LoadPet", pu);
      task.wait(0.35);
    end;
  end;
  Ku = D[9];
  Ku("RF/Fusery/BeginFuse");
  Tu.at = 0;
  fu = D[74];
  U("Fusing 3 " .. fu(Wu.cat) .. " for the wisp quest");
end;
  K.fn = function() local K, Tu = ju();
    if not(Tu) then
    return U("Reading quest");
  end;
  local ju = type(R) == "table" and tonumber(R.StageCount) or 4;
    if Tu.Unlocked then
    _("wst", x, { Stage =("%d / %d"):format(ju, ju), Progress = "Complete" });
    return U("Done, the Enchanted Tree is open");
  end;
    if not(Tu.Accepted) then
    _("wst", x, { Stage =("0 / %d"):format(ju), Progress = "Not accepted" });
  end;
  local fu = Du(Tu);
    if fu then
    _("wst", x, { Stage =("%d / %d"):format(tonumber(Tu.Stage) or 1, ju), Progress =("%d / %d"):format(zu(Tu, fu), tonumber(fu.Target) or 1) });
  end;
  fu = D[25];
    if not(fu.wisp) then
    return U("Off");
  end;
    if K.FusionLocked then
      if type(K.FusionEggReward) == "table" then
      fu = D[9];
      fu("RF/Fusery/FinishReveal");
    end;
  end;
    if not(Tu.Accepted) then
    fu = type(R) == "table" and tonumber(R.RequiredSpeedPower) or 50000000000;
      if(tonumber(K.SpeedPower) or 0) < fu then
      return U("Needs " .. C(fu) .. " speed power to meet the wisp");
    end;
    local x = D[54];
    local R = x("Build");
      if R then
        if not(R:GetAttribute("EnchantedForestZoneRevealed")) then
        return U("Waiting for the Enchanted Forest to open");
      end;
      else
      return U("Waiting for the Enchanted Forest to open");
    end;
    x = D[20];
    x.wispGo = { N("EnchantedForestZone", "WispSpawn"), "Accept" };
    return U("Going to accept the quest");
  end;
  fu = Du(Tu);
    if fu then
      if not(Su(Tu, fu)) then
        if zu(Tu, fu) >=(tonumber(fu.Target) or 1) then
        K = D[9];
        K("RF/WispCompanion/Request", "Claim", fu.Id);
        return U("Claimed " .. tostring(fu.Title));
      end;
    end;
  end;
    if(tonumber(Tu.Stage) or 1) >= ju then
      if not(Tu.Returning) then
      K = D[9];
      K("RF/WispCompanion/Request", "BeginReturn");
    end;
    local K = D[20];
    K.wispGo = { N("EnchantedForestZone", "Zone13Props", "EnchantedTree", "WispAnchor") or N("EnchantedForestZone", "WispAnchor"), "Return" };
    return U("Returning the wisp");
  end;
    if not fu then
    return U("Reading quest");
  end;
    if fu.Event == "PetFused" then
    return o(fu);
  end;
  U(tostring(fu.Title) ..(type(fu.Match) == "table" and fu.Match.Rarity and " - waiting for that egg in this server" or ""));
end;
local K = Lu({ name = "WispGo", mover = true, gap = 3, pri = 4 });
  K.on = function() local N = D[25];
  return N.wisp;
end;
  K.want = function() local N = D[20];
  local o, U = N.wispGo;
    if o then
    N = D[20];
    U = N.wispGo[1];
    else
    U = o;
  end;
  N = nil;
    if U then
    o = D[20];
    N = o.wispGo;
    else
    N = U;
  end;
  return N or nil;
end;
  K.run = function(K, N) local o = K[1];
    if D[13](N) then
    local U = D[14];
      if not(U(N)) then
      return;
    end;
    else
    return;
  end;
  local U = D[15];
  local x = U();
    if x then
    U = D[16];
      if U(x.Position) then
      local R = D[17];
        if not(R(N, "Wisp", 0.3)) then
        return;
      end;
    end;
  end;
  U, x = D[1], D[1];
  pcall(D[1].RequestStreamAroundAsync, D[1], o);
  local U = D[15];
  local x = U();
    if not(x) then
    return;
  end;
    if(x.Position - o).Magnitude > 1200 then
      if H() > 0 then
      U = D[28];
      mu(o + U(0, 3, 3), N);
    end;
  end;
  U = D[15];
  x = U();
    if x then
      if(x.Position - o).Magnitude > 40 then
      local x, R = D[20], D[28];
        if not(x.stepTo(o + R(0, 0, 3), N)) then
        return;
      end;
    end;
  end;
  U = D[8];
  local x, R = U(), 0;
    while true do
    local ju, Du = x and N() and R < 3;
      if ju then
      U = D[15];
      Du =(U());
      else
      Du = ju;
    end;
    ju = nil;
      if Du then
      local zu = D[15];
      ju =(zu().Position - o).Magnitude > 6;
      else
      ju = Du;
    end;
      if not ju then
      break;
    end;
    x:MoveTo(o);
    R += task.wait(0.2);
  end;
  task.wait(0.5);
  U = D[9];
  U("RF/WispCompanion/Request", K[2]);
  N = D[20];
  N.wispGo = nil;
end;
end)
