-- hub step 20  31_bloom#1  (e107_91.lua line 11012, 27101 chars)
S("31_bloom#1", function() local o, U = { Radiant = "Golden", Amethyst = "Purple", Sapphire = "Blue", Emerald = "Green" }, { Green = 1, Blue = 2, Purple = 3, Golden = 4 };
    local x = Lu({ name = "Bloom", mover = true, gap = 1, pri = 5, soft = true });
    local R, ju, Du = Xu["Butterfly Bloom"], { { "Green", "rbxassetid://107744695034799", "#5BE873" }, { "Blue", "rbxassetid://89995151383384", "#5FA2FF" }, { "Purple", "rbxassetid://121235713836098", "#C27BFF" }, { "Golden", "rbxassetid://98126365702697", "#FFD452" }, { "Essence", "rbxassetid://114750647204247", "#6FF0FF" } }, { texts = { }, shown = { } };
      R:Surface({ Name = "Butterflies", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 3.3, MaxLines = 3.3, AutoHeight = true, BackgroundTransparency = 0.35, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.7 }, Build = function(zu) Du.st = zu:Text({ X = 0.7, Y = 0.15, Width = 1, Height = 1.1, Scale = 1, Wrap = false, Text = "Off", Color = "#FFFFFF", TextStrokeTransparency = 0.6 });
      local Su, Tu = { }, 24;
        for fu, pu in ipairs(ju) do
        local Wu = 0.7 +(fu - 1) * 4.7;
        Su[fu] = zu:Image({ X = Wu, Y = 1.35, Width = 1.85, Height = 1.85, Image = pu[2], BackgroundTransparency = 1 });
        Du.texts[pu[1]] = zu:Text({ X = Wu + 2.05, Y = 1.6, Width = 3, Height = 1.35, Scale = 1.2, Wrap = false, Text = "0", Color = pu[3], TextStrokeTransparency = 0.6 });
      end;
      zu:SetContentLines(3.3);
        function Du.lay() local fu, pu = { }, 0;
          for Wu, lu in ipairs(ju) do
          fu[Wu] = 2.05 + #(Du.shown[lu[1]] or "0") * 0.62;
          pu += fu[Wu];
        end;
        local Wu, lu = math.max(0.5,(Tu - 1.4 - pu) /(#ju - 1)), 0.7;
          for pu, Gu in ipairs(ju) do
          Su[pu].Set({ X = lu });
          local ju, Su = Du.texts, Gu[1];
          local Gu, Vu = ju[Su].Set, { X = lu + 2.05 };
          Vu.Width = fu[pu] - 2.05 + 0.3;
          Gu(Vu);
          lu += fu[pu] + Wu;
        end;
      end;
      local ju;
        zu:OnResize(function(zu, zu, Su) if zu ~= ju then
        ju = zu;
        Tu = zu / math.max(Su, 1);
        Du.lay();
      end;
    end);
  end
  });
    local ju = P(R, "Auto Butterfly Bloom", "bloom", false, function(zu) if not(zu) then
    uu(x);
  end;
end);
F(R, "Catch Mode", "bfMode", { "Stand", "Chase", "Circle", "Patrol" }, "Stand", nil, false, nil, ju);
F(R, "Catch Priority", "bfPri", { "Rarest", "Nearest" }, "Rarest", nil, false, "Only for Chase mode", ju);
local zu = { Golden = true, Purple = true, Blue = true, Green = true };
  local Su, Tu = b({ "Radiant Butterfly", "Amethyst Butterfly", "Sapphire Butterfly", "Emerald Butterfly" }, function(fu) return s[o[fu:match("^(%a+)")]];
end);
  Tu(R:Dropdown("Catch Butterflies", Su, { "Radiant Butterfly", "Amethyst Butterfly", "Sapphire Butterfly", "Emerald Butterfly" }, function(fu) zu = { };
    for pu, Wu in ipairs(fu) do
    pu = o[Wu:match("^(%a+)")];
      if pu then
      zu[pu] = true;
    end;
  end;
end, true, "Only for Chase mode", ju));
r(R, "Tween Speed  ", "bfSpeed", 100, 600, 320, "studs/s", 10, nil, nil, ju);
local fu, pu, Wu = { }, ipairs, { "Spawned", "Escaped" };
  for lu, lu in pu(Wu) do
  Su = D[39];
  ju = Su:FindFirstChild("RE/Butterflies/" .. lu);
    if ju then
      d(ju.OnClientEvent, function(Su, lu) local Gu = type(Su) == "table" and Su or type(lu) == "table" and lu;
        if Gu then
          if Gu.Id then
          fu[Gu.Id] = Gu;
        end;
      end;
    end);
  end;
end;
ju = D[39];
R = ju:FindFirstChild("RE/Butterflies/Removed");
  if R then
    d(R.OnClientEvent, function(ju) fu[ju] = nil;
  end);
end;
local ju, Su = 14, 0;
  pcall(function() ju = tonumber(require(X.Shared.Flags.ButterflyFlags).NetReach:Get()) or ju;
end);
  local function lu() local Gu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt"));
  return workspace:GetAttribute("Event_ButterflyBloom") == true and(if Gu then
  V() < Gu
  else
  not Gu);
end;
  local function Gu() local Vu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt"));
  return math.min(Vu and Vu - V() or 1 / 0, H());
end;
  local function Vu() local Ku = D[15];
  local hu, wu, yu = Ku(), Gu() > 25;
    if wu then
    yu = wu;
    else
      if hu then
      Ku = nil;
      Ku, yu = D[28],(hu.Position - D[28](7240, 74, - 364)).Magnitude < 300;
      else
      yu = hu;
    end;
  end;
  return yu;
end;
  local function Ku() local hu = D[54];
  return hu("Areas", "ButterflyBloom", "Bounds");
end;
  local function hu() local wu = D[67];
  local yu = wu();
  return yu and type(yu.Butterflies) == "table" and yu.Butterflies or { };
end;
  local function wu() local yu, iu = hu().NetClaimed == true;
    if yu then
    iu = yu;
    else
    local yu = D[1];
    iu = yu:GetAttribute("EnchantedTreeUnlocked") == true;
  end;
  return iu;
end;
local yu = D[20];
  yu.bloomWants = function() local yu = D[25];
  return yu.bloom and lu() and Vu() and wu();
end;
  local function yu(iu) local ku = D[20];
  ku.bfSay = iu;
end;
  local function iu(ku) return ku:GetAttribute("ButterflyNet") == true or ku:GetAttribute("ItemType") == "ButterflyNet" or ku.Name == "Butterfly Net";
end;
local ku = RaycastParams.new();
ku.FilterType = Enum.RaycastFilterType.Exclude;
  local function Cu(vu) local Nu, qu = { }, D[1];
  I:ly(Nu, 0, qu.Character, workspace:FindFirstChild("ButterflyBloomSwarm"));
  ku.FilterDescendantsInstances = Nu;
  local tu, tu, tu, Yu = D[28], D[28], workspace:Raycast(vu + D[28](0, 25, 0), D[28](0, - 120, 0), ku), D[8];
  qu = Yu();
  Yu = nil;
    if tu then
    Nu = D[28];
    Yu = Nu(vu.X, tu.Position.Y +(qu and qu.HipHeight or 2) + 1, vu.Z);
    else
    Yu = tu;
  end;
  return Yu or vu;
end;
  local function ku(vu) local Nu = D[54];
  local qu = Nu("Machines", "ButterflyStation", vu);
  vu = qu and(qu:FindFirstChild("Anchor") or qu);
  return vu and(vu:IsA("BasePart") and vu.Position or vu:IsA("Model") and vu:GetPivot().Position);
end;
  local function vu(Nu, qu) local tu, tu = D[1], D[1];
  pcall(D[1].RequestStreamAroundAsync, D[1], Nu);
  local tu, Yu, cu = D[26], D[27], D[28];
  tu(Yu(Nu + cu(0, 3, 4)));
  cu = os.clock() + 0.6;
    while os.clock() < cu and(qu()) do
    local qu, tu, Yu = D[26], D[27], D[28];
    qu(tu(Nu + Yu(0, 3, 4)));
    tu = D[23];
    tu();
  end;
end;
  local function Nu(qu) local tu = D[20];
    if tu.hideTread then
    local Yu = D[20];
    Yu.hideTread(20);
  end;
    if D[13](qu) then
    tu = D[14];
      if not(tu(qu)) then
      return false;
    end;
    else
    return false;
  end;
  tu = D[15];
  local Yu, cu = tu(), D[47];
  local nu, nu = D[28], cu() + D[28](0, 3, 0);
    if Yu then
    cu = D[16];
      if cu(Yu.Position) then
        if(Yu.Position - nu).Magnitude > 6 then
        tu = D[53];
        return tu(nu, qu, 250);
      end;
    end;
  end;
  return true;
end;
  local function qu(tu, Yu) local cu = D[1];
  local nu = cu.Character;
    local function su() local Eu = Yu();
    local Yu;
      if Eu then
      local ou = D[1];
      Yu = ou.Character == nu;
      else
      Yu = Eu;
    end;
    return Yu;
  end;
  cu = D[15];
  local Yu = cu();
    if Yu then
    cu = D[16];
      if cu(Yu.Position) then
        if not(Nu(su)) then
        return false;
      end;
    end;
  end;
  Yu = D[20];
  return Yu.reach(tu, su);
end;
  local function tu(Yu) local cu = ku("NetStand");
    if cu then
    local nu = D[20];
      if not(nu.enterTree(Yu)) then
      return false;
    end;
    else
    return false;
  end;
  local nu = false;
    for su = 1, 5, 1 do
      if not(Yu()) then
      break;
    end;
    vu(cu, Yu);
    su = D[9];
    local cu, Eu = su("RF/Butterflies/AskClaimNet");
    nu = cu and Eu == true;
      if nu then
      break;
    end;
    task.wait(0.8);
  end;
  Yu = D[20];
  Yu.leaveTree();
  return nu or hu().NetClaimed == true;
end;
local Yu;
  pcall(function() Yu = require(X.Controllers.Game.AdminAbuseClientController.Events.ButterflyBloom.Swarm);
end);
  local function cu(nu, su) local Eu, ou;
  local Qu = D[34];
  local Uu, Au, Hu = Qu.Cat, V(), { };
    local function xu(Ru, Mu, Ou) if typeof(Ou) ~= "Vector3" then
    return;
    else
    local Bu = zu;
      if not(Bu[Mu.Tier]) then
      return;
    end;
  end;
  local zu, zu, zu = D[25], D[25],(Ou - nu).Magnitude / D[25].bfSpeed -(D[25].bfPri ~= "Nearest" and(U[Mu.Tier] or 0) * 1000 or 0) -(Ru == su and 1 or 0);
  if if Eu then
  zu < ou
  else
    not Eu then
    Eu, ou = { id = Ru, p = Ou, f = Mu }, zu;
  end;
end;
  if Yu then
    if Yu.Each then
      pcall(function() local U = Yu;
        for zu, Yu in U.Each() do
        local U, nu = type(Yu) == "table" and Yu.Flight, type(Yu) == "table" and Yu.Body;
          if type(U) == "table" then
            if typeof(nu) == "Instance" then
            Yu = U.Id or zu;
            Hu[Yu] = true;
            xu(Yu, U, nu:IsA("BasePart") and nu.Position or nu:IsA("Model") and nu:GetPivot().Position);
          end;
        end;
      end;
    end);
  end;
end;
  if Uu and not next(Hu) then
    for U, zu in next, fu, nil do
      if not(Hu[U]) then
      local fu, Yu = pcall(Uu.PositionAt, zu, Au);
        if fu then
        xu(U, zu, Yu);
      end;
    end;
  end;
end;
  if Eu then
  local U, zu = pcall(Uu and Uu.VelocityAt, Eu.f, Au);
  local fu, Yu = U and typeof(zu) == "Vector3";
    if fu then
    Qu = D[28];
    Yu = Qu(zu.X, 0, zu.Z);
    else
    Yu = fu;
  end;
  U = nil;
    if Yu then
    U = Yu;
    else
    fu = D[33];
    U = fu;
  end;
  Eu.v = U;
end;
return Eu;
end;
  x.want = function() if not(lu()) then
  return yu("Waiting for the next Butterfly Bloom");
end;
  if not(wu()) then
  return yu("Needs the Enchanted Tree for the net, finish the wisp quest");
end;
  if H() <= 0 then
  return yu("Night, waiting");
end;
  if not(Vu()) then
  local U = I[118](math.max(Gu(), 0));
  return yu(("Bloom ends in %ds, not worth the trip"):format(I:Vy(U)));
end;
return Ku() or true;
end;
  x.run = function(U, zu) local fu = D[20];
    if not(fu.needBody()) then
    local Gu = D[20];
      if Gu.hideTread then
      local Gu = D[20];
      Gu.hideTread(20);
    end;
    return;
  end;
  fu = D[8];
  local Gu = fu();
    if not(hu().NetClaimed) then
    yu("Claiming the butterfly net");
      if D[13](zu) then
        if not(tu(zu)) then
        return yu("Could not claim the net");
      end;
      else
      return yu("Could not claim the net");
    end;
  end;
  local Vu, Ku = typeof(U) == "Instance" and U.Position;
    if Vu then
    Ku = Vu;
    else
    U = D[28];
    Ku =(U(7240, 74, - 364));
  end;
  Vu = D[15];
  local wu = Vu();
  local tu;
    if wu and(wu.Position - Ku).Magnitude > 300 then
      if os.clock() < Su then
      return yu("Ragdoll TP did not land, trying again soon");
    end;
    pcall(Gu.UnequipTools, Gu);
      if not(Nu(zu)) then
      return yu("Stuck on treadmill");
    end;
    Vu = D[15];
    wu = Vu();
      if wu then
      U = D[16];
        if U(wu.Position) then
        fu = D[17];
          if not(fu(zu, "Butterfly bloom")) then
          return;
        end;
      end;
    end;
      if not(Nu(zu)) then
      return yu("Stuck on treadmill");
    end;
    local Yu = D[28];
    local nu, su = Cu(Ku + Yu(0, 0, 6)), D[1];
    local Eu = su.Character;
      local function ou() local Qu = zu();
      local Uu;
        if Qu then
        local Au = D[1];
        Uu = Au.Character == Eu;
        else
        Uu = Qu;
      end;
      return Uu;
    end;
    Yu = false;
      for Qu = 1, 2, 1 do
      yu(("Ragdoll TP to the bloom (try %d/2)"):format(Qu));
        Yu = mu(function() return nu;
      end, ou);
        if Yu then
        break;
        elseif not(ou()) then
        break;
      end;
      task.wait(0.5);
    end;
    su = D[1];
      if su.Character ~= Eu then
      return yu("Reset, going back to the safe zone");
    end;
    Yu = Yu or(if zu() then
      if qu({ Pos = nu, Name = "the bloom" }, zu) then
      true
      else
      Yu
      else
      Yu);
      ou = D[1];
        if ou.Character ~= Eu then
        return yu("Reset, going back to the safe zone");
      end;
        if not Yu then
        Su = os.clock() + 10;
        return yu("Ragdoll TP did not land, trying again soon");
      end;
      tu = wu;
      else
      tu = wu;
    end;
    local Su, wu, Yu, nu = os.clock(), os.clock(), 0, D[61];
      local su, Eu = d(nu.Stepped, function() local ou = D[25];
        if ou.bfMode ~= "Stand" then
        return;
        elseif os.clock() - Yu < 0.5 then
        return;
      end;
      Yu = os.clock();
      local Yu, ou = ipairs, I[118](g:GetPlayers());
        for Qu, Uu in Yu(I:Vy(ou)) do
        Qu = D[1];
          for Yu, Yu in ipairs(Uu ~= Qu and Uu.Character and Uu.Character:GetChildren() or { }) do
            if Yu:IsA("BasePart") then
              if Yu.CanCollide then
              Yu.CanCollide = false;
            end;
          end;
        end;
      end;
    end), math.huge;
    local Yu = os.clock();
      local function ou(Qu) if Qu.Magnitude < Eu - 2 or Qu.Magnitude < 8 then
      local Uu, Au, Hu = Qu.Magnitude, os;
      Hu, Eu = Au.clock(), Uu;
      Yu = Hu;
      return;
    end;
      if os.clock() - Yu > 1.5 then
      Eu = 1 / 0;
      local Yu, Eu = D[26], D[27];
      Yu(Eu(tu.Position + Qu.Unit * math.min(30, Qu.Magnitude) + D[28](0, 6, 0)));
    end;
  end;
  Vu, fu = 0;
  local Yu, Eu, Qu = 0;
  U, nu = 0;
    while zu() and(lu()) and H() > 0 do
    local Uu = D[15];
    tu = Uu();
    Uu = D[8];
    Gu = Uu();
      if tu and Gu then
        if(tu.Position - Ku).Magnitude > 600 then
        break;
      end;
      else
      break;
    end;
      if tu.Anchored then
        if not(D[13](zu)) then
        break;
      end;
    end;
      if os.clock() >= Vu or not(fu and fu.Parent) then
      Vu, fu = os.clock() + 0.5,(L(iu));
      else
    end;
      if fu then
      Uu = D[1];
        if fu.Parent ~= Uu.Character then
        pcall(Gu.EquipTool, Gu, fu);
      end;
    end;
    Uu = D[25];
    local zu, fu = Uu.bfMode == "Chase";
      if zu then
      fu = zu;
      else
      Uu = D[25];
      fu = Uu.bfMode == "Stick";
    end;
      if fu or os.clock() >= Yu then
      Yu, Qu = os.clock() + 0.1, cu(tu.Position, Eu);
      else
    end;
    Eu = Qu and Qu.id;
    zu = D[25];
    fu, Uu = zu.bfMode == "Stick" and "Chase";
      if fu then
      Uu = fu;
      else
      zu = D[25];
      Uu = zu.bfMode;
    end;
      if os.clock() >= U then
      U = os.clock() + 0.5;
      yu(Uu == "Chase" and "Chasing butterflies" or "Catching butterflies");
      else
    end;
      if Uu == "Chase" then
      Gu.PlatformStand = false;
      zu, fu = Qu and Qu.p;
        if zu then
        fu = zu;
        else
        local Vu = D[28];
        fu = Cu(Ku + Vu(0, 0, 6));
      end;
      local Vu = D[28];
      local yu, iu = Vu(fu.X - tu.Position.X, 0, fu.Z - tu.Position.Z), tu.AssemblyLinearVelocity;
        if nu then
        else
        Vu = D[20];
        local Yu, cu = Vu.normalWalk;
          if Yu then
          local Eu = D[20];
          cu = Eu.normalWalk(Gu);
          else
          cu = Yu;
        end;
        nu = cu or math.max(Gu.WalkSpeed, 16);
      end;
        if Qu and yu.Magnitude <= 40 then
        Vu = D[28];
        local Yu, cu, Eu = Vu(fu.X, math.max(Cu(fu).Y, fu.Y - ju + 4), fu.Z), Qu.v.Magnitude > 1 and Qu.v.Unit or yu.Magnitude > 0.5 and yu.Unit;
          if cu then
          Eu = cu;
          else
          local ju = D[28];
          Eu = ju(tu.CFrame.LookVector.X, 0, tu.CFrame.LookVector.Z);
        end;
        local ju, cu = D[26], D[27];
        ju(cu(Yu, Yu + Eu));
        tu.AssemblyLinearVelocity = Qu.v;
        Gu.WalkSpeed = math.max(Qu.v.Magnitude, 16);
        Gu:MoveTo(Yu + Qu.v);
        wu = os.clock();
        else
          if yu.Magnitude > 2 then
          local ju, ju = D[25], math.clamp(yu.Magnitude * 8, 16, D[25].bfSpeed);
          Gu.WalkSpeed = ju;
          Gu:MoveTo(tu.Position + yu);
          local Yu;
          Yu, tu.AssemblyLinearVelocity = D[28], yu.Unit * ju + D[28](0, iu.Y, 0);
          Yu = D[28];
          wu = if Yu(iu.X, 0, iu.Z).Magnitude > ju * 0.3 then
          os.clock()
          else
          wu;
          else
          Gu:MoveTo(tu.Position);
          wu = os.clock();
        end;
      end;
        if os.clock() - wu > 0.5 then
        wu = os.clock();
        Gu.Jump = true;
        else
      end;
      ou(yu);
      Vu = D[23];
      Vu();
      continue;
    end;
    Gu.PlatformStand = true;
    zu = D[28];
    local ju, Vu = Cu(Ku + zu(0, 0, 6)), os.clock() - Su;
      if Uu == "Patrol" then
      fu, zu = D[28];
      zu, ju = D[25], Cu(Ku + fu(math.sin(Vu * D[25].bfSpeed / 180) * 170, 0, 0));
      else
        if Uu == "Circle" then
        local Su, wu, yu = D[28];
        wu, yu, ju = D[25], D[25], Cu(Ku + Su(math.cos(Vu * D[25].bfSpeed / 25 / 4) * 25, 0, math.sin(Vu * D[25].bfSpeed / 25 / 4) * 25));
        else
      end;
    end;
    Vu = ju - tu.Position;
      if Uu == "Stand" then
      ou(Vu);
    end;
      if Vu.Magnitude > 8 then
      Uu = nil;
      Uu, tu.AssemblyLinearVelocity = D[25], Vu.Unit * math.min(D[25].bfSpeed, Vu.Magnitude / 0.05);
      else
      zu, fu = D[26], D[27];
      zu(fu(ju));
    end;
    zu = D[23];
    zu();
  end;
  su:Disconnect();
    if Gu then
    Gu.PlatformStand = false;
    U = D[33];
    Gu:Move(U);
      if nu then
      Gu.WalkSpeed = nu;
    end;
  end;
end;
  x.on = function() local U = D[25];
  return U.bloom;
end;
  x.ready = function() local U = D[20];
  return U.bloomWants() and H() > 0;
end;
local U = Lu({ name = "BloomInfo", gap = 1 });
  U.on = function() return au("Event");
end;
  U.fn = function() local U = hu();
  local ju, zu = U.Counts or { }, D[20];
  local Su = zu.bfRec or { };
    local function fu(Gu) Gu = math.max(0, math.floor(Gu + 0.5));
    return("%d:%02d"):format(Gu // 60, Gu % 60);
  end;
  local Gu, Vu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt")), V();
  local Ku, wu = workspace:GetAttribute("Event_ButterflyBloom") == true and(Gu and "Butterfly Bloom live, " .. fu(Gu - Vu) .. " left" or "Butterfly Bloom live") or "Waiting for Butterfly Bloom", D[25];
  Gu = wu.bloom;
  fu, Vu = if Gu then
  not Gu
  else
  "Off  |  " .. Ku;
    if fu then
    Vu = fu;
    else
    Gu, zu = D[4] == x;
      if Gu then
      wu = D[20];
      zu = wu.bfSay;
      else
      zu = Gu;
    end;
      if zu then
      local x = D[20];
      Vu = x.bfSay .. "  |  " .. Ku;
      else
      Vu = zu;
    end;
  end;
  local x, zu = Vu or Ku, { };
  zu.Green = ju.Green;
  zu.Blue = ju.Blue;
  zu.Purple = ju.Purple;
  zu.Golden = ju.Golden;
  zu.Essence = U.Essence;
    O("bst", function() if not(Du.st) then
    return;
  end;
  Du.st.Set({ Text = x });
  local U;
    for x, ju in next, Du.texts, nil do
    local fu = Su[x] and("%d/%d"):format(zu[x] or 0, Su[x]) or tostring(zu[x] or 0);
      if Du.shown[x] ~= fu then
      Du.shown[x] = fu;
      ju.Set({ Text = fu });
      U = true;
      else
    end;
  end;
    if U then
    Du.lay();
  end;
end);
end;
local U, x, ju = Xu["Butterfly Bloom"], false, false;
  local function Du() local zu, Su = D[25], D[25];
  zu.bfTrade, Su.bfSmart = x and not ju, x and ju;
  Z();
end;
  local zu, Su = U:Toggle("Auto Trade Up", false, function(fu) x = fu;
  Du();
end), { };
  R, pu = { "Emerald To Sapphire", "Sapphire To Amethyst", "Amethyst To Radiant" }, function(x) Su = { };
    for fu, Gu in ipairs(x) do
    fu = Su;
    fu[#fu + 1] = o[Gu:match("^(%a+)")];
  end;
end;
U:Dropdown("Trade Up Tiers", R, { }, pu, true, nil, zu);
  U:Toggle("Smart Trade For Essence", false, function(o) ju = o;
  Du();
end, nil, zu);
P(U, "Auto Craft Essence", "bfCraft", false);
local o, U = { Green = 10, Blue = 10, Purple = 50 }, { Green = 240, Blue = 115, Purple = 40, Golden = 1 };
  pcall(function() local x, R = require(X.Shared.Flags.ButterflyFlags), { Green = "GreenToBlueCost", Blue = "BlueToPurpleCost", Purple = "PurpleToGoldenCost" };
    for ju, Du in next, R, nil do
    o[ju] = tonumber(x[Du]:Get()) or o[ju];
  end;
    for R in next, U, nil do
    U[R] = tonumber(x["Essence" .. R]:Get()) or U[R];
  end;
end);
Wu = D[20];
Wu.bfRec = U;
    local function x(R) for ju, Du in next, U, nil do
      if(R[ju] or 0) < Du then
      return false;
    end;
  end;
  return true;
end;
  local function R(ju) local Du, zu, fu, pu = ju.Green or 0, ju.Blue or 0, ju.Purple or 0, ju.Golden or 0;
    for Wu = 60, 1, - 1 do
    ju = math.max(0, Wu * U.Golden - pu);
    local pu = math.max(0, Wu * U.Purple + o.Purple * ju - fu);
    local fu = math.max(0, Wu * U.Blue + o.Blue * pu - zu);
      if Du >= Wu * U.Green + o.Green * fu then
      return { Green = fu, Blue = pu, Purple = ju };
    end;
  end;
end;
local ju = Lu({ name = "Machine", mover = true, gap = 20, pri = 6, soft = true });
  ju.on = function() local Du = D[25];
  local zu, fu = Du.bfTrade;
    if zu then
    fu = zu;
    else
    Du = D[25];
    fu = Du.bfSmart;
  end;
  zu = nil;
    if fu then
    zu = fu;
    else
    Du = D[25];
    zu = Du.bfCraft;
  end;
  return zu;
end;
  ju.want = function() if lu() then
  return;
  else
  local Du = D[1];
    if Du:GetAttribute("EnchantedTreeUnlocked") ~= true then
    return;
  end;
end;
local Du, zu = hu().Counts or { }, D[25];
  if zu.bfCraft then
    if x(Du) then
    return true;
  end;
end;
zu = D[25];
  if zu.bfSmart then
  local fu = R(Du);
  return fu and fu.Green + fu.Blue + fu.Purple > 0 or nil;
end;
local fu, pu = ipairs, Su;
  for Wu, Wu in fu(pu) do
  zu = D[25];
    if zu.bfTrade then
    local zu, zu = D[25],(Du[Wu] or 0) -(D[25].bfCraft and U[Wu] or 0);
      if zu >= o[Wu] then
      return true;
    end;
  end;
end;
end;
  local function Du(zu) local fu = D[1];
    if fu:GetAttribute("InEnchantedTree") then
    return true;
  end;
  fu = D[54];
  local pu = fu("Build", "EnchantedTreeInterior", "Markers", "EnterTrigger", "EnchantedTreeEntrance", "EnchantedTreePrompt");
  fu = pu and pu.Parent;
  local Wu = fu and(fu:IsA("Attachment") and fu.WorldPosition or fu:IsA("BasePart") and fu.Position);
    if not(Wu) then
    return false;
  end;
  fu = D[1];
  local lu = fu.Character;
    local function Gu() local Vu = zu();
    local zu;
      if Vu then
      local Ku = D[1];
      zu = Ku.Character == lu;
      else
      zu = Vu;
    end;
    return zu;
  end;
    if not(Nu(Gu)) then
    return false;
  end;
  fu = D[15];
  local zu = fu();
    if zu then
    fu = D[16];
      if fu(zu.Position) then
      local Vu = D[17];
        if not(Vu(Gu, "Enchanted Tree", 0.3)) then
        return false;
      end;
    end;
  end;
    if not(Nu(Gu)) then
    return false;
  end;
  fu = D[28];
  zu = Wu + fu(0, 0, - 12);
    for Vu = 1, 2, 1 do
    Vu = D[15];
    fu = Vu();
      if fu then
        if Gu() then
          if H() > 0 then
            if not((fu.Position - zu).Magnitude > 500) then
            break;
          end;
          else
          break;
        end;
        else
        break;
      end;
      else
      break;
    end;
    Vu = D[11];
    Vu("Ragdoll TP to the Enchanted Tree");
    Vu = D[28];
    mu(zu + Vu(0, 3, 0), Gu);
  end;
  fu = D[1];
    if fu.Character ~= lu then
    return false;
  end;
  fu = D[15];
  local lu = fu();
    if lu then
      if(lu.Position - zu).Magnitude > 60 then
        if not(qu({ Pos = zu, Name = "the tree" }, Gu)) then
        return false;
      end;
    end;
  end;
    for Vu = 1, 4, 1 do
    fu, Vu, Gu = D[26], D[27], D[28];
    fu(Vu(Wu + Gu(0, 3, - 6)));
    pcall(fireproximityprompt, pu);
    Vu = os.clock() + 4;
      while true do
      zu, lu = os.clock() < Vu;
        if zu then
        local fu = D[1];
        lu = not fu:GetAttribute("InEnchantedTree");
        else
        lu = zu;
      end;
        if not lu then
        break;
      end;
      local zu = D[23];
      zu();
    end;
    Vu = D[1];
      if Vu:GetAttribute("InEnchantedTree") then
      return true;
    end;
  end;
  return false;
end;
Tu = D[20];
Tu.enterTree = Du;
local zu = D[20];
  zu.leaveTree = function() local zu = D[54];
  local Tu = zu("Build", "EnchantedTreeInterior", "Markers", "ExitTrigger");
    if Tu then
      if Tu:IsA("BasePart") then
      zu = D[1];
        if not(zu:GetAttribute("InEnchantedTree")) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local fu, pu = D[26], D[27];
  fu(pu(Tu.Position + Tu.CFrame.LookVector *(Tu.Size.Z / 2 + 3)));
  zu = D[23];
  zu();
  pu = D[26];
  pu(Tu.CFrame);
  fu = os.clock() + 1.5;
    while true do
    zu = D[1];
      if not(zu:GetAttribute("InEnchantedTree") and os.clock() < fu) then
      break;
    end;
    pu = D[23];
    pu();
  end;
  fu = D[1];
    if fu:GetAttribute("InEnchantedTree") then
    zu = D[15];
    K(zu(), Tu);
  end;
end;
  local function K(zu, Tu, fu, ...) local pu = ku(Tu);
    if not(pu) then
    return false;
  end;
    for Tu = 1, 3, 1 do
    vu(pu, fu);
    Tu = D[9];
    local fu, pu, Wu = Tu(zu, ...);
      if fu then
        if pu ~= false then
        return true;
      end;
    end;
      if not(tostring(Wu):lower():find("closer")) then
      return false;
    end;
  end;
  return false;
end;
  ju.run = function(ju, zu) ju = D[20];
    if not(ju.needBody()) then
    return;
  end;
    if D[13](zu) then
      if not(Du(zu)) then
      ju = D[11];
      return ju("Could not enter the tree", "warn");
    end;
    else
    local Du = D[11];
    return Du("Could not enter the tree", "warn");
  end;
  ju = D[25];
  local Du, Tu = ju.bfSmart and R(hu().Counts or { }), ipairs;
  ju = Du and { "Green", "Blue", "Purple" } or { };
    for R, fu in Tu(ju) do
    R = Du[fu];
      for pu = 1, R, 1 do
      pu = D[25];
        if pu.bfSmart then
          if zu() then
            if not(K("RF/Butterflies/AskTradeUp", "ButterflyMachine", zu, fu)) then
            break;
          end;
          else
          break;
        end;
        else
        break;
      end;
      task.wait(0.15);
    end;
  end;
  ju, Du = ipairs, D[25];
  Tu = Du.bfSmart and { } or Su;
    for R, Su in ju(Tu) do
      while true do
      R = D[25];
      local ju, Tu = R.bfTrade and zu() and(hu().Counts or { })[Su];
        if ju then
        Du = nil;
        Du, Tu = D[25], hu().Counts[Su] -(D[25].bfCraft and U[Su] or 0) >= o[Su];
        else
        Tu = ju;
      end;
        if not Tu then
        break;
      end;
        if not(K("RF/Butterflies/AskTradeUp", "ButterflyMachine", zu, Su)) then
        break;
      end;
      task.wait(0.15);
    end;
  end;
    for o = 1, 50, 1 do
    Du = D[25];
      if Du.bfCraft then
        if zu() then
          if not(x(hu().Counts or { })) then
          break;
        end;
        else
        break;
      end;
      else
      break;
    end;
      if not(K("RF/Butterflies/AskCraftEssence", "MutationShrine", zu)) then
      break;
    end;
    task.wait(0.3);
  end;
  zu = D[20];
  zu.leaveTree();
end;
end)
