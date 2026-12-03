-- hub step 14  20_farm#5  (e107_91.lua line 8290, 13670 chars)
S("20_farm#5", function() local ju, Tu = Lu({ name = "Treadmill", mover = true, gap = 2, pri = 9, soft = true }), D[20];
    Tu.treadT = P(Xu["Auto Treadmill"], "Auto Treadmill", "tread", false, function(fu) if not(fu) then
    uu(ju);
  end;
end);
  P(Xu["Admin Treadmill"], "Use Admin Treadmill", "adminTread", false, function(fu) if not(fu) then
  uu(ju);
end;
end);
P(Xu["Auto Treadmill"], "Auto Watch Ads", "watchAds", false);
Tu = D[20];
local fu, pu, Wu, lu, Gu = Tu.nostat, 0, 0, 0;
  local function Vu() pu = os.clock();
  local Ku = D[20];
  Ku.treadAt = pu;
  Ku = D[20];
    if Ku.onAdmin then
    lu = 0;
  end;
end;
local Ku = Lu({ name = "SpeedInfo", gap = 1, info = true });
  Ku.on = function() return true;
end;
  Ku.fn = function() local Ku = D[67];
  local hu = Ku();
  Ku = hu and tonumber(hu.Money);
  _("tst", fu, {["Speed power"] = hu and C(hu.SpeedPower) or "--", Cash = Ku and "$" .. C(Ku) or "--" });
  hu = o("Speed");
    if hu then
      if Gu then
        if hu > Gu then
        Vu();
      end;
    end;
  end;
  Gu = hu;
end;
  local function o() local fu, Gu = workspace:FindFirstChild("AdminTreadmill"), D[25];
  local Ku = Gu.adminTread and(fu or zu());
    if Ku then
    Gu = fu and(fu:FindFirstChild("Pad") or fu:FindFirstChildWhichIsA("BasePart", true));
    local hu, wu = Gu and Gu.Position;
      if hu then
      wu = hu;
      else
      local hu = D[28];
      wu =(hu(540.05, 68.6, - 369.7));
    end;
    return wu, true;
  end;
  fu = D[66];
  Ku, Gu = fu(), D[25];
  local hu, wu = Gu.tread and Ku and Ku.PlotFolder:FindFirstChild("TreadmillBottom");
    if hu then
    fu = D[28];
    wu = fu(hu.Position.X, 72, hu.Position.Z);
    else
    wu = hu;
  end;
  return wu;
end;
Tu = D[39];
local fu, Gu = Tu:FindFirstChild("RE/Treadmill/SpeedGained"), D[39];
Tu = Gu:FindFirstChild("RE/Treadmill/AssignedBeltShifted");
  if fu then
  d(fu.OnClientEvent, Vu);
end;
  if Tu then
    d(Tu.OnClientEvent, function(Tu, fu, Gu, Vu, Ku, hu) fu = D[20];
    Gu, Vu = fu.onAdmin, D[20];
    Vu.onAdmin = Tu ~= nil and hu == true;
      if Gu then
      Ku = D[20];
        if not(Ku.onAdmin) then
        Tu = D[25];
          if not(Tu.tread) then
            if not(zu()) then
            task.spawn(D[9], "RF/Treadmill/AskDoff");
          end;
        end;
      end;
    end;
  end);
end;
  ju.want = function() local Tu = D[15];
  local fu, Gu, Vu = Tu(), o();
    if fu then
      if not(Gu) then
      return;
    end;
    else
    return;
  end;
    if Vu then
    Tu = D[20];
    local Vu = Tu.onAdmin;
    local Tu =(if Vu then
    os.clock() - pu > 5
    else
    not Vu) and Gu or nil;
    return Tu;
  end;
    if fu.Anchored then
    return "wait";
    elseif os.clock() - pu < 3 then
    return "wait";
  end;
  return Gu;
end;
  ju.run = function(Tu, fu) local Gu, Gu = o();
    if Gu then
    local o = D[20];
      if o.onAdmin then
      lu += 1;
        if lu >= 3 then
        local o = D[20];
          if o.respawn then
          lu = 0;
          local o = D[11];
          o("Admin treadmill will not take you, respawning", "warn");
          o = D[20];
          return o.respawn();
        end;
      end;
      local o = D[11];
      o("Admin treadmill speed is not going up, getting back on", "warn");
        if not(D[13](fu)) then
        return;
      end;
    end;
  end;
  local o = D[11];
  o(Gu and "Going to the admin treadmill" or "Going to the treadmill");
  o = D[28];
    if not(Du(Tu + o(0, 1, 0), fu)) then
    return;
  end;
  Tu, o = D[20], D[20];
  Tu.hold =(o.hold or 0) + 1;
  Tu = os.clock() +(Gu and 2.5 or 3);
  pu = 0;
  o = false;
    while os.clock() < Tu and(fu()) and not o do
      if Gu then
      local lu = D[20];
      o = lu.onAdmin == true;
        if o then
        else
          if os.clock() > Tu - 0.1 then
          lu = D[9];
          local Vu, Ku, hu = lu("RF/Treadmill/AskWearStill");
          local wu, yu, iu = Vu and(Ku == true or type(hu) == "string" and hu:lower():find("already")) and true or false, D[20], D[20];
          yu.onAdmin = iu.onAdmin or wu;
          o = wu;
          else
        end;
      end;
        if not o then
        lu = D[23];
        lu();
      end;
      else
      local lu = D[9];
      local Vu, Ku, hu = lu("RF/Treadmill/AskWearStill");
      lu = D[15];
      local wu = lu();
      lu = wu and wu.Anchored or Vu and(Ku == true or type(hu) == "string" and hu:lower():find("already"));
      o = lu or os.clock() - pu < 3;
        if not o then
        task.wait(0.3);
      end;
    end;
  end;
  Tu = D[20];
  Tu.hold = Tu.hold - 1;
    if not(fu()) then
    Tu = D[13];
      return Tu(function() return true;
    end);
  end;
    if o then
    Wu = 0;
      if Gu then
      pu = os.clock();
    end;
    fu = D[11];
    return fu(Gu and "Training on the admin treadmill" or "Training speed", "ok");
  end;
  Wu += 1;
    if Wu >= 2 then
    Gu = D[20];
      if Gu.respawn then
      Wu = 0;
      Tu = D[11];
      Tu("Treadmill will not take you, respawning", "warn");
      o = D[20];
      o.respawn();
    end;
  end;
end;
local o = D[20];
  o.treadOn = function() return ju.on();
end;
  ju.on = function() local o = D[25];
  local ju, Tu = o.tread;
    if ju then
    Tu = ju;
    else
    o = D[25];
    Tu = o.adminTread and(zu() or workspace:FindFirstChild("AdminTreadmill") ~= nil);
  end;
  return Tu;
end;
local o, ju = Xu["Auto Progression"], { };
P(o, "Auto Buy Trail", "trails", false);
P(o, "Auto Upgrade Base", "upBase", false);
P(o, "Auto Upgrade Treadmill", "upTread", false);
local zu = M.pre;
  function M.pre(Tu) if zu then
  zu(Tu);
end;
  for zu, zu in next, Tu, nil do
  local Tu, fu = type(zu) == "table" and zu["Auto Progression"], type(zu) == "table" and zu["Auto Treadmill"];
    if type(Tu) == "table" then
      if Tu["Auto Claim"] then
        if not(Tu["Auto Claim Money"]) then
        Tu["Auto Claim Money"] = Tu["Auto Claim"];
      end;
    end;
  end;
    if type(Tu) == "table" then
      if type(fu) == "table" then
        if Tu["Auto Watch Ads"] ~= nil then
          if fu["Auto Watch Ads"] == nil then
          fu["Auto Watch Ads"] = Tu["Auto Watch Ads"];
        end;
      end;
    end;
  end;
end;
end;
  P(o, "Auto Claim Money", "claimCash", false, function(zu) ju[1] = zu;
  zu = D[25];
  zu.claimIndex = ju[1] or ju[2];
end);
  o:Toggle("Auto Claim Index", false, function(o) ju[2] = o;
  o = D[25];
  o.claimIndex = ju[1] or ju[2];
end);
  task.spawn(function() local o, ju = game:GetService("AdService"), { egg = 0, cash = 0 };
    local function zu() local Tu, fu = pcall(o.GetAdAvailabilityNowAsync, o, Enum.AdFormat.RewardedVideo);
    return Tu and fu and fu.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable;
  end;
    local function o(Tu, fu) local pu;
      local Wu, lu, Gu = Tu.OnClientEvent:Connect(function(Vu) pu = Vu == nil and true or Vu;
    end), pcall(fu), os.clock();
      while true do
      Tu, fu = lu and pu == nil and D[56];
        if Tu then
        local Vu = D[25];
        fu = Vu.watchAds;
        else
        fu = Tu;
      end;
        if not(fu and os.clock() - Gu < 120) then
        break;
      end;
      task.wait(0.2);
    end;
    Wu:Disconnect();
    fu = lu and pu;
    return fu;
  end;
    while true do
    local Tu = D[56];
      if not Tu then
      break;
    end;
    task.wait(3);
    Tu = D[25];
      if Tu.watchAds and zu() then
      local Tu, fu = os.clock(), X:FindFirstChild("AdEggBoostRemotes");
      local pu = fu and(fu:FindFirstChild("AskAdGrowthBoost"));
      local Wu = fu and(fu:FindFirstChild("AdGrowthBoostResult"));
        if pu and Wu then
          if Tu >= ju.egg then
            fu = o(Wu, function() local lu, Gu = pu:InvokeServer();
              if lu == false then
              error(tostring(Gu));
            end;
          end);
          ju.egg = os.clock() +(type(fu) == "table" and fu.completed == true and 30 or 120);
            if type(fu) == "table" then
              if fu.completed == true then
              c("Ads", "Egg growth +5 min", "ok");
            end;
          end;
        end;
      end;
      Wu = workspace:FindFirstChild("RVBillboard_Cash_Reward");
      fu = Wu and(Wu:FindFirstChild("Remotes"));
      local pu = fu and(fu:FindFirstChild("ShowAd"));
      Tu, Wu = fu and(fu:FindFirstChild("AdResult")), D[25];
        if Wu.watchAds then
          if pu then
            if Tu then
              if os.clock() >= ju.cash then
                if zu() then
                  fu = o(Tu, function() pu:FireServer();
                end);
                ju.cash = os.clock() +(fu and 30 or 120);
                  if fu then
                  c("Ads", "Cash ad watched", "ok");
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end);
local o = Lu({ name = "Progress", gap = 5, fail = { } });
  o.on = function() local ju = D[25];
  local zu, Tu = ju.claimCash;
    if zu then
    Tu = zu;
    else
    ju = D[25];
    Tu = ju.claimIndex;
  end;
  zu = nil;
    if Tu then
    zu = Tu;
    else
    ju = D[25];
    zu = ju.upBase;
  end;
  ju = nil;
    if zu then
    ju = zu;
    else
    Tu = D[25];
    ju = Tu.upTread;
  end;
  Tu = nil;
    if ju then
    Tu = ju;
    else
    zu = D[25];
    Tu = zu.trails;
  end;
  return Tu;
end;
local ju = { { "LimitedEgg", "GravityDisruptor", "LimitedEgg", "MechaReroll" }, { "BrainrotEgg", "BeeLauncher", "BrainrotEgg" }, { "MonsterEgg", "BeeLauncher", "MonsterEgg", "Mecha" } };
  o.fn = function() local zu = D[67];
  local Tu = zu();
    if not(Tu) then
    return;
  end;
  local fu, pu = tonumber(Tu.Money) or 0, D[25];
    if pu.claimCash then
    zu = D[9];
    local Wu, lu = zu("RF/AwayEarnings/FetchSummary");
      if Wu then
        if type(lu) == "table" then
        local Wu = tonumber(lu.ClaimableAmount);
          if Wu then
            if Wu > 0 then
            local Wu = D[9];
            Wu("RF/AwayEarnings/AskCollect", { Kind = "Claim" });
          end;
        end;
      end;
    end;
  end;
  zu = D[25];
    if zu.claimIndex then
    local Wu, lu, Gu = type(Tu.Index) == "table" and Tu.Index or { }, type(Tu.IndexClaimedCategories) == "table" and Tu.IndexClaimedCategories or { }, next;
      for Vu, Ku in Gu, Wu, nil do
        if Ku == true then
          if lu[Vu] ~= true then
          pu = D[9];
          pu("RF/Codex/AskRedeemAll");
          break;
        end;
      end;
    end;
    lu, Gu = type(Tu.GearInventory) == "table" and Tu.GearInventory or { }, ipairs;
      for Vu, Ku in Gu(ju) do
        if(o.fail[Ku[1]] or 0) < os.clock() and(tonumber(lu[Ku[2]]) or 0) <= 0 then
        Vu = X.Data:FindFirstChild(Ku[3]);
        local ju, lu = pcall(require, Vu);
        local Gu, Vu = true, false;
          if ju then
            if type(lu) == "table" then
            local ju, hu, wu, yu = ipairs, { }, lu.Entries, Ku[4] and(lu[Ku[4] .. "Entries"] or type(lu[Ku[4]]) == "table" and lu[Ku[4]].Entries);
            I:ly(hu, 0, wu, yu);
            wu, yu = Vu, Gu;
              for lu, lu in ju(hu) do
                for ju, ju in ipairs(type(lu) == "table" and lu or { }) do
                wu, yu = true, if Wu[ju.AssetId] then
                yu
                else
                false;
              end;
            end;
              if wu then
                if yu then
                o.fail[Ku[1]] = os.clock() + 60;
                hu = D[9];
                hu("RF/Codex/AskRedeemLimitedEgg", Ku[1]);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  pu = D[25];
    if pu.upBase then
    zu = D[34];
    local ju, Wu = zu.Bases, tonumber(Tu.BaseUpgradeLevel) or 1;
    local lu, Gu = ju and ju.BASES and ju.BASES[Wu + 1], D[22];
    ju = Gu("Bases", "GetMaxBaseLevel");
      if lu then
        if fu >=(tonumber(lu.Cost) or 1 / 0) then
          if ju then
            if Wu < ju then
            l("RE/Homestead/AskBaseTierRaise");
            return;
          end;
          else
          l("RE/Homestead/AskBaseTierRaise");
          return;
        end;
      end;
    end;
  end;
  pu = D[25];
    if pu.upTread then
    zu = D[22];
    local ju = zu("Tread", "GetByUpgradeLevel",(tonumber(Tu.TreadmillUpgradeLevel) or 0) + 1);
      if type(ju) == "table" then
        if ju._id then
          if fu >=(tonumber(ju.Price) or 1 / 0) then
          local Wu = D[9];
          Wu("RF/Treadmill/AskTierRaise", ju._id);
          return;
        end;
      end;
    end;
  end;
  zu = D[25];
    if zu.trails then
    local ju, zu, Wu = type(Tu.TrailInventory) == "table" and Tu.TrailInventory or { }, next, D[34];
    local Tu, lu = Wu.Trails;
      if Tu then
      Wu = D[34];
      lu = Wu.Trails.Directory;
      else
      lu = Tu;
    end;
    pu = nil;
      for Gu, Vu in zu, lu or { }, nil do
      Tu = type(Vu) == "table" and tonumber(Vu.Price);
      Gu = type(Vu) == "table" and Vu._id or Gu;
      pu = if Tu then
        if Tu <= fu then
          if ju[Gu] ~= true then
            if o.fail[Gu] then
            pu
            else
              if pu then
                if Tu < pu[2] then
                { Gu, Tu }
                else
                pu
                else
                { Gu, Tu }
                else
                pu
                else
                pu
                else
                pu;
              end;
                if pu then
                Wu = D[75];
                  if not(Wu("RF/Trailwear/AskPurchase", pu[1])) then
                  o.fail[pu[1]] = true;
                end;
              end;
            end;
          end;
        end)
