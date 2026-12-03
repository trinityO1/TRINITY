-- hub step 24  36_admin#1  (e107_91.lua line 12821, 20600 chars)
S("36_admin#1", function() local function K(N) local o, U = pcall(function() local x = D[34];
      return x.Egg.ReadFieldEgg(N);
    end);
      if o then
        if type(U) == "table" then
        return U;
      end;
    end;
    o = D[18];
    U = o();
      if type(U[N]) == "table" then
      return U[N];
    end;
      for o, o in pairs(U) do
        if type(o) == "table" then
          if o.Uid == N then
          return o;
        end;
      end;
    end;
  end;
    local function N(o) return o and o:IsA("Model") and o:GetPivot().Position;
  end;
    local function o() local U, x = ipairs, { "CaptureTheEggSpawn", "AdminAbuseEggSpawn" };
      for R, ju in U(x) do
      R = D[54];
      local U = R("Areas", ju);
        if U then
          if U:IsA("BasePart") then
          return U.Position;
        end;
      end;
    end;
  end;
    local function U(x, R) local ju = workspace:FindFirstChild("AreaEggSlotsClient");
    return N(ju and ju:FindFirstChild(x)) or N(workspace:FindFirstChild(x)) or R and typeof(R.BottomCFrame) == "CFrame" and R.BottomCFrame.Position or(o());
  end;
    local function o(x) local R = tonumber(x and x.CarrierUserId);
    return R and R > 0 and R or nil;
  end;
    local function x(R, ju) local Du = D[21];
    local zu = Du(R);
    R = nil;
      if zu then
      R = zu;
      else
      Du = nil;
      Du, R = D[1], o(ju) == D[1].UserId;
    end;
    return R;
  end;
    local function R(ju, Du, zu) local Su = D[15];
    local Tu, fu = Su(), D[8];
    Su = fu();
      if not(Tu) then
      return;
    end;
      if Su then
      Su.PlatformStand = true;
    end;
    Su = ju - Tu.Position;
    local pu, Wu = Su.Magnitude > Du * zu and Tu.Position + Su.Unit * Du * zu or ju, D[28];
    ju, fu = Wu(Su.X, 0, Su.Z), D[26];
    Tu, Su = ju.Magnitude > 0.5 and CFrame.lookAt(pu, pu + ju);
      if Tu then
      Su = Tu;
      else
      Wu = D[27];
      Su =(Wu(pu));
    end;
    fu(Su);
  end;
    local function ju(Du, zu) local Su, Tu, fu, pu, Wu = ipairs, I[118](workspace:GetChildren()), 14;
      for lu, Gu in Su(I:Vy(Tu)) do
      lu = Gu.Name == "SmartPromptPart" and Gu:IsA("BasePart") and Gu:FindFirstChild("CarryAreaEgg");
        if lu then
          if lu:IsA("ProximityPrompt") then
          local Vu = D[28];
          local Ku = Vu(Gu.Position.X - zu.X, 0, Gu.Position.Z - zu.Z).Magnitude;
            if Ku < fu then
            fu, pu, Wu = Ku, lu, Gu;
            else
          end;
          else
        end;
        else
      end;
    end;
    zu, Tu = pu and workspace:FindFirstChild("AreaEggSlotsClient"), ipairs;
    Su = zu and zu:GetChildren() or { };
      for lu, Gu in Tu(Su) do
      zu = Gu.Name ~= Du and N(Gu);
        if zu then
        lu = D[28];
          if lu(zu.X - Wu.Position.X, 0, zu.Z - Wu.Position.Z).Magnitude + 1.5 < fu then
          return;
        end;
      end;
    end;
    return pu;
  end;
    local function N(Du, zu) local Su = D[8];
    local Tu, fu = Su(), D[1];
    Su = fu.Character;
      if Tu then
        if Su then
          if Su:FindFirstChildWhichIsA("Tool") then
          pcall(Tu.UnequipTools, Tu);
        end;
      end;
    end;
    Su, Tu = os.clock() + 1.4, 0;
      while os.clock() < Su and(zu()) do
      fu = K(Du);
        if x(Du, fu) then
        return true;
      end;
        if o(fu) then
        return false;
      end;
      local zu = U(Du, fu);
        if zu then
        local Su, pu, Wu = D[26], D[27], D[28];
        Su(pu(zu + Wu(0, 2.5, 0)));
          if os.clock() >= Tu then
          Tu = os.clock() + 0.08;
          local Su = fireproximityprompt and ju(Du, zu);
            if Su then
              pcall(function() Su.HoldDuration = 0;
              fireproximityprompt(Su);
            end);
            else
            task.spawn(D[22], "Egg", "CarryFieldEgg", Du, fu and fu.AreaId and fu.NestId and fu.AreaId .. ":" .. fu.NestId);
          end;
          else
        end;
        else
      end;
      zu = D[23];
      zu();
    end;
    return x(Du, K(Du));
  end;
  local ju = Xu["Capture The Egg"];
    local function Du(zu) local Su = D[20];
    Su.capSt = zu;
  end;
    local zu = Lu({ name = "Capture", mover = true, gap = 0.25, pri = - 1, urgent = true, ev = function() return true;
  end
  });
    local Su = P(ju, "Auto Capture Event Egg", "capture", false, function(Tu) if not(Tu) then
    uu(zu);
  end;
end);
P(ju, "Take It From The Holder", "capTake", true, nil, nil, Su);
r(ju, "Hold Height", "capH", 20, 120, 45, "studs", 1, nil, nil, Su);
r(ju, "Keep Away Distance", "capAway", 20, 150, 45, "studs", 1, nil, nil, Su);
  local function ju() local Tu = workspace:GetAttribute("Event_CaptureTheEggUid");
  return type(Tu) == "string" and Tu ~= "" and Tu or nil;
end;
local Tu = { };
local fu = - 9;
  local function pu() if os.clock() - fu < 5 then
  local Wu = Tu;
  return Wu;
end;
local Wu;
Wu, Tu = os.clock(), { };
fu = Wu;
Wu = D[54];
local fu, lu = Wu("Areas", "EggCarryBounds"), ipairs;
Wu = fu and fu:GetChildren() or { };
  for Gu, Vu in lu(Wu) do
    if Vu:IsA("BasePart") and Vu.Name ~= "SafeZone" and Vu.Position.Y > 0 and Vu.Size.X > 60 and Vu.Size.Z > 60 then
    fu = D[28];
    local lu, Ku = fu(1000000000, 0, 1000000000), D[28];
    local fu, hu, wu, yu = Ku(- 1000000000, 0, - 1000000000), Vu.Size / 2, ipairs, { - 1, 1 };
      for iu, ku in wu(yu) do
      Ku, Gu = ipairs, { - 1, 1 };
        for Cu, vu in Ku(Gu) do
        Cu, iu = D[28], Vu.CFrame:PointToWorldSpace(D[28](hu.X * ku, 0, hu.Z * vu));
        lu, fu =(lu:Min(iu)),(fu:Max(iu));
      end;
    end;
    Ku = Tu;
    wu, yu = #Ku + 1, { lo = lu, hi = fu };
    yu.y, Ku[wu] = Vu.Position.Y + hu.Y, yu;
  end;
end;
Wu = Tu;
return Wu;
end;
  local function Tu(fu, Wu) Wu = Wu or 0;
    for lu, lu in ipairs(pu()) do
      if fu.X >= lu.lo.X + Wu then
        if fu.X <= lu.hi.X - Wu then
          if fu.Z >= lu.lo.Z + Wu then
            if fu.Z <= lu.hi.Z - Wu then
            return lu;
          end;
        end;
      end;
    end;
  end;
end;
  local function fu(Wu) local lu, Gu, Vu = ipairs, I[118](g:GetPlayers()), 1 / 0;
    for Ku, hu in lu(I:Vy(Gu)) do
    Ku = D[1];
    local wu, yu = hu ~= Ku and hu.Character and hu.Character:FindFirstChild("HumanoidRootPart"), hu.Character and hu.Character:FindFirstChildOfClass("Humanoid");
    Vu = if wu then
      if yu then
        if yu.Health > 0 then
        math.min(Vu,(wu.Position - Wu).Magnitude)
        else
        Vu
        else
        Vu
        else
        Vu;
      end;
      Gu = D[54];
      local Ku, hu = Gu("Areas", "GuardAreas"), ipairs;
      lu = Ku and Ku:GetChildren() or { };
        for wu, wu in hu(lu) do
        Gu = wu:FindFirstChild("Guard") and wu.Guard:FindFirstChild("HumanoidRootPart", true);
          if Gu then
          Ku, wu = nil;
          Ku, wu, Vu = D[28], D[25], math.min(Vu, D[28](Gu.Position.X - Wu.X, 0, Gu.Position.Z - Wu.Z).Magnitude * D[25].capAway / 32);
          else
        end;
      end;
      return Vu;
    end;
      local function Wu(lu) local Gu, Vu, Ku, hu = ipairs, I[118](pu()), 1 / 0;
      local pu, wu = - 1;
        for yu, iu in Gu(I:Vy(Vu)) do
        local Gu, Vu =(iu.lo.Z + iu.hi.Z) / 2,(iu.hi.Z - iu.lo.Z) / 2;
        local ku, Cu, vu = math.min(40, math.max(0, Vu - 14)), iu.lo.X + 14, iu.hi.X - 14;
          for Nu = Cu, vu, 50 do
          Vu, yu = ipairs, { Gu - ku, Gu, Gu + ku };
            for Gu, ku in Vu(yu) do
            Gu = D[28];
            local Vu, Vu = D[25], Gu(Nu, iu.y + D[25].capH, ku);
            local Gu, yu, iu = fu(Vu),(Vu - lu).Magnitude, D[25];
              if Gu >= iu.capAway + 10 then
                if yu < Ku then
                Ku, hu = yu, Vu;
                else
              end;
              else
            end;
              if Gu > pu then
              pu, wu = Gu, Vu;
              else
                if Gu == pu then
                  if wu then
                    if yu <(wu - lu).Magnitude then
                    pu, wu = Gu, Vu;
                    else
                  end;
                  else
                end;
                else
              end;
            end;
          end;
        end;
      end;
      return hu or wu;
    end;
    local pu;
    local lu, Gu, Vu = 0, "", D[39];
    Su = Vu:FindFirstChild("RE/EggCapture/StandingsRefreshed");
      if Su then
        d(Su.OnClientEvent, function(Vu) local Ku = type(Vu) == "table" and(Vu.Entries or Vu.Standings or Vu);
          if type(Ku) ~= "table" then
          return;
        end;
        Gu = "";
        Vu = ipairs;
          for hu, wu in Vu(Ku) do
            if type(wu) == "table" then
            local Vu = D[1];
              if tonumber(wu.UserId) == Vu.UserId then
              Gu =("  %.1fs  #%d"):format(tonumber(wu.Seconds) or 0, tonumber(wu.Rank) or hu);
              break;
            end;
          end;
        end;
      end);
    end;
      zu.on = function() local Vu = D[25];
      return Vu.capture and ju() ~= nil;
    end;
      zu.want = function() local Vu = ju();
      return Vu and K(Vu) and Vu;
    end;
      zu.run = function(zu, Vu) if not(D[13](Vu)) then
      return;
    end;
    local Ku = D[20];
    Ku.ready(Vu, 3);
    local hu, wu = 0.016666666666666666, 0;
      while Vu() do
      local yu, iu = K(zu), D[15];
      Ku = iu();
        if yu then
          if not Ku then
          break;
        end;
        else
        break;
      end;
      local ku, Cu = o(yu), D[20];
      Cu.godHunt = false;
        if x(zu, yu) then
        Cu = pu;
        local vu, Nu = not Cu;
          if Cu then
          iu = os.clock() >= lu;
            if iu then
            local Cu = Tu(pu, 13);
            local qu = not Cu;
              if Cu then
              local Cu;
              Cu, Nu = D[25], fu(pu) < D[25].capAway;
              else
              Nu = qu;
            end;
            else
            Nu = iu;
          end;
          else
          Nu = vu;
        end;
          if Nu then
          pu = Wu(Ku.Position);
        end;
        lu = os.clock() + 0.25;
        local fu, Wu, lu = Tu(Ku.Position), pu;
          if Wu then
          lu = Wu;
          else
          vu, Nu = D[28];
          Nu, lu = D[25], vu(Ku.Position.X,(fu and fu.y or Ku.Position.Y) + D[25].capH, Ku.Position.Z);
        end;
        R(lu, 220, hu);
        Du("Holding the event egg" .. Gu);
        else
          if ku then
          pu = nil;
          local fu = g:GetPlayerByUserId(ku);
          local Wu;
            if fu then
            local lu = D[25];
            Wu = lu.capTake;
            else
            Wu = fu;
          end;
          local lu;
            if Wu then
            local Gu = D[20];
            lu = Gu.bat();
            else
            lu = Wu;
          end;
          Wu = nil;
            if lu then
            local Gu = D[20];
            Wu = Gu.chase(fu, true);
            else
            Wu = lu;
          end;
            if Wu then
            lu = D[20];
            lu.godHunt = true;
            Du("Taking the event egg from " .. fu.DisplayName);
            else
            local Wu = U(zu, yu);
              if Wu then
                if Tu(Wu) then
                local lu = D[28];
                R(Wu + lu(0, 25, 0), 400, hu);
              end;
            end;
            local Wu, lu = fu and fu.DisplayName or "Someone", D[25];
            local fu, Gu = lu.capTake;
              if fu then
              lu = D[20];
              Gu = not lu.bat();
              else
              Gu = fu;
            end;
            Du(Wu .. " has the event egg" ..(Gu and ", get a bat to take it" or ""));
          end;
          else
            if yu.State == "Carried" then
            Du("Someone has the event egg");
            else
            local fu = U(zu, yu);
              if not(fu) then
              break;
            end;
            local Wu = D[28];
            local lu, Gu = Wu(fu.X - Ku.Position.X, 0, fu.Z - Ku.Position.Z).Magnitude, D[16];
            Wu = Gu(Ku.Position);
            Gu = nil;
              if Wu then
              local yu = D[16];
              Gu = not yu(fu);
              else
              Gu = Wu;
            end;
            Wu = nil;
              if Gu then
              local yu = D[22];
              local iu = yu("Wall", "IsSealed");
                if iu then
                Wu = iu;
                else
                yu = D[22];
                Wu = yu("Cycle", "IsNightPhase", V());
              end;
              else
              Wu = Gu;
            end;
              if Wu then
              Du("Field wall is up, waiting to go out");
              else
                if lu > 220 and os.clock() >= wu then
                Du("Ragdoll jump to the event egg");
                wu = os.clock() + 4;
                  if mu(function() local Wu = U(zu, K(zu));
                  local U;
                    if Wu then
                    local yu = D[28];
                    U = Wu + yu(0, 3, 0);
                    else
                    U = Wu;
                  end;
                  return U;
                  end, Vu) then
                  wu = os.clock() + 2;
                  Du("Landed, grabbing the event egg");
                  local U = os.clock() + 8;
                    while os.clock() < U and(Vu()) do
                    local U = K(zu);
                      if U then
                        if x(zu, U) then
                        break;
                        elseif o(U) then
                        break;
                      end;
                      else
                      break;
                    end;
                    N(zu, Vu);
                  end;
                  else
                end;
                else
                  if Gu then
                  Du("Leaving the base for the event egg");
                  local o, U = D[53], D[28];
                    o(fu + U(0, 2.5, 0), function() return Vu() and not x(zu, K(zu));
                  end, 400);
                  elseif lu <= 220 then
                  Du("Grabbing the event egg");
                  N(zu, Vu);
                  else
                  local N = D[28];
                  R(fu + N(0, 2.5, 0), 400, hu);
                  Du(("Going for the event egg  %d studs"):format(lu));
                end;
              end;
            end;
          end;
        end;
      end;
      ku = nil;
      ku, hu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
    end;
    local N = D[20];
    pu = nil;
    N.godHunt = false;
    N = D[15];
    Ku = N();
    N = Ku and Tu(Ku.Position, - 4);
      if N and Ku.Position.Y > N.y + 8 then
      local o = D[28];
      local U, x = o(Ku.Position.X, N.y + 3.5, Ku.Position.Z), os.clock() + 1.5;
        while true do
        local zu, Tu = os.clock() < x;
          if zu then
          o = D[15];
          Tu =(o());
          else
          Tu = zu;
        end;
        zu = nil;
          if Tu then
          local o = D[15];
          zu =(o().Position - U).Magnitude > 1;
          else
          zu = Tu;
        end;
          if not zu then
          break;
        end;
        R(U, 160, hu);
        zu = nil;
        zu, hu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
      end;
    end;
    Ku = D[8];
    N = Ku();
      if N then
      N.PlatformStand = false;
    end;
  end;
  local N = Lu({ name = "CaptureInfo", gap = 1 });
    N.on = function() return au("Admin Abuse");
  end;
    N.fn = function() local N, o = ju() or workspace:GetAttribute("Event_CaptureTheEgg") or workspace:GetAttribute("Event_CaptureTheEggGameplay"), D[25];
      if o.capture then
        if N then
          if D[4] then
            if D[4].name ~= "Capture" then
              if ju() then
              Du("Waiting for " .. D[4].name .. " to finish");
              elseif not D[4] then
              Du("Looking for the event egg");
            end;
            elseif not D[4] then
            Du("Looking for the event egg");
          end;
          elseif not D[4] then
          Du("Looking for the event egg");
        end;
        else
        Du("Waiting for Capture The Egg");
      end;
      else
      Du("Off");
    end;
  end;
  Su = Xu["Minigame Eggs"];
    local function N(o) local U = D[20];
    U.mgSt = o;
  end;
  P(Su, "Auto Steal Minigame Egg", "minigame", true, nil, "Red Light Green Light, T-Rex Run");
  local o = { { "RedLightGreenLight", "RLGL" }, { "TrexRun", "TrexRun" } };
  local U, x, R = Lu({ name = "Minigame", gap = 0.5 }), false, 0;
    local function ju() local Du = D[20];
      if Du.mgUid then
      local zu, zu, zu = D[20], D[20], table.find(D[20].pick, D[20].mgUid);
        if zu then
        table.remove(D[20].pick, zu);
      end;
      zu = D[20];
      zu.mgUid = nil;
    end;
      if x then
      Du = D[21];
        if not(Du()) then
        local Du = D[20];
          if Du.autoSteal then
          x = false;
            O("mgSteal", function() local Du = D[20];
            Du.autoSteal:Set(false);
          end);
        end;
      end;
    end;
  end;
    U.on = function() local Du = D[25];
    local zu, Su = Du.minigame;
      if zu then
      Su = zu;
      else
      Du = D[20];
      Su = Du.mgUid ~= nil;
    end;
    return Su;
  end;
    U.fn = function() local U;
      for Du, Du in ipairs(o) do
        if workspace:GetAttribute("Event_" .. Du[1]) == true or typeof(workspace:GetAttribute(Du[2] .. "_EggPosition")) == "Vector3" then
        U = Du[2];
        break;
      end;
    end;
    local o = D[25];
      if not(o.minigame and U) then
      ju();
      local Du = D[25];
      return N(Du.minigame and "Waiting for Red Light Green Light or T-Rex Run" or "Off");
    end;
    local Du, zu, Su = workspace:GetAttribute(U .. "_CarrierUserId"), workspace:GetAttribute(U .. "_EggPosition"), D[1];
      if Du == Su.UserId then
      return N("Carrying the egg home");
    end;
      if type(Du) == "number" then
        if Du > 0 then
        Su = D[20];
        Su.mgUid = nil;
        return N("Another player has the egg");
      end;
    end;
      if typeof(zu) ~= "Vector3" then
      ju();
      return N("Waiting for the egg to land");
    end;
    o, Su = pairs, D[18];
    local Tu, fu, pu = I[118](Su()), 40;
      for Wu, lu in o(I:Vy(Tu)) do
      Wu = type(lu) == "table" and lu.State ~= "Carried" and lu.State ~= "Claimed" and(lu.BottomCFrame or lu.BoundsCFrame);
      Su, Du = typeof(Wu) == "CFrame";
        if Su then
        local Gu = D[28];
        Du = Gu(Wu.Position.X - zu.X, 0, Wu.Position.Z - zu.Z).Magnitude;
        else
        Du = Su;
      end;
        if Du then
          if Du < fu then
          Wu = lu.Uid;
          fu, pu = Du, Wu;
          else
        end;
        else
      end;
    end;
      if not(pu) then
      ju();
      return N("Egg landed, looking for it");
    end;
    Tu = D[20];
      if Tu.atSafe then
      Du = D[20];
        if Du.atSafe(K(pu)) then
        ju();
        return N("The egg is at the safe zone");
      end;
    end;
    Su = D[20];
      if pu ~= Su.mgUid or os.clock() - R > 2 then
      Du, zu = D[20], os.clock();
      Du.mgUid = pu;
      R = zu;
      Tu, o = D[20], table.find(D[20].pick, pu);
        if o ~= 1 then
          if o then
          table.remove(D[20].pick, o);
        end;
        table.insert(D[20].pick, 1, pu);
        local K = D[20];
        K.rank.Steal = 0;
        K = D[20];
        K.order();
      end;
        if D[4] then
          if D[4].name == "Steal" then
          local K = D[20];
            if K.curUid ~= pu then
            local K = D[21];
              if not(K()) then
              uu(D[4]);
            end;
          end;
        end;
      end;
      local K = D[25];
        if not(K.steal) then
        local K = D[20];
          if K.autoSteal then
          x = true;
            O("mgSteal", function() local K = D[20];
            K.autoSteal:Set(true);
          end);
        end;
      end;
    end;
    N("Going for the " ..(U == "RLGL" and "Red Light Green Light" or "T-Rex Run") .. " egg");
  end;
  local K = D[20];
    K.greenLight = function(K, N) local o = os.clock() + 20;
      while true do
      local U = D[20];
        if not(K == U.mgUid and workspace:GetAttribute("Event_RedLightGreenLight") == true and workspace:GetAttribute("RLGL_Light") ~= "Green" and os.clock() < o and(N())) then
        break;
      end;
      U = D[11];
      U("Waiting for the green light");
      U = D[23];
      U();
    end;
  end;
end)
