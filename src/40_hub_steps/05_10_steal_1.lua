-- hub step 5  10_steal#1  (e107_91.lua line 1898, 75091 chars)
S("10_steal#1", function() local fu = { };
  local pu, Wu = 0, D[39];
  fu[48] = pu;
  local pu = Wu:FindFirstChild("RE/EggWorld/FieldEggRedeemVerdict");
    if pu then
      d(pu.OnClientEvent, function(lu) fu[48] = os.clock();
      local Gu = D[46];
      Gu.stolen = Gu.stolen + 1;
        if Tu.cv then
        Gu = D[46];
          if Tu.cv >(Gu.best or 0) then
          local Vu, Ku = D[46], D[46];
          Vu.best, Ku.bestCat = Tu.cv, type(lu) == "table" and lu.AssetCategory or nil;
        end;
      end;
      local Vu, Ku, hu = D[46], type(lu) == "table";
        if Ku then
        Gu = lu.DisplayName;
          if Gu then
          hu = Gu;
          else
          local wu = D[74];
          hu = wu(lu.AssetCategory);
        end;
        else
        hu = Ku;
      end;
      Vu.last = hu or "Egg";
      Gu = D[46];
      Gu.lastCat = type(lu) == "table" and lu.AssetCategory or nil;
      Vu = D[20];
        if Vu.onSteal then
        hu = D[20];
        hu.onSteal(lu);
      end;
    end);
  end;
  local lu, Gu, Vu, Ku = D[25], D[25], D[25], D[25];
  lu.runK = 1.14;
  Gu.pullSpd = 3300;
  Vu.thief = true;
  Ku.carryK = 1;
  pu, lu = Xu["Auto Steal"], D[20];
  lu.stealSec = pu;
  local hu = D[20];
    hu.stopSteal = function() local hu, wu = D[4] == Tu and Tu.plan, D[20];
    local yu = wu.curUid or type(hu) == "table" and not hu.carry and hu.Uid;
      if yu then
      hu = D[20];
      hu.skip[yu] = true;
    end;
    uu(Tu);
    yu = D[20];
    yu.curUid = nil;
  end;
  local hu = D[20];
    hu.retarget = function() local hu = D[20];
    hu.fresh();
    hu = D[20];
      if hu.curUid then
      local hu = D[21];
        if not(hu()) then
        uu(Tu);
        local hu = D[20];
        hu.curUid = nil;
      end;
    end;
  end;
  Wu = D[20];
    Wu.autoSteal = P(pu, "Auto Steal", "steal", false, function(hu) if hu then
    local wu = D[20];
      if wu.unblock then
      local wu = D[20];
      wu.unblock();
    end;
    else
    uu(Tu);
    local wu = D[20];
    wu.curUid = nil;
    table.clear(D[20].pick);
  end;
  hu = D[20];
    if hu.hud then
    local hu = D[20];
    hu.hud.Sync();
    hu = D[20];
    hu.hud.Refresh();
  end;
end);
local hu, wu = A({ "Tundra", "Alien", "Enchanted Forest", "Light Dark", "Titan Temple" }), D[20];
  wu.cmode = function(wu) local yu = D[25];
    if yu.moveTo == "Teleport" then
    local iu = D[20];
      if iu.tpNow then
      return wu and "Teleport" or "Tween";
    end;
  end;
  wu = D[20];
    if wu.lagoonSteal then
    yu = D[25];
      if yu.moveTo ~= "Teleport" then
      local wu = D[25];
      local iu, ku = wu.insDel == "Fast Tween";
        if iu then
        ku = iu;
        else
        wu = D[25];
        ku = wu.insDel == "Instant Steps";
      end;
      return ku and "Instant steps" or "Tween";
    end;
  end;
  yu = D[25];
  local wu, iu = yu.insDel == "Fast Tween" and "Fast tween";
    if wu then
    iu = wu;
    else
    yu = D[25];
    iu = yu.insDel == "Instant Steps" and "Instant steps";
  end;
  return iu or "Tween";
end;
Ku = D[20];
Ku.TZ = { "Prehistoric", "Cosmic", "Cherry Blossom", "Titan Temple", "Light Dark", "Enchanted Forest", "Alien", "Tundra" };
Vu = D[20];
Vu.TPM = { "Walk", "Quick Steps", "Fast Tween" };
local wu = D[20];
  wu.tpDel = function() local wu = D[20];
  local yu, iu = wu.tpOv;
    if yu then
    iu = yu;
    else
    wu = D[25];
    iu = wu.tpDel;
  end;
  return iu;
end;
local wu = D[20];
  wu.tpCodium = function() local wu = D[20];
  local yu, iu = wu.tpDel() == "Quick Steps";
    if yu then
    iu = yu;
    else
    wu = D[20];
    iu = wu.tpDel() == "Fast Tween";
  end;
  return iu;
end;
local wu = D[20];
  wu.tpRapid = function() local wu = D[20];
  return wu.tpDel() == "Fast Tween";
end;
      function M.pre(wu) local function yu(iu) for ku, Cu in next, wu, nil do
      ku = type(Cu) == "table" and Cu["Auto Steal"];
      Cu = type(ku) == "table" and ku[iu];
        if type(Cu) == "table" then
        return Cu, ku;
      end;
    end;
  end;
  local wu, iu = yu("Instant Steal V2");
    if wu then
      if wu.Value == true then
      iu["Instant Steal"], iu.Delivery = { Value = true }, { Value = "Fast Tween" };
    end;
  end;
  local ku, Cu, Cu = yu("Fast Delivery"), yu("Instant Steal");
    if ku then
      if ku.Value == true then
        if Cu then
          if not(Cu.Delivery) then
          Cu.Delivery = { Value = "Fast Tween" };
        end;
      end;
    end;
  end;
  Cu = yu("V2 Tween Speed");
    if Cu then
      if iu then
        if not(iu["Fast Tween Speed"]) then
        iu["Fast Tween Speed"] = Cu;
      end;
    end;
  end;
  iu, ku = yu("Tween Speed");
    if iu then
    Cu = tonumber(iu.Value);
      if Cu then
        if Cu > 120 then
        ku["Fast Tween Speed"] = ku["Fast Tween Speed"] or iu;
      end;
    end;
  end;
  ku, wu = yu("Carry Speed");
    if ku then
    wu["Delivery Speed"] = wu["Delivery Speed"] or ku;
  end;
  iu, ku = yu("Instant Steal Steps");
    if iu then
    ku["Step Count"] = ku["Step Count"] or iu;
  end;
  iu, ku = yu("Instant Steal");
    if ku and iu.Value ~= true then
    ku.Delivery = { Value = "Walk" };
    elseif ku then
      if not(ku.Delivery) then
      ku.Delivery = { Value = "Instant Steps" };
    end;
  end;
  Cu, ku = yu("Delivery");
    if Cu and(Cu.Value == "Codium Steps" or Cu.Value == "Quick Steps") then
    ku["Teleport Delivery"] = ku["Teleport Delivery"] or { Value = "Quick Steps" };
    Cu.Value = "Walk";
  end;
    if Cu then
      if Cu.Value == "Tween" then
      Cu.Value = "Walk";
    end;
  end;
  Cu = yu("Teleport Delivery");
    if Cu then
      if Cu.Value == "Rapid Carry" then
      Cu.Value = "Fast Tween";
    end;
  end;
end;
    local function wu(yu) return function(iu) return iu == yu;
  end;
end;
Ku = F(pu, "Move To Egg", "moveTo", { "Walk", "Teleport" }, "Walk");
local yu, iu = F(pu, "Delivery", "insDel", { "Walk", "Instant Steps", "Fast Tween" }, "Walk"):When(Ku,(wu("Walk"))), F(pu, "Teleport Delivery", "tpDel", { "Walk", "Quick Steps", "Fast Tween" }, "Walk"):When(Ku,(wu("Teleport")));
  pcall(function() iu.row.lb.Text = "Delivery";
end);
Gu = D[20];
Gu.tzTundra(F(pu, "Teleport Zones", "tpZones", D[20].TZ, { "Titan Temple", "Light Dark", "Enchanted Forest", "Alien", "Tundra" }, nil, true):When(Ku,(wu("Teleport"))), "ChilliLibrary/SAE_tzTundra.txt");
  pu:Slider("Delivery Speed", 80, 110, 100, function(iu) local ku = D[25];
  ku.carryK = iu / 100;
end, "%", 1):When(yu,(wu("Walk")));
r(pu, "Step Count", "stepsN", 1, 6, 3, nil, 1):When(yu,(wu("Instant Steps")));
r(pu, "Fast Tween Speed", "pullSpd", 3000, 4500, 3300, nil, 50):When(yu,(wu("Fast Tween")));
local iu, ku = { }, D[20];
ku.stealFilter = iu;
local Cu, vu = {["Best Rarity"] = "Best rarity",["Biggest Weight"] = "Biggest",["Best Mutation"] = "Best mutation",["Highest Value"] = "Best value",["Lowest Value"] = "Lowest value" }, D[25];
vu.order = "Best value";
  pu:Dropdown("Steal Priority", { "Best Rarity", "Biggest Weight", "Best Mutation", "Highest Value", "Lowest Value" }, "Highest Value", function(Nu) local qu = D[25];
  qu.order = Cu[Nu] or "Best value";
  Z();
end);
wu = D[20];
  Gu, Ku, yu = wu.AREAS, D[20], function(Ku) local Cu = D[25];
  Cu.zones = nil;
  Cu = D[20];
    if not(Cu.allAreas(Ku)) then
    local Cu = ipairs;
      for Nu, Nu in Cu(Ku) do
      local Ku, Cu = D[25], D[25];
      Ku.zones = Cu.zones or { };
      Cu = D[25];
      Cu.zones[Nu:gsub("%s", "")] = true;
    end;
    local Ku, Cu = D[25], D[25];
    Ku.zones = Cu.zones or { };
  end;
  Z();
end;
pu:Dropdown("Target Areas", Gu, D[20].AREAS, yu, true);
Vu = D[20];
  local function Ku(Cu) local Nu = D[20];
  iu.rar = Nu.minRar(Cu);
  Z();
end;
pu:Dropdown("Min Rarity", Vu.RANY, "Any", Ku, false);
  pu:Slider("Min Steal Value", 0, 0, 0, function(Cu) iu.minV = Cu > 0 and Cu or nil;
  Z();
end, "log");
local Cu, Nu, qu = { }, { }, D[20];
Vu = #qu.RANY;
  for tu = 2, Vu, 1 do
  wu = D[20];
  qu, Ku, ku = D[20], wu.RIDX[D[20].RANY[tu]] or 0, D[20];
    if Ku >=(ku.RIDX.Cosmic or 7) then
    lu = nil;
    lu, Nu[#Nu + 1] = D[20], D[20].RANY[tu];
  end;
end;
  yu, vu = pu:Dropdown("Rarity Min Value", Nu, Nu[#Nu], function()
end, false, "Pick a rarity to set its own min value"), ipairs;
  for ku, ku in vu(Nu) do
    lu, Ku, Vu = ku .. " Min Value", function(Nu) local qu = D[20];
    Cu[qu.RIDX[ku]] = Nu > 0 and Nu or nil;
    iu.rmin = next(Cu) and Cu or nil;
    Z();
    end, function(Cu) return Cu == ku;
  end;
  pu:Slider(lu, 0, 0, 0, Ku, "log", nil, "0 = use Min Steal Value"):When(yu, Vu);
end;
vu = D[20];
  local function ku(Cu) local Nu = D[20];
  iu.sp = Nu.names(Cu);
  Z();
end;
pu:Dropdown("Target Specific Eggs", vu.eggList, { }, ku, true);
P(pu, "Steal Missing Index Eggs", "index", false);
Wu = Xu["Instant Steal V3"];
Wu:Text("Instant Steal V3 Note", "Needs Admin Treadmill");
P(Wu, "Use Instant Steal V3", "adminSteal", true);
  fu[43] = function() local Cu = D[25];
  return Cu.dropSafe == true;
end;
  fu[19] = function(Cu, vu) local Nu = D[20];
  Nu.ready(vu);
  Nu = D[8];
  local qu, tu = Nu(), D[44];
  local Yu, cu, nu, su = tu(), os.clock() + 60, os.clock, 1 / 0;
  local Eu, ou, Qu, Uu = nu(), false, false, 0;
    while vu() and os.clock() < cu do
    Nu = D[15];
    tu, nu = Nu(), D[8];
    local Au = nu();
      if tu then
        if not(Au) then
        break;
      end;
      else
      break;
    end;
      if tu.Anchored then
        if not(D[13](vu)) then
        break;
      end;
    end;
    local nu = D[28];
    local Hu = nu(Cu.X - tu.Position.X, 0, Cu.Z - tu.Position.Z);
    nu = Hu.Magnitude;
      if nu < su - 5 then
      su, Eu = nu, os.clock();
      else
      if if ou then
      not ou
      else
        os.clock() - Eu > 0.8 then
        local su = D[9];
        su("RF/Treadmill/AskDoff");
        ou = true;
        else
          if os.clock() - Eu > 3 then
          local su = D[20];
            if su.respawn then
            local su = D[11];
            su("Stuck in place, resetting the character");
            su = D[20];
            su.respawn(true);
            break;
          end;
        end;
      end;
    end;
      if nu <= 2.5 and tu.Position.Y - Cu.Y < 4 then
      Qu = true;
      break;
    end;
    local su, su = D[25], math.max(math.min(Yu * D[25].runK, nu / 0.1), 16);
    Au.WalkSpeed = su;
      if os.clock() - Eu > 1 then
        if Au.FloorMaterial ~= Enum.Material.Air then
        Au.Jump = true;
      end;
    end;
      if os.clock() >= Uu then
      Uu = os.clock() + 0.25;
      nu = D[28];
      Au:MoveTo(nu(Cu.X, tu.Position.Y, Cu.Z));
      else
    end;
    nu = nil;
    nu, tu.AssemblyLinearVelocity = D[28], Hu.Unit * su + D[28](0, tu.AssemblyLinearVelocity.Y, 0);
    nu = D[23];
    nu();
  end;
  cu = D[8];
  Nu = cu();
    if Nu then
    Nu:MoveTo(Nu.RootPart and Nu.RootPart.Position or Cu);
      if Nu == qu then
      Nu.WalkSpeed = Yu;
    end;
  end;
  vu = D[15];
  Nu = vu();
    if Nu then
      if Qu then
      vu = D[28];
      Nu.AssemblyLinearVelocity = vu(0, Nu.AssemblyLinearVelocity.Y, 0);
    end;
  end;
  return Qu;
end;
local Cu, vu = { }, D[20];
vu.camScr = false;
  local function Nu() local qu, tu = workspace.CurrentCamera, D[8];
  local Yu = tu();
    if not(qu and Yu) then
    return;
  end;
    pcall(function() if qu.CameraType ~= Enum.CameraType.Custom then
    qu.CameraType = Enum.CameraType.Custom;
  end;
    if qu.CameraSubject ~= Yu then
    qu.CameraSubject = Yu;
  end;
end);
end;
lu = D[20];
lu.camHome = Nu;
  fu[41] = function(lu) if lu then
    if lu.done then
    return;
  end;
  else
  return;
end;
lu.done = true;
Cu[lu] = nil;
local qu, qu = D[61], D[61];
pcall(D[61].UnbindFromRenderStep, D[61], lu.n);
Nu();
end;
  fu[40] = function(lu) local qu, tu = workspace.CurrentCamera, D[1];
  local Yu, cu = tu.Character, D[15];
  tu = cu();
    if qu and Yu then
      if not tu then
      return;
    end;
    else
    return;
  end;
  local cu = { };
  cu.n = T:GenerateGUID(false);
  cu.t = os.clock() + 15;
  cu.ch = Yu;
  Cu[cu] = true;
  local Yu, nu, su = qu.CFrame, lu and lu - tu.Position;
    if nu then
    su = nu;
    else
    tu = D[28];
    su =(tu());
  end;
  local lu = Yu + su;
    pcall(function() qu.CameraType = Enum.CameraType.Scriptable;
    qu.CFrame = lu;
  end);
  su, nu = D[61], D[61];
    pcall(D[61].BindToRenderStep, D[61], cu.n, Enum.RenderPriority.Last.Value + 50, function() if os.clock() > cu.t then
    local tu = fu[41];
    return tu(cu);
    else
    local tu = D[1];
      if tu.Character ~= cu.ch then
      local tu = fu[41];
      return tu(cu);
    end;
  end;
    if qu.CameraType ~= Enum.CameraType.Scriptable then
    qu.CameraType = Enum.CameraType.Scriptable;
  end;
  qu.CFrame = lu;
end);
return cu;
end;
local lu = Lu({ name = "CamGuard", gap = 0.3 });
  lu.on = function() return true;
end;
  lu.fn = function() if next(Cu) and not(D[4] and D[4].name == "Steal") then
  local lu = pairs;
    for qu in lu(Cu) do
    local lu = fu[41];
    lu(qu);
  end;
end;
  if next(Cu) then
  return;
  else
  local lu = D[20];
    if lu.agBusy then
    return;
  end;
end;
local lu = workspace.CurrentCamera;
local qu = lu and lu.CameraSubject;
  if lu then
  local tu = D[8];
    if not(tu()) then
    return;
  end;
  else
  return;
end;
local tu, Yu =(if qu then
not qu.Parent
  else
  not qu) or qu:IsA("Humanoid") and not qu:IsDescendantOf(workspace);
    if tu then
    Yu = tu;
    else
    qu = D[20];
    Yu = qu.camScr and lu.CameraType == Enum.CameraType.Scriptable;
  end;
    if Yu then
    lu = D[20];
    lu.camScr = false;
    Nu();
  end;
end;
Vu = D[1];
  d(Vu.CharacterAdded, function() local lu = pairs;
    for qu in lu(Cu) do
    local lu = fu[41];
    lu(qu);
  end;
    task.delay(0.5, function() if not(next(Cu)) then
    Nu();
  end;
end);
end);
  local function lu() local Cu = D[54];
  local Nu = Cu("Build", "FuseBiomeZone");
  return Nu and(Nu:FindFirstChild("ExitPart", true));
end;
    local function Cu(Nu) pcall(function() firetouchinterest(D[15](), Nu, 0);
    firetouchinterest(D[15](), Nu, 1);
  end);
end;
  local function Nu() local qu = D[1];
  local tu, Yu = qu:GetAttribute("InEnchantedTree") == true;
    if tu then
    Yu = tu;
    else
    qu = D[1];
    Yu = qu:GetAttribute("InBossArena") == true;
  end;
  tu = nil;
    if Yu then
    tu = Yu;
    else
    qu = D[20];
    local Yu = qu.highOk ~= nil;
      if Yu then
      local qu = D[20];
      tu = qu.highOk();
      else
      tu = Yu;
    end;
  end;
  return tu;
end;
  fu[10] = function() local qu = D[15];
  local tu = qu();
  qu = nil;
    if tu then
    local Yu = D[15];
    qu = Yu().Position.Y > 1000;
    else
    qu = tu;
  end;
  return qu and not Nu();
end;
  fu[12] = function(qu) local tu, Yu = lu(), D[1];
  local cu, nu = Yu.Character, os.clock() + 12;
    while true do
    local su, Eu = tu and D[56];
      if su then
      Yu = D[1];
      Eu = Yu.Character == cu;
      else
      Eu = su;
    end;
    local cu, ou = Eu and os.clock() < nu;
      if cu then
      Eu = fu[10];
      ou =(Eu());
      else
      ou = cu;
    end;
      if not ou then
      break;
    end;
    Eu, su = D[26], D[27];
    Eu(su(tu.Position));
    Cu(tu);
    task.wait(qu or 0.1);
  end;
  Yu = fu[10];
  return not Yu();
end;
Wu, Gu = D[20], D[20];
Wu.inFuse = fu[10];
Gu.leaveFuse = fu[12];
local Wu = D[20];
  Wu.fuseZone = function() local Wu, Gu = lu(), D[15];
  local lu = Gu();
  return lu ~= nil and Wu ~= nil and(lu.Position - Wu.Position).Magnitude < 1200;
end;
local Wu = Lu({ name = "FuseGuard", gap = 0.3 });
local lu;
  Wu.on = function() return true;
end;
  Wu.fn = function() local Wu = D[20];
    if Wu.fuseZone() then
    lu = lu or os.clock();
      if D[4] then
      uu(D[4]);
    end;
      if os.clock() - lu > 600 then
      local Wu = D[11];
      Wu("Leaving the portal zone");
      Wu = fu[12];
      Wu();
    end;
    return;
  end;
  lu = nil;
end;
local Wu = Lu({ name = "NightHome", mover = true, soft = true, pri = 40, gap = 1, aux = true });
  Wu.on = function() local lu = D[25];
  local Gu, Cu = lu.steal;
    if Gu then
    Cu = Gu;
    else
    lu = D[25];
    Cu = lu.bloom;
  end;
  Gu = nil;
    if Cu then
    Gu = Cu;
    else
    lu = D[25];
    Gu = lu.star;
  end;
  lu = nil;
    if Gu then
    lu = Gu;
    else
    Cu = D[25];
    lu = Cu.wisp;
  end;
  return lu and H() <= 0;
end;
  Wu.want = function() local lu = D[15];
  local Gu, Cu = lu(), D[22];
    if Wu.night == Cu("Cycle", "NextResetTime", V()) then
    return;
    elseif Gu then
    lu = D[21];
      if lu() then
      return;
    end;
    else
    return;
  end;
  Cu = D[16];
    if not(Cu(Gu.Position)) then
      if not(Nu()) then
      local lu, Gu = D[47], D[28];
      return lu() + Gu(0, 3, 0);
    end;
  end;
end;
  Wu.run = function(lu, Gu) local Cu = D[22];
  Wu.night = Cu("Cycle", "NextResetTime", V());
  Cu = D[11];
  Cu("Night, back to the safe zone");
  Du(lu, Gu);
end;
local Wu = D[20];
  Wu.legs = function() local Wu, lu = D[54], D[20];
  local Gu = Wu("Areas", "GuardAreas", lu.curArea or "");
  Gu = Gu and(Gu:GetAttribute("GuardEscapeSpeeds"));
  Wu = D[20];
  local Cu, Nu = hu[Wu.curArea or ""] and 4;
    if Cu then
    Nu = Cu;
    else
    Wu, lu = typeof(Gu) == "Vector2";
      if Wu then
      local hu = D[44];
      lu = hu() * 0.9 < Gu.Y * 1.05;
      else
      lu = Wu;
    end;
    Nu = lu and 2;
  end;
  return Nu or 1;
end;
local Wu = I:Jy(3, 4, {[8] = D,[9] = D,[10] = fu,[11] = D,[12] = fu,[13] = D,[14] = D,[15] = D,[16] = D,[17] = D,[18] = D,[19] = fu }, L, u, nil);
  fu[31] = function(lu) local Gu, hu, Cu, Nu = ipairs, I[118](workspace:GetChildren()), 12;
    for qu, tu in Gu(I:Vy(hu)) do
    local Gu, hu = tu.Name == "SmartPromptPart" and tu:IsA("BasePart") and tu:FindFirstChild("CarryAreaEgg");
      if Gu then
      qu = D[28];
      hu = qu(tu.Position.X - lu.X, 0, tu.Position.Z - lu.Z).Magnitude;
      else
      hu = Gu;
    end;
      if hu then
        if hu < Cu then
        Cu, Nu = hu, Gu;
        else
      end;
      else
    end;
  end;
  return Nu;
end;
  fu[30] = function(lu) local Gu, Gu, hu = D[34], pcall(D[34].Egg.ReadFieldEgg, lu);
  return not(Gu and type(hu) == "table" and hu.State == "GuardCarried");
end;
local lu, Gu, hu = I:Jy(5, 6, {[20] = D,[21] = D,[22] = D,[23] = D,[15] = D,[24] = D,[25] = D,[26] = D,[27] = D,[28] = D,[1] = D,[29] = D,[30] = fu,[31] = fu,[8] = D }, L, u, nil), { };
fu[36] = Gu;
fu[35] = hu;
yu = D[27];
local Gu, hu, Cu = yu(5846, 17010.1, 15699.4), 0, 2;
fu[42] = Gu;
  local function Gu(Nu) local qu, tu = type(Nu) == "table" and rawget(Nu, "SampleHistory") ~= nil;
    if qu then
    local Yu;
    Yu, tu = D[1], rawget(Nu, "Player") == D[1];
    else
    tu = qu;
  end;
  qu = tu and rawget(Nu, "Character") == fu[35];
  return qu;
end;
  fu[37] = function() local Nu, Nu = D[1], fu[35] == D[1].Character and #fu[36] > 0;
    if Nu then
    return;
    elseif os.clock() < hu then
    return;
  end;
  local qu, tu = { }, D[1];
  local Yu, cu = tu.Character, os.clock() + Cu;
  fu[36], fu[35], hu = qu, Yu, cu;
  qu, Nu, Yu = D[61], pcall(getconnections, D[61].PostSimulation);
  tu, cu = ipairs, Nu and Yu or { };
    for qu, nu in tu(cu) do
    Nu, Yu = pcall(debug.getupvalues, nu.Function);
    qu, nu = next, Nu and Yu or { };
      for tu, tu in qu, nu, nil do
        if Gu(tu) then
          if not(table.find(fu[36], tu)) then
          fu[36][#fu[36] + 1] = tu;
        end;
      end;
    end;
  end;
    if #fu[36] == 0 then
    cu, Yu = ipairs, I[118](getgc(true));
      for qu, tu in cu(I:Vy(Yu)) do
        if Gu(tu) then
        fu[36][#fu[36] + 1] = tu;
      end;
        if qu % 40000 == 0 then
        Nu = D[23];
        Nu();
      end;
    end;
  end;
  Cu = #fu[36] > 0 and 2 or math.min(Cu * 2, 120);
end;
local Gu = { "CandidateGroundedSample", "CandidateGroundedStartedAt", "HighestYSinceGround", "LastConfirmedGroundSample", "LastGameplayTrustedSample", "LastGoodSample", "LastObservedSample", "LastSample", "LastSupportedAt", "LastValidatedGroundedSample", "LastValidatedSample", "SupportStartedAt", "ValidationStartedAt", "PreMovementSafeSample", "CorrectionContext", "FirstSuspiciousAt" };
  local function Cu() local Nu = fu[36];
    for qu, tu in ipairs(Nu) do
    qu = rawget(tu, "Evidence");
      if type(qu) == "table" then
      qu.Speed = 0;
      qu.Teleport = 0;
      qu.Flight = 0;
    end;
      for Nu, Nu in ipairs(Gu) do
      rawset(tu, Nu, nil);
    end;
      if rawget(tu, "ThreatLevel") == "Observing" then
      rawset(tu, "ThreatLevel", "Trusted");
    end;
      if rawget(tu, "MovementMode") == "Correcting" then
      rawset(tu, "MovementMode", "Grounded");
    end;
  end;
end;
pu = D[20];
pu.trust = Cu;
local Gu;
  local function Nu() local qu = D[25];
    if qu.moveTo == "Teleport" then
    local qu = D[25];
      if not(qu.steal) then
      local qu = D[25];
        if not(qu.boostOn) then
        return;
      end;
    end;
    else
    local qu = D[25];
      if not(qu.boostOn) then
      return;
    end;
  end;
  local qu, qu = D[1], fu[35] ~= D[1].Character or #fu[36] == 0;
    if qu then
      if not(Gu) then
        if os.clock() >= hu then
        Gu = true;
          task.spawn(function() local hu = fu[37];
          pcall(hu);
          Gu = false;
        end);
      end;
    end;
    return;
  end;
  Cu();
end;
yu = D[61];
d(yu.Heartbeat, Nu);
vu = D[61];
d(vu.Stepped, Nu);
Ku = D[61];
d(Ku.PreSimulation, Nu);
ku = D[20];
ku.tpFails = { };
local Gu = { Prehistoric = 2300, Cosmic = 4840,["Cherry Blossom"] = 4840 };
fu[38] = Gu;
local Gu, Ku, hu, yu = I:Jy(7, 8, {[13] = D,[14] = D,[32] = D,[15] = D,[33] = D,[23] = D,[34] = D,[18] = D,[28] = D,[35] = fu,[1] = D,[36] = fu,[37] = fu,[38] = fu,[27] = D,[39] = D,[40] = fu,[41] = fu,[26] = D,[11] = D,[42] = fu,[19] = fu,[21] = D,[22] = D,[31] = fu,[24] = D,[43] = fu,[44] = D }, L, u, nil), D[20], D[20], D[20];
fu[45] = Gu;
Ku.tpFail = yu.tpFail or { };
hu.gotAt = { };
local Gu = D[20];
  Gu.tpLost = function(Gu) local Ku = D[20];
  local yu = Ku.tpFail[Gu];
    if yu then
      if os.clock() - yu[2] > 120 then
      Ku = D[20];
      Ku.tpFail[Gu] = nil;
      yu = nil;
      else
    end;
    else
  end;
  return yu and yu[1] or 0;
end;
  task.spawn(function() local Gu = D[34];
  local Ku = Gu.Egg;
    if Ku then
      if Ku.CarryChanged then
        d(Ku.CarryChanged, function(Gu) if type(Gu) == "table" then
          if Gu.IsCarrying == true then
            if Gu.Uid then
            local Ku = D[20];
            Ku.gotAt[Gu.Uid] = os.clock();
          end;
        end;
      end;
    end);
  end;
end;
end);
local Gu, Ku = I:Jy(9, 10, {[20] = D,[45] = fu,[13] = D,[14] = D,[34] = D,[11] = D,[23] = D,[37] = fu,[36] = fu,[15] = D,[16] = D,[27] = D,[28] = D,[38] = fu,[1] = D,[18] = D,[19] = fu,[39] = D,[42] = fu,[41] = fu,[26] = D,[40] = fu,[21] = D,[22] = D,[30] = fu }, L, u, nil), D[20];
  Ku.stepTo = function(Ku, yu) local Cu = D[15];
  local vu = Cu();
    if not(vu) then
    return false;
  end;
  local qu, qu, tu = D[44], math.max(D[44]() * 1.515, 40), D[28];
  Cu = tu(vu.Position.X, math.max(vu.Position.Y, Ku.Y), vu.Position.Z);
    while yu() do
    tu = D[28];
    vu = tu(Ku.X - Cu.X, 0, Ku.Z - Cu.Z);
      if vu.Magnitude <= qu then
      break;
    end;
    Cu += vu.Unit * qu;
    local vu = 0;
      while vu < 0.1 and(yu()) do
      local tu, Yu = D[26], D[27];
      tu(Yu(Cu));
      Yu = D[23];
      vu += Yu();
    end;
  end;
    if not(yu()) then
    return false;
  end;
  yu, Cu, qu = D[26], D[27], D[28];
  yu(Cu(Ku + qu(0, 3, 0)));
  return true;
end;
  fu[50] = function(Ku, yu, Cu, vu, qu, tu) local Yu;
    if tu then
    Yu = tu;
    else
    local cu = D[20];
    Yu = cu.cmode();
  end;
  local cu, nu = Yu == "Tween";
    if cu then
    tu = D[20];
    local su = tu.agBusy;
      if su then
      nu = su;
      else
      local su;
      su, nu = D[20], os.clock() -(D[20].agAt or - 99) < 3;
    end;
    else
    nu = cu;
  end;
    while true do
    cu = D[20];
    local su, Eu = cu.agBusy;
      if su then
      tu = D[21];
      Eu =(tu(Ku));
      else
      Eu = su;
    end;
      if not(Eu and(yu())) then
      break;
    end;
    Eu = D[23];
    Eu();
  end;
  cu = D[15];
  local su, Eu = cu(), 0;
    if not(su) then
    return;
  end;
  local ou, Qu, Uu = Cu.X <= su.Position.X and 1 or - 1, D[20], D[20];
  tu, cu = Uu.flyY;
    if tu then
    cu = tu;
    else
    local Au, Hu = Yu == "Tween";
      if Au then
      Uu = D[24];
      Hu = Uu().Y;
      else
      Hu = Au;
    end;
    cu = Hu or su.Position.Y - 3;
  end;
  Qu.flyY = cu;
  cu = D[20];
  Uu = cu.flyY;
    if nu then
    cu, Qu = 0, 0;
      while true do
      local nu, Au = cu < 10;
        if nu then
        tu = D[21];
        Au =(tu(Ku));
        else
        Au = nu;
      end;
        if not(Au and(yu())) then
        break;
      end;
      nu = D[29];
      Au = nu();
      nu = nil;
        if Au then
        nu = Au;
        else
        local Hu = D[20];
        nu = Hu.agBusy;
      end;
        if nu then
        Au = D[23];
        Qu, cu = 0, cu + Au();
        else
        local nu = D[23];
        Qu += nu();
          if Qu >= 0.25 then
          break;
        end;
      end;
    end;
    local nu, Au = Uu + 3, 0;
      while true do
      local Hu, xu = Au < 0.8;
        if Hu then
        local Ru = D[21];
        xu =(Ru(Ku));
        else
        xu = Hu;
      end;
        if not(xu and(yu())) then
        break;
      end;
      xu = D[15];
      su = xu();
        if not(su) then
        return;
      end;
      local Hu, xu, Ru, Mu = nu - su.Position.Y, D[28];
      Ru, Mu, su.AssemblyLinearVelocity = D[44], D[25], xu(- ou * D[44]() * 0.57 * D[25].carryK, Au < 0.6 and math.clamp(Hu / math.max(0.6 - Au, 0.1), - 120, 120) or math.clamp(Hu / 0.2, - 30, 30), 0);
      Ru = D[23];
      Au = Au + Ru();
    end;
    Eu = os.clock() + 1;
    else
  end;
  tu = vu;
    if Yu == "Instant steps" then
    vu = math.clamp(su.Position.Z, - 415, - 305);
    local nu, Au, Hu, Hu, xu, Ru = su.Position.X, su.Position.Y + 42, D[44], math.max(D[44]() * 1.515, 40), math.max, D[20];
    cu, Qu = Ru.lagoonSteal;
      if cu then
      Ru = D[25];
      Qu = Ru.moveTo ~= "Teleport";
      else
      Qu = cu;
    end;
    local Mu, Ou = Qu and 1;
      if Mu then
      Ou = Mu;
      else
      Ru = D[25];
      Ou = Ru.stepsN;
    end;
    Ru, Mu = xu(Ou or 3, 1), { };
      for Bu = 1, Ru - 1, 1 do
      Mu[Bu] = nu -(nu - Cu.X) * Bu / Ru;
    end;
    Ru = 1;
      while true do
      xu = D[21];
        if not(xu(Ku) and(yu()) and(nu - Cu.X) * ou > Hu) then
        break;
      end;
      nu -= Hu * ou;
        if Mu[Ru] then
          if(nu - Mu[Ru]) * ou <= 0 then
          local Hu, xu, Bu = Ru + 1, D[26], D[27];
          xu(Bu(nu, Cu.Y, vu) * qu);
          Ou = 0;
            while true do
            Bu = D[32];
            local _u, Zu = Ou < 0.19 + Bu();
              if _u then
              xu = D[21];
              Zu =(xu(Ku));
              else
              Zu = _u;
            end;
              if not Zu then
              break;
            end;
            _u = D[23];
            Ou += _u();
          end;
          Bu = D[22];
          Bu("Egg", "DropFieldEgg", "PlayerRequest");
          Ou = 0;
            while true do
            Bu = D[21];
              if not(Bu(Ku) and Ou < 1.5) then
              break;
            end;
            xu = D[23];
            Ou += xu();
          end;
          xu = D[21];
            if not(xu(Ku)) then
            Bu = D[20];
              if not(Bu.stealChase(Ku, yu)) then
              return;
            end;
          end;
          Bu = D[15];
          xu = Bu();
          nu, Ou = if xu then
          xu.Position.X
          else
          nu, 0;
            while Ou < 0.1 do
            Bu = D[23];
            Ou += Bu();
          end;
          Ru = Hu;
          else
        end;
        else
      end;
      local Hu = D[27];
      local xu, Ou = Hu(nu, Au, vu) * qu, 0;
        while true do
        local nu, Bu = Ou < 0.1;
          if nu then
          Hu = D[21];
          Bu =(Hu(Ku));
          else
          Bu = nu;
        end;
          if not Bu then
          break;
        end;
        nu = D[26];
        nu(xu);
        nu = D[23];
        Ou += nu();
      end;
    end;
    Ru = D[21];
      if Ru(Ku) then
      Au, Mu = D[26], D[27];
      Au(Mu(Cu) * qu);
    end;
    return;
  end;
  vu = if Yu ~= "Fast tween" then
  math.clamp(su.Position.Z, - 415, - 305)
  else
  tu;
  Qu = { };
    if Yu == "Fast tween" then
    cu = D[20];
    tu = cu.legs();
      for nu = 1, tu - 1, 1 do
      Qu[nu] = su.Position.X -(su.Position.X - Cu.X) * nu / tu;
    end;
  end;
  tu, cu = 1, 0.016666666666666666;
    while true do
    local nu = D[21];
      if not(nu(Ku) and(yu())) then
      break;
    end;
    nu = D[15];
    su = nu();
      if not(su) then
      return;
    end;
    local Au, Hu = D[20], su;
      if Au.agBusy then
      nu = D[23];
      nu();
      else
        if Yu == "Tween" then
          if(Hu.Position.X - Cu.X) * ou <= 36 then
          su = Hu;
          break;
        end;
        local nu = Uu + 3;
          if math.abs(Hu.Position.Y - nu) > 2 then
          local Au, Au, Au = D[1], D[1], D[27];
          pcall(D[1].Character.PivotTo, D[1].Character, D[27](Hu.Position.X, nu, Hu.Position.Z) * Hu.CFrame.Rotation);
        end;
        local nu, Au, xu = D[28];
        Au, xu, Hu.AssemblyLinearVelocity = D[44], D[25], nu(- ou, 0, math.clamp((vu - Hu.Position.Z) * 0.03, - 0.3, 0.3)).Unit * D[44]() * 0.95 * D[25].carryK *(os.clock() < Eu and 0.6 or 1);
        xu = D[23];
        xu();
        else
        local nu = Hu.Position;
          if(nu.X - Cu.X) * ou <= 36 then
          su = Hu;
          break;
        end;
        local Eu = cu;
          if Qu[tu] and(nu.X - Qu[tu]) * ou <= 0 then
          tu += 1;
          local Qu, Au = D[26], D[27];
          Qu(Au(nu.X, Cu.Y, nu.Z) * qu);
          local xu, Ru, Mu, Ou = false, false, 0, 0;
            while true do
            Au, Qu = Ou < 0.1;
              if Au then
              local Bu = D[21];
              Qu =(Bu(Ku));
              else
              Qu = Au;
            end;
              if not Qu then
              break;
            end;
            local Bu = D[23];
            Ou += Bu();
          end;
          Au = D[34];
            Qu = Au.Egg.CarryChanged:Connect(function(Bu) if type(Bu) == "table" then
              if Bu.IsCarrying then
                if xu then
                Ru = true;
              end;
              else
              xu = true;
            end;
          end;
        end);
        task.spawn(D[22], "Egg", "DropFieldEgg", "PlayerRequest");
        Ou = 0;
        Au = false;
        su = Hu;
          while true do
          local Bu = not Ru and Ou < 1.5;
            if not(Bu and yu()) then
            break;
          end;
            if xu and not Au then
            local xu, _u = pairs, D[18];
            Bu = I[118](_u());
              for _u, Zu in xu(I:Vy(Bu)) do
                if type(Zu) == "table" and Zu.Uid == Ku and Zu.State == "Dropped" and typeof(Zu.BottomCFrame) == "CFrame" then
                Au = true;
                _u = D[15];
                su = _u();
                  if su then
                    if(Zu.BottomCFrame.Position - su.Position).Magnitude > 6 then
                    local xu, _u = D[26], D[27];
                    xu(_u(Zu.BottomCFrame.Position + D[28](0, 3, 0)) * qu);
                  end;
                end;
                break;
              end;
            end;
            else
          end;
            if Mu < 3 then
            Mu += 1;
              task.spawn(function() local xu = D[22];
              xu("Egg", "CarryFieldEgg", Ku);
              Mu -= 1;
            end);
            else
          end;
          Bu = D[23];
          Ou = Ou + Bu();
        end;
        Qu:Disconnect();
        Qu = nil;
          if Ru then
          Au = D[21];
          Qu =(Au(Ku));
          else
          Qu = Ru;
        end;
          if not Qu then
          Au = D[20];
            if not(Au.stealChase(Ku, yu)) then
            return;
          end;
        end;
        Qu = D[23];
        cu =(Qu());
        continue;
      end;
      local Ku, yu, Qu = D[25], D[26], D[27];
      yu(Qu(nu.X - ou * math.min(Ku.pullSpd * Eu, 250,(nu.X - Cu.X) * ou), Uu, nu.Z +(vu - nu.Z) * 0.03) * qu);
      Qu = D[23];
      cu =(Qu());
    end;
  end;
  su = Hu;
end;
  if Yu == "Tween" then
    if su then
    tu = D[33];
    su.AssemblyLinearVelocity = tu;
  end;
end;
end;
  fu[51] = function(Ku, yu) local Cu = D[1];
  local vu, qu, tu = Cu.Character, os.clock() + 10, 0;
    while true do
    Cu = yu();
    local yu;
      if Cu then
      local Yu = D[1];
      yu = Yu.Character == vu;
      else
      yu = Cu;
    end;
    local Cu, vu = yu and os.clock() < qu;
      if Cu then
      yu = D[21];
      vu = not yu(Ku);
      else
      vu = Cu;
    end;
      if not vu then
      break;
    end;
    yu, vu = workspace:FindFirstChild(Ku), D[15];
    Cu = vu();
      if yu then
        if yu:IsA("Model") then
          if not Cu then
          return false;
        end;
        else
        return false;
      end;
      else
      return false;
    end;
    local Yu, cu = yu:GetPivot().Position, D[28];
    vu = cu(Yu.X - Cu.Position.X, 0, Yu.Z - Cu.Position.Z);
      if vu.Magnitude > 600 then
      return false;
    end;
    cu, yu = pairs, D[18];
    local nu = I[118](yu());
      for su, su in cu(I:Vy(nu)) do
        if type(su) == "table" then
          if su.Uid == Ku then
            if su.State == "Carried" then
            yu = D[1];
              if(tonumber(su.CarrierUserId) or 0) ~= yu.UserId then
              return false;
            end;
          end;
          break;
        end;
      end;
    end;
    yu = D[29];
      if yu() and vu.Magnitude > 8 then
      local cu, su, Eu = D[26], D[27], D[28];
      cu(su(Yu + Eu(0, 3, 0)));
      elseif vu.Magnitude > 2 then
      nu = D[20];
        if not(nu.agBusy) then
        local Yu, cu;
        Yu, cu, Cu.AssemblyLinearVelocity = D[44], D[28], vu.Unit * math.min(D[44]() * 0.95, vu.Magnitude / 0.05) + D[28](0, Cu.AssemblyLinearVelocity.Y, 0);
      end;
    end;
      if vu.Magnitude < 12 and tu < 2 then
      tu += 1;
        task.spawn(function() local Cu = D[22];
        Cu("Egg", "CarryFieldEgg", Ku);
        tu -= 1;
      end);
      else
    end;
    yu = D[23];
    yu();
  end;
  qu = D[21];
  return qu(Ku);
end;
Vu = D[20];
Vu.stealChase = fu[51];
local Ku;
fu[52] = Ku;
local Ku = I:Jy(11, 12, {[11] = D,[46] = D,[26] = D,[27] = D,[47] = D,[19] = fu,[21] = D,[32] = D,[48] = fu,[23] = D }, L, u, nil);
fu[49] = Ku;
local Ku = I:Jy(13, 14, {[20] = D,[21] = D,[23] = D,[1] = D,[24] = D,[15] = D,[47] = D,[28] = D,[43] = fu,[16] = D,[49] = fu,[11] = D,[46] = D,[50] = fu,[26] = D,[27] = D,[51] = fu,[32] = D,[22] = D,[40] = fu,[52] = fu,[41] = fu }, L, u, nil);
  local function yu(Cu) local vu = D[18];
    for qu, qu in pairs(vu()) do
      if type(qu) == "table" then
        if qu.Uid == Cu then
        return qu.State;
      end;
    end;
  end;
end;
  fu[52] = function(Cu, vu, qu, tu, Yu) if yu(Cu) == "Slot" then
  return false, "Egg went back to its nest";
end;
local cu = D[11];
cu("Taking the egg back");
local nu, su, Eu, ou, Qu, Uu, Au = os.clock() + 25, os.clock() + 1, 0, 0, 0, 0, tu;
cu = 0;
  while true do
  local Hu = D[21];
  local xu = Hu(Cu);
  if not((if xu then
  not xu
  else
    os.clock() < nu) and vu()) then
    break;
  end;
  Hu = D[1];
    if Hu.Character ~= qu then
    return false;
  end;
    if os.clock() >= Uu then
    Uu = os.clock() + 0.2;
    Hu = yu(Cu);
      if Hu == "Slot" then
      return false, "Egg went back to its nest";
    end;
      if Hu == "GuardCarried" then
      return false, "Guard is bringing it back";
    end;
    else
  end;
  xu = workspace:FindFirstChild(Cu);
    if xu then
      if xu:IsA("Model") then
      local yu, Uu, Ru = pcall(xu.GetBoundingBox, xu);
        if yu then
        Hu = D[28];
        Au = Hu(Uu.X, Uu.Y - Ru.Y / 2, Uu.Z);
        else
      end;
      else
    end;
    else
  end;
  Hu = D[28];
    if Hu(Au.X - tu.X, 0, Au.Z - tu.Z).Magnitude > 400 then
    return false, "Egg went back to its nest";
  end;
  Hu = D[15];
  xu = Hu();
    if xu and xu.Anchored then
    D[13](vu);
    else
      if Qu > 0 and os.clock() - Qu > 0.6 then
      Qu = 0;
        gu(Au, function() local yu = vu();
        local vu;
          if yu then
          local Uu = D[21];
          vu = not Uu(Cu);
          else
          vu = yu;
        end;
        return vu;
      end, 3, 3, 0.95);
      else
        if xu then
        Hu = D[8];
        local yu, vu, Uu, Ru = Hu(), D[26], D[27], D[28];
        vu(Uu(Au + Ru(0,(yu and yu.HipHeight or 2) + 1, 0)) * Yu);
      end;
    end;
  end;
    if os.clock() >= cu then
    cu = os.clock() + 0.15;
    local yu, vu = fireproximityprompt;
      if yu then
      Hu = fu[31];
      vu =(Hu(Au));
      else
      vu = yu;
    end;
      if vu then
        pcall(function() vu.HoldDuration = 0;
        fireproximityprompt(vu);
      end);
    end;
    else
  end;
    if Eu < 3 then
    Eu += 1;
      task.spawn(function() local yu = D[22];
      local vu, vu = yu("Egg", "CarryFieldEgg", Cu);
      Eu -= 1;
      vu = type(vu) == "string" and vu:lower() or "";
        if vu:find("gameplay area") then
          if Qu == 0 then
          Qu = os.clock();
        end;
        else
        Qu = 0;
      end;
        if vu:find("trusted") or vu:find("closer") then
          if ou == 0 then
          ou = os.clock();
        end;
        else
        ou = 0;
      end;
    end);
    else
  end;
    if ou > 0 then
      if os.clock() - ou > 4 then
      return false, "Server pulled you back";
    end;
  end;
    if os.clock() >= su then
    su = os.clock() + 1;
    xu, Hu = D[18], false;
      for yu, yu in pairs(xu()) do
      Hu = if type(yu) == "table" then
        if yu.Uid == Cu then
        yu.State ~= "Slot"
        else
        Hu
        else
        Hu;
      end;
        if not Hu then
        return false, "Egg went back to its nest";
      end;
      else
    end;
    Hu = D[23];
    Hu();
  end;
  cu = D[21];
    if not(cu(Cu)) then
    return false;
  end;
  Au = D[11];
  Au("Crossing into base");
    for yu = 1, 2, 1 do
    cu, qu, yu, nu = os.clock(), D[26], D[27], D[47];
    qu(yu(nu()) * Yu);
      while true do
      local vu, vu, qu = D[32], os.clock() - cu < 1.5 + D[32]() * 3 and fu[48] < cu;
        if vu then
        Au = D[21];
        qu =(Au(Cu));
        else
        qu = vu;
      end;
        if not qu then
        break;
      end;
      yu = D[23];
      yu();
    end;
      if fu[48] >= cu then
      return true;
    end;
    local vu = D[21];
      if not(vu(Cu)) then
      return nil;
    end;
    vu = D[11];
    vu("Not counted yet, crossing again");
    vu, yu = D[26], D[27];
    vu(yu(tu) * Yu);
    yu = 0;
      while true do
      vu = D[32];
        if not(yu < 0.3 + vu()) then
        break;
      end;
      local Cu = D[23];
      yu += Cu();
    end;
  end;
  return false;
end;
local yu, Cu, vu, qu, tu, Yu, cu, nu, su, Eu, ou = I:Jy(15, 16, {[1] = D,[15] = D,[20] = D,[16] = D,[13] = D,[10] = fu,[12] = fu,[11] = D,[26] = D,[27] = D,[23] = D,[28] = D,[53] = D,[34] = D,[21] = D,[22] = D,[43] = fu,[24] = D,[32] = D,[54] = D }, L, u, nil), { }, { }, { }, 0, { }, 0, false, { }, 0, D[20];
  ou.indexMissing = function() if os.clock() > Eu then
  Eu, su = os.clock() + 30, { };
  local Eu, ou, ou, Qu = next, D[34], type(D[34].Areas) == "table";
    if ou then
    local Uu = D[34];
    Qu = Uu.Areas.Directory;
    else
    Qu = ou;
  end;
  ou = Qu or { };
    for Uu, Au in Eu, ou, nil do
    Uu, Qu = ipairs, type(Au) == "table" and type(Au.DropTable) == "table" and Au.DropTable or { };
      for Eu, ou in Uu(Qu) do
      Eu = type(ou) == "table" and(ou[1] or ou.Category);
      local Qu = Eu and(v(Eu));
        if Qu then
          if(tonumber(ou[2] or ou.Weight) or 1) > 0 then
            if Qu.DontRoll then
              if Au.IndexIncludeDontRoll then
              su[Eu] = true;
            end;
            else
            su[Eu] = true;
          end;
        end;
      end;
    end;
  end;
    pcall(function() local Eu, ou = ipairs, I[118](require(X.Data.HalloweenIndex).GetSections());
      for Qu, Uu in Eu(I:Vy(ou)) do
      local Eu, ou = ipairs, Uu.Entries or { };
        for Uu, Uu in Eu(ou) do
        Qu = su;
        Qu[Uu.AssetId] = true;
      end;
    end;
  end);
end;
local Eu = D[67];
local ou, Qu = Eu(), { };
local Eu, Uu = ou and type(ou.Index) == "table" and ou.Index or { }, su;
  for su in next, Uu, nil do
    if Eu[su] ~= true then
    Qu[su] = true;
  end;
end;
return Qu;
end;
local su = { };
local Eu, ou = - 1, D[20];
  ou.limitedMissing = function() if os.clock() > Eu then
  Eu, su = os.clock() + 30, { };
  local Eu = { "Flurry Finch", "Glacier Claw", "Rime Ram", "Glacierfin", "Snowbreaker", "Whiteout Ryu", "Splinterfang", "Black Ice Lizard", "Iceroot Boar", "Bergbreaker", "Nightclaw", "Blackglass Wyvern", "Polar Waddle", "Quartzback", "Spectrum Prowler", "Boreal Coil", "Prismtusk", "Borealis Hydra" };
    for ou, ou in ipairs(Eu) do
      if v(ou) then
      su[ou] = true;
    end;
  end;
end;
local Eu = D[67];
local ou, Qu = Eu(), { };
local Eu, Uu = ou and type(ou.Index) == "table" and ou.Index or { }, su;
  for su in next, Uu, nil do
    if Eu[su] ~= true then
    Qu[su] = true;
  end;
end;
return Qu;
end;
local su = D[20];
  su.missAll = function() local su = D[25];
  local Eu, ou = su.placeIdx;
    if Eu then
    su = nil;
    su, ou = D[20], table.clone(D[20].indexMissing());
    else
    ou = Eu;
  end;
  Eu, su = ou or { }, D[25];
    if su.placeLim then
    local su, ou = next, D[20];
    local Qu, Uu = ou.limitedMissing();
      for ou in su, Qu, Uu do
      Eu[ou] = true;
    end;
  end;
  return Eu;
end;
  local function su() if os.clock() < cu then
  local Eu = Yu;
  return Eu;
end;
cu, Yu = os.clock() + 5, { };
local cu = D[67];
local Eu = cu();
  if not(Eu) then
  cu = Yu;
  return cu;
end;
local ou, Qu, Uu = type(Eu.Index) == "table" and Eu.Index or { }, { }, { "Inventory", "EggInventory" };
  for Au, Au in ipairs(Uu) do
    for Hu, Hu in next, type(Eu[Au]) == "table" and Eu[Au] or { }, nil do
      if type(Hu) == "table" then
      Qu[Hu.Category or Hu.AssetCategory or ""] = true;
    end;
  end;
end;
Eu = D[34];
cu, Uu = Eu.Areas, next;
Eu = type(cu) == "table" and cu.Directory or { };
  for Au, Hu in Uu, Eu, nil do
  cu, Au = ipairs, type(Hu) == "table" and type(Hu.DropTable) == "table" and Hu.DropTable or { };
    for Eu, Uu in cu(Au) do
    Eu = type(Uu) == "table" and(Uu[1] or Uu.Category);
    local cu = Eu and(v(Eu));
    local Au, xu = cu and(tonumber(Uu[2] or Uu.Weight) or 1) > 0;
      if Au then
      Uu = cu.DontRoll;
      xu = if Uu then
      Hu.IndexIncludeDontRoll
      else
      not Uu;
      else
      xu = Au;
    end;
      if xu then
        if ou[Eu] ~= true then
          if not(Qu[Eu]) then
          Yu[Eu] = true;
        end;
      end;
    end;
  end;
end;
ou = Yu;
return ou;
end;
wu = D[20];
wu.indexNeeds = su;
pu = D[20];
pu.pick = { };
hu = D[20];
hu.skip = { };
local pu, hu = {["Lowest value"] = "lo",["Best rarity"] = "r",["Best mutation"] = "mv", Biggest = "s", Closest = "near" }, { };
local Yu = workspace:FindFirstChild("AreaEggSlotsClient");
  local function cu(Eu) if Eu.State == "Dropped" or Eu.State == "Carried" then
  local ou = workspace:FindFirstChild(Eu.Uid) or Yu and Yu:FindFirstChild(Eu.Uid);
    local Yu, Qu = pcall(function() return ou:GetPivot().Position;
  end);
    if Yu then
      if Qu then
      return Qu;
    end;
  end;
end;
return Eu.BottomCFrame.Position;
end;
  local function Yu(Eu, ou, Qu, Uu, Au, Hu) local xu = hu[ou];
  if if xu then
  xu.r ~= Eu
  else
    not xu then
    xu = { r = Eu, e = Y(Eu) };
    hu[ou] = xu;
    else
  end;
  local Ru, Mu, Mu = xu.e, D[20], table.find(D[20].pick, ou);
  local xu, Ou = Mu and "pick" or Qu and Qu[Ru.cat] and "index" or Uu and(Uu(Ru));
    if xu then
    Ou = xu;
    else
    Uu = D[70];
    Ou = Uu(iu, Ru) and "filter";
  end;
  Qu, Uu = Mu ~= nil;
    if Qu then
    Uu = Qu;
    else
    xu = D[20];
    local iu = xu.skip[ou];
    local Bu = if iu then
    not iu
    else
    Ou;
      if Bu then
      iu = D[25];
      local _u = iu.zones;
      local iu = not _u;
        if _u then
        local _u = D[25];
        Uu = _u.zones[tostring(Eu.AreaId):gsub("%s", "")];
        else
        Uu = iu;
      end;
      else
      Uu = Bu;
    end;
  end;
  Ru.tg = Uu or false;
  Ru.kind = Ru.tg and Ou or nil;
  Qu, xu = Eu.State == "Carried" and tonumber(Eu.CarrierUserId);
    if Qu then
    Uu = D[1];
    xu = Qu ~= Uu.UserId;
    else
    xu = Qu;
  end;
  Ru.held = xu and g:GetPlayerByUserId(Qu) or nil;
  local iu, Uu, Bu, _u = cu(Eu), Ru.n, Ru.tg;
    if Bu then
    xu = D[20];
    _u =(100 -(xu.rank["Steal:" .. Ou] or 9)) * 1000 -(Mu or 0);
    else
    _u = Bu;
  end;
  xu, Qu = _u or 0, - Ru.v;
  Ru.Uid = ou;
  Ru.Pos = iu;
  Ru.Name = Uu;
  Ru.b = xu;
  Ru.lo = Qu;
    if Au == "near" then
    xu = nil;
      if Hu then
      Uu = D[28];
      xu = - Uu(Ru.Pos.X - Hu.X, 0, Ru.Pos.Z - Hu.Z).Magnitude;
      else
      xu = Hu;
    end;
    Ru.near = xu or 0;
  end;
    if Au == "mv" then
      if not(Ru.mv) then
      Ru.mv = #Ru.m > 0 and Ru.v / math.max(t(Ru.cat, Ru.s, { }), 1) or 1;
    end;
  end;
  return Ru;
end;
local iu = D[20];
  iu.atSafe = function(iu) local Eu = D[25];
    if Eu.dropSafe ~= true then
    return false;
    elseif type(iu) ~= "table" then
    return false;
    elseif iu.State == "Carried" then
    return false;
  end;
  Eu = workspace:FindFirstChild("AreaEggSlotsClient");
  local ou = Eu and Eu:FindFirstChild(tostring(iu.Uid)) or workspace:FindFirstChild(tostring(iu.Uid));
  Eu = ou and ou:IsA("Model") and ou:GetPivot().Position or typeof(iu.BottomCFrame) == "CFrame" and iu.BottomCFrame.Position;
  ou, iu = Eu ~= nil;
    if ou then
    local Qu;
    Qu, iu = D[24], Eu.X < D[24]().X + 50;
    else
    iu = ou;
  end;
  return iu;
end;
  local function iu(Eu, ou) local Qu, Uu = { }, os.clock();
  if if Eu then
  not Eu
  else
    H() <= 0 then
    tu = Uu;
    local Au = nu;
    local Hu, xu = not Au;
      if Au then
      xu = Hu;
      else
      local Ru = D[22];
      xu = Ru("Cycle", "IsNightPhase", V());
    end;
      if xu then
      nu, qu = true, { };
      Hu, Au = pairs, D[18];
      local xu = I[118](Au());
        for Au, Ru in Hu(I:Vy(xu)) do
          if type(Ru) == "table" then
            if Ru.Uid then
            Au = qu;
            Au[Ru.Uid] = true;
          end;
        end;
      end;
    end;
      if not(ou) then
      return Qu;
    end;
  end;
    if Uu - tu > 8 then
    nu = false;
  end;
  local nu = D[25];
  local Au, Hu = nu.index and su(), D[20];
  local su, xu = Hu.wantEgg, D[25];
  local Ru = pu[xu.order] or "v";
  nu, xu, Hu = Uu - tu > 8, { }, D[15];
  local tu = Hu();
  Hu = nil;
    if tu then
    local Mu = D[15];
    Hu = Mu().Position;
    else
    Hu = tu;
  end;
  local Mu, Ou = pairs, D[18];
  local Bu, _u = I[118](Ou()), 0;
    for Zu, Pu in Mu(I:Vy(Bu)) do
    Zu = type(Pu) == "table" and Pu.Uid;
    tu, Ou = type(Zu) == "string";
      if tu then
      local Bu, Fu = Pu.State == "Slot" or Pu.State == "Dropped" or Pu.State == "GuardCarried";
        if Bu then
        Fu = Bu;
        else
        local bu = D[20];
        Fu = Zu == bu.mgUid and Pu.State ~= "Carried" and Pu.State ~= "Claimed";
      end;
      Bu = nil;
        if Fu then
        Bu = Fu;
        else
        local bu;
          if Eu then
          local ru = D[20];
          bu = Zu == ru.curUid;
          else
          bu = Eu;
        end;
        Bu = bu and Pu.State == "Carried";
      end;
        if Bu then
        Ou = Bu;
        else
        local Bu, bu = Pu.State == "Carried";
          if Bu then
          Fu = tonumber(Pu.CarrierUserId);
          local ru;
            if Fu then
            ru = Fu;
            else
            local Fu = D[1];
            ru = Fu.UserId;
          end;
          local Fu = D[1];
          bu = ru ~= Fu.UserId;
          else
          bu = Bu;
        end;
          if bu then
          Bu = nil;
            if Eu then
            Bu = Eu;
            else
            local Fu = D[25];
            Bu = Fu.thief;
          end;
          local Fu;
            if Bu then
            Fu = Bu;
            else
            local Bu;
            Bu, Fu = D[20], table.find(D[20].pick, Zu);
          end;
            if Fu then
            Ou = Fu;
            else
            local Bu = D[20];
            local Fu = Zu == Bu.chaseUid;
              if Fu then
              Bu = nil;
              Bu, Ou = D[20], os.clock() -(D[20].chaseAt or 0) < 120;
              else
              Ou = Fu;
            end;
          end;
          else
          Ou = bu;
        end;
      end;
      else
      Ou = tu;
    end;
    local Bu, Fu = Ou and not Zu:find("^FirstAreaEgg") and typeof(Pu.BottomCFrame) == "CFrame";
      if Bu then
        if Eu then
        Fu = Eu;
        else
        local bu = D[20];
        Fu = not bu.atSafe(Pu);
      end;
      else
      Fu = Bu;
    end;
      if Fu then
      xu[Zu] = true;
      _u = if qu[Zu] then
      _u + 1
      else
      _u;
      local Fu, Fu = D[20], table.find(D[20].pick, Zu);
      Bu = nil;
        if Eu then
        Bu = Eu;
        else
        local bu;
          if Fu then
          bu = Fu;
          else
          local ru =(Cu[Zu] or 0) < Uu;
            if ru then
            local Im = D[25];
            bu = not(Im.dropSafe == true and(vu[Zu] or 0) >= Uu);
            else
            bu = ru;
          end;
        end;
        Bu = bu and(nu or not qu[Zu] or Fu);
      end;
        if Bu then
        Fu = Yu(Pu, Zu, Au, su, Ru, Hu);
          if Eu then
          Qu[#Qu + 1] = Fu;
          elseif Fu.tg then
          local qu = D[25];
            if qu.steal then
            Qu[#Qu + 1] = Fu;
            elseif Fu.kind == "wisp" then
            Qu[#Qu + 1] = Fu;
            elseif Fu.kind == "pick" then
            Qu[#Qu + 1] = Fu;
          end;
        end;
      end;
      else
    end;
  end;
    if ou then
    Ou = D[20];
    Ou.fieldFresh = _u <= 2;
  end;
    for qu in next, hu, nil do
      if not(xu[qu]) then
      hu[qu] = nil;
    end;
  end;
  Eu = D[20];
  Ou = #Eu.pick;
    for hu = Ou, 1, - 1 do
    tu = D[20];
      if not(xu[tu.pick[hu]]) then
      table.remove(D[20].pick, hu);
    end;
  end;
  nu, Mu = next, D[20];
  Eu = Mu.skip;
    for hu in nu, Eu, nil do
      if not(xu[hu]) then
      Hu = D[20];
      Hu.skip[hu] = nil;
    end;
  end;
    table.sort(Qu, function(hu, qu) if hu.b ~= qu.b then
    return hu.b > qu.b;
  end;
    if hu[Ru] ~= qu[Ru] then
    return hu[Ru] > qu[Ru];
  end;
  return hu.v > qu.v;
end);
return Qu;
end;
local hu = D[20];
  hu.sortKey = function() local hu = D[25];
  return pu[hu.order] or "v";
end;
local hu = D[20];
  hu.stealSort = function(hu) local qu = D[25];
  local tu = pu[qu.order] or "v";
    table.sort(hu, function(qu, Yu) if qu.b ~= Yu.b then
    return qu.b > Yu.b;
  end;
    if(qu[tu] or 0) ~=(Yu[tu] or 0) then
    return(qu[tu] or 0) >(Yu[tu] or 0);
  end;
  return qu.v > Yu.v;
end);
return hu;
end;
local hu;
local qu = 0;
  local function tu() if hu then
    if os.clock() - qu < 0.3 then
    local Yu = hu;
    return Yu;
  end;
end;
local Yu, nu, su = iu(false), os;
su, hu = nu.clock(), Yu;
qu = su;
nu = hu;
return nu;
end;
local qu = D[20];
  qu.fresh = function() hu = nil;
end;
local hu = D[20];
  hu.targetsSoon = function() return iu(false, true);
end;
local hu = D[20];
  hu.allEggs = function() return iu(true);
end;
Nu = D[20];
Nu.reach = Wu;
local hu = 115;
  pcall(function() hu = tonumber(require(X.Shared.Types.Eggs).MAX_INVENTORY) or hu;
end);
wu = D[20];
wu.bagMax = hu;
local wu = 0;
  local function iu() local qu = 0;
    for Yu in pairs(Q()) do
    qu += 1;
  end;
  local Yu = hu;
  return qu >= Yu;
end;
  local function hu(qu) if os.clock() - wu < 1 then
  return true;
end;
local Yu, nu = pairs, I[118](Q());
local su;
  for Eu, ou in Yu(I:Vy(nu)) do
    if type(ou) == "table" then
      if ou.Placement then
      else
      local Yu = D[20];
        if Yu.reserved[Eu] then
        else
        local Yu = D[20];
        local Qu, Uu = Yu.protect;
          if Qu then
          Yu = D[20];
          Uu = Yu.protect(Eu, ou);
          else
          Uu = Qu;
        end;
          if Uu then
          else
          Yu = Y(ou);
            if #Yu.m == 0 then
              if Yu.v < qu then
              Qu = D[25];
                if Yu.v <(Qu.bagMax or 1 / 0) then
                local ou = Yu.v;
                qu, su = ou, Eu;
                else
              end;
              else
            end;
            else
          end;
        end;
      end;
    end;
    else
  end;
end;
  if not(su) then
  return false;
end;
l("RE/PetSatchel/SellSelection", { Eggs = { su }, Assets = { } });
wu = os.clock();
nu = D[11];
nu("Sold a cheap egg to make room", "ok");
return true;
end;
local wu;
local qu = D[20];
  qu.bagCheck = function() wu = nil;
  local qu = D[25];
    if qu.bagSell then
      if iu() then
      hu(1 / 0);
    end;
  end;
end;
Vu = D[34];
  if Vu.Egg then
  Nu = D[34];
    if Nu.Egg.OwnerRefreshed then
    ku = D[34];
      d(ku.Egg.OwnerRefreshed, function(Vu) local ku = D[1];
        if Vu == ku.UserId then
        local Vu = D[25];
          if Vu.bagSell then
            if not(wu) then
            wu = true;
            task.defer(D[20].bagCheck);
          end;
        end;
      end;
    end);
  end;
end;
  function Tu.ready() if H() <= 0 then
  return nil;
  elseif(Tu.full or 0) > os.clock() then
  return nil;
end;
local Vu = tu()[1];
  if not(Vu) then
  return nil;
end;
local wu = D[20];
wu.stealNext = Vu.kind;
wu = D[20];
return wu.rank["Steal:" .. Vu.kind] or 9;
end;
local Vu = D[20];
  Vu.stealWants = function() local Vu = Tu.inq == true or D[4] == Tu;
  return Vu;
end;
  function Tu.want() local Vu = D[20];
  Vu.curUid = nil;
  Vu = H();
    if Vu <= 0 then
    tu();
    local wu = D[11];
    return wu("Waiting for daytime");
  end;
    if os.clock() - ju < 1.5 then
    return "wait";
  end;
    if(Tu.full or 0) > os.clock() then
    Vu = D[11];
    return Vu(Tu.fullTx or "Bag full, retrying soon", "warn");
  end;
  Vu = tu();
  Tu.empty = #Vu == 0 and(Tu.empty or os.clock()) or nil;
    if #Vu == 0 then
    local ju = D[11];
    return ju("No egg matches your targets");
  end;
  local ju, wu = ipairs;
    for ku, Nu in ju(Vu) do
      if Nu.held then
      ku = D[20];
        if ku.bat() then
        wu = Nu;
        break;
      end;
      else
      wu = Nu;
      break;
    end;
  end;
    if not(wu) then
    Vu = D[11];
    return Vu("Matching eggs are in other players' hands");
  end;
    if iu() then
    Vu = D[25];
      if Vu.bagSell then
        if hu(wu.v) then
        return "wait";
      end;
    end;
    Tu.full = os.clock() + 30;
    local iu, ku = D[11], D[25];
    return iu(ku.bagSell and "Bag is full, no cheaper egg to sell" or "Bag full, place or sell eggs", "warn");
  end;
  Vu, ju = D[20];
  ju, Vu.rank.Steal = D[20], D[20].rank["Steal:" .. wu.kind] or 9;
  return wu;
end;
  local function ju(Vu) local wu = D[18];
  local iu = wu();
    if type(iu[Vu]) == "table" then
    return iu[Vu];
  end;
    for wu, wu in pairs(iu) do
      if type(wu) == "table" then
        if wu.Uid == Vu then
        return wu;
      end;
    end;
  end;
end;
  local function Vu(wu) local iu = ju(wu);
  local ku, Nu = iu and iu.State == "Carried" and g:GetPlayerByUserId(tonumber(iu.CarrierUserId) or 0);
    if ku then
    iu = D[1];
    Nu = ku ~= iu;
    else
    Nu = ku;
  end;
  iu = Nu and ku.Character and ku.Character:FindFirstChild("HumanoidRootPart");
    if iu then
    return iu, ku;
  end;
  Nu = workspace:FindFirstChild(wu);
    if not Nu then
    return;
  end;
  wu, ku = ipairs, I[118](Nu:GetDescendants());
    for qu, Yu in wu(I:Vy(ku)) do
      if Yu:IsA("JointInstance") or Yu:IsA("WeldConstraint") or Yu:IsA("RigidConstraint") then
      iu, qu = ipairs, { Yu.Part0, Yu.Part1 };
        for wu, Yu in iu(qu) do
        local iu, qu = Yu and not Yu:IsDescendantOf(Nu) and Yu:FindFirstAncestorOfClass("Model");
          if iu then
          wu = D[1];
          qu = iu ~= wu.Character;
          else
          qu = iu;
        end;
        wu = qu and(g:GetPlayerFromCharacter(iu));
          if wu then
          return iu:FindFirstChild("HumanoidRootPart") or Yu, wu;
        end;
      end;
    end;
  end;
  ku = Nu:FindFirstChild("Hitbox", true);
  local wu, iu, qu, Yu, nu = ku and ku.Position or Nu:GetPivot().Position, ipairs, I[118](g:GetPlayers()), 40;
    for ku, su in iu(I:Vy(qu)) do
    ku = D[1];
    Nu = su ~= ku and su.Character and su.Character:FindFirstChild("HumanoidRootPart");
      if Nu then
        if(Nu.Position - wu).Magnitude < Yu then
        ku =(Nu.Position - wu).Magnitude;
        Yu, nu = ku, su;
        else
      end;
      else
    end;
  end;
    if nu then
    return nu.Character.HumanoidRootPart, nu;
  end;
end;
  local function wu(iu) local ku = ju(iu);
  local Nu, qu = ku and ku.State == "Carried";
    if Nu then
    iu = nil;
    iu, qu = D[1],(tonumber(ku.CarrierUserId) or 0) ~= D[1].UserId;
    else
    qu = Nu;
  end;
  return qu;
end;
local iu, ku = { }, D[20];
    ku.unblock = function() for ku, Nu in next, Cu, nil do
      if Nu - os.clock() <= 20 then
      Cu[ku] = nil;
    end;
  end;
  table.clear(iu);
end;
  local function ku(Nu, qu, Yu) local nu, su = Nu.Uid, D[1];
  local Eu, ou = su.Character, D[8];
  local Qu, Uu = ou(), D[25];
  su, ou = Uu.thief or Nu.kind == "pick";
    if su then
    ou = su;
    else
    Uu = D[20];
    ou = nu == Uu.chaseUid;
  end;
    if ou then
      if(iu[nu] or 0) > os.clock() then
      return false, "Taken by someone";
    end;
    else
    return false, "Taken by someone";
  end;
  ou = D[20];
    if not(ou.bat()) then
    return false, "No bat to take it back";
  end;
  Uu = D[20];
    if Uu.invisible() then
    su = D[11];
    su("Turning visible to take " .. Nu.Name .. " back");
    ou = D[20];
    ou.keepVis = os.clock() + 120;
    local Au = D[20];
      if Au.body(false) then
        if not(qu()) then
        return false, "visible";
      end;
      else
      return false, "visible";
    end;
  end;
    if D[13](qu) then
    su = D[14];
      if not(su(qu)) then
      return false, "Stuck on treadmill";
    end;
    else
    return false, "Stuck on treadmill";
  end;
  Uu, ou = Vu(nu), D[15];
  su = ou();
    if Uu then
      if su then
        if(Uu.Position - su.Position).Magnitude > 700 then
        ou = D[11];
        ou("Ragdoll jump to the carrier");
          mu(function() local Au = Vu(nu);
          local Hu;
            if Au then
            local xu;
            xu, Hu = D[28], Au.Position + D[28](0, 3, 0);
            else
            Hu = Au;
          end;
          return Hu;
        end, qu);
      end;
    end;
  end;
  su = D[20];
  su.godHunt = true;
  local Au;
  ou = D[61];
    local function Hu(xu) if Au then
    pcall(D[20].huntStep, Au[1], Au[2], xu);
  end;
end;
local xu, Ru, Mu = ou.PreSimulation:Connect(Hu), os.clock(), false;
Hu, ou = 0, 0;
  while true do
  su = qu();
  local Ou;
    if su then
    local Bu = D[1];
    Ou = Bu.Character == Eu;
    else
    Ou = su;
  end;
    if not(Ou and os.clock() - Ru < 90) then
    break;
  end;
  local Bu, _u = D[21], Mu;
    if Bu(nu) then
    Mu = true;
    break;
  end;
  Ou = ju(nu);
  if if Ou then
  Ou.State ~= "Carried"
  else
    not Ou then
    Mu = Ou ~= nil and(Ou.State == "Slot" or Ou.State == "Dropped");
    break;
  end;
  Ou, Bu = Vu(nu);
  local Vu, Zu = Ou and Bu;
    if Vu then
    local Pu = D[16];
    Zu = not Pu(Ou.Position);
    else
    Zu = Vu;
  end;
  Au = Zu and { Bu, Ou } or nil;
    if not Au and Qu then
    Qu.PlatformStand = false;
  end;
  Hu = Ou and 0 or Hu;
  Vu = D[11];
  Vu(Ou and(Au and("Chasing %s for %s"):format(Bu.DisplayName, Nu.Name) or "The carrier reached their base") or "Looking for the egg carrier");
  Vu = D[23];
  Zu = Vu();
    if Ou then
    else
    Hu += Zu;
      if Hu >= 3 then
      Mu, Uu = _u, Ou;
      break;
    end;
  end;
  ou = Ou and not Au and ou + Zu or 0;
    if ou > 1.5 then
    iu[nu] = os.clock() + 60;
    Mu, Uu = _u, Ou;
    break;
  end;
  Uu = Ou;
end;
Au = nil;
xu:Disconnect();
su = D[20];
su.godHunt = false;
  if Qu then
  Qu.PlatformStand = false;
end;
xu, ou = Mu and(qu());
  if xu then
  su = D[1];
  ou = su.Character == Eu;
  else
  ou = xu;
end;
  if ou then
    local function Vu(ou) local Au = D[11];
    Au(Nu.Name .. " went back to its nest, going for it");
    Nu.Pos = ou.BottomCFrame.Position;
    ou, Au = Wu(Nu, qu);
      if ou then
      return lu(nu, qu, Nu.Pos);
    end;
    return ou, Au;
  end;
  Qu = D[21];
  Uu, Hu = Qu(nu), ju(nu);
  if(if Uu then
  not Uu
  else
    Hu) and Hu.State == "Slot" then
    Uu =(Vu(Hu));
    else
      if Uu then
      else
        if Hu then
        su = D[11];
        su("The egg fell, taking it");
        local su, ou, Qu, Au = cu(Hu), D[26], D[27], D[28];
        ou(Qu(su + Au(0, 3, 0)));
        Uu =(lu(nu, qu, su));
        else
      end;
    end;
      if Uu then
      Eu = D[22];
      Eu("Egg", "DropFieldEgg", "PlayerRequest");
      xu = 0;
        while true do
        Ru = D[23];
        xu += Ru();
        Hu = ju(nu);
        local su = D[32];
          if xu > 1 + su() or not Hu or Hu.State ~= "Carried" then
          break;
        end;
      end;
        if Hu then
          if Hu.State == "Dropped" then
          local su;
          Uu, su = lu(nu, qu, cu(Hu)), ju(nu);
          Hu = su;
          else
        end;
        else
      end;
      local cu = D[21];
      Uu = if cu(nu) then
      Uu
      else
        if Hu then
          if Hu.State == "Slot" then
          Vu(Hu)
          else
          Uu
          else
          Uu;
          else
        end;
      end;
        if Uu then
        local Vu, cu = Ku(nu, qu);
          if not(Vu) then
            if qu() then
              if(Yu or 0) < 4 then
                if wu(nu) then
                return ku(Nu, qu,(Yu or 0) + 1);
              end;
            end;
          end;
        end;
        return Vu, cu;
      end;
    end;
    iu[nu] = math.max(iu[nu] or 0, os.clock() + 0.5);
    return false, Mu and "Could not take the fallen egg" or "The carrier got away with the egg";
  end;
    function Tu.run(Vu, iu) local Nu = D[20];
    Nu.stealKind = Vu.kind;
    Nu = D[20];
    Nu.flyY = nil;
    Nu = D[20];
    Nu.curArea = tostring(Vu.a);
    Tu.cv = Vu.v;
    Nu = D[20];
    Nu.curUid = Vu.Uid;
    Nu = D[20];
      if Nu.hud then
      local qu = D[20];
      qu.hud.Refresh();
    end;
    Nu = D[21];
    local qu = Nu();
    Nu = nil;
      if qu then
      local Yu = D[21];
      Nu = not Yu(Vu.Uid);
      else
      Nu = qu;
    end;
      if Nu then
      qu = D[22];
      qu("Egg", "DropFieldEgg", "PlayerRequest");
      local Yu = 0;
        while true do
        local cu = D[21];
          if not(cu() and Yu < 1.5) then
          break;
        end;
        cu = D[23];
        Yu += cu();
      end;
    end;
    qu = D[46];
    qu.cur = Vu.Name;
    qu = D[20];
      if qu.greenLight then
      Nu = D[20];
      Nu.greenLight(Vu.Uid, iu);
    end;
    qu = D[1];
    local Yu, cu, nu, su, Eu, ou = qu.Character, iu, false;
    Nu = D[25];
    local Qu, Uu = pu[Nu.order] or "v";
      local function pu() if not(Uu) then
      local Au = D[21];
        if not(Au()) then
          if os.clock() >=(Tu.bcAt or 0) then
          Tu.bcAt = os.clock() + 0.3;
          local Au = tu()[1];
            if Au then
              if Au.Uid ~= Vu.Uid then
                if not(Au.held) then
                  if Au.b > Vu.b then
                  Uu = Au;
                  elseif Au.b == Vu.b then
                    if Qu ~= "near" then
                      if(Au[Qu] or 0) >(Vu[Qu] or 0) then
                      Uu = Au;
                      elseif Au[Qu] == Vu[Qu] then
                        if Au.v > Vu.v then
                        Uu = Au;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
    local tu = if Uu then
    not Uu
    else
    iu();
    return tu;
  end;
  Nu = D[25];
  local tu, Qu = Nu.adminSteal;
    if tu then
    Qu = tu;
    else
    Nu = nil;
    Nu, Qu = D[20], Vu.Uid == D[20].mgUid;
  end;
    if Qu and(zu()) then
    su = yu(Vu, iu);
      if su then
      tu = fu[43];
        if tu() then
        vu[Vu.Uid] = os.clock() + 300;
      end;
      Nu, qu = D[11], fu[43];
      Nu(qu() and "Dropped " .. Vu.Name .. " at the safe zone" or "Stole " .. Vu.Name, "ok");
      return;
    end;
    local yu = D[21];
      if yu() then
      local Au = D[22];
      Au("Egg", "DropFieldEgg", "PlayerRequest");
    end;
      if iu() then
      yu = D[1];
        if yu.Character ~= Yu then
        return;
      end;
      else
      return;
    end;
    else
    local yu = D[25];
      if yu.adminSteal then
        iu = function() local yu = D[21];
          if not(yu()) then
            if zu() then
            nu = true;
            return false;
          end;
        end;
        return cu();
      end;
      else
    end;
  end;
  Nu = D[20];
  Nu.tpOv = nil;
  tu = D[20];
  Nu, Qu = tu.tpLost(Vu.Uid), D[20];
  local yu, Au, Hu, xu = Qu.tpCodium(), os.clock(), D[20], D[25];
  tu, Qu = xu.moveTo == "Teleport";
    if tu then
    xu = nil;
    xu, Qu = D[20], table.find(D[20].TZ, tostring(Vu.a)) ~= nil;
    else
    Qu = tu;
  end;
  tu = nil;
    if Qu then
    xu = nil;
    xu, tu = D[25], table.find(D[25].tpZones or { }, tostring(Vu.a)) ~= nil;
    else
    tu = Qu;
  end;
  Qu = nil;
    if tu then
    xu = D[15];
    Qu = xu() ~= nil;
    else
    Qu = tu;
  end;
  Hu.tpNow = Qu and not(yu and Nu >= 6);
  Hu, Qu, xu = D[20], D[20], D[20];
  qu, tu = xu.tpNow and yu and Nu >= 2;
    if qu then
    local Ru, Mu = Nu >= 5;
      if Ru then
      xu = D[20];
      Mu = xu.TPM[1];
      else
      Mu = Ru;
    end;
    Ru = nil;
      if Mu then
      Ru = Mu;
      else
      local Ou = D[20];
      local Bu = Ou.tpRapid();
        if Bu then
        Ou = D[20];
        Ru = Ou.TPM[2];
        else
        Ru = Bu;
      end;
    end;
      if Ru then
      tu = Ru;
      else
      Mu = D[20];
      tu = Mu.TPM[3];
    end;
    else
    tu = qu;
  end;
  Hu.tpOv, Qu.agForce = tu or nil, yu and Nu >= 5;
  Qu, Hu = yu and Nu >= 2;
    if Qu then
    xu = D[20];
    Hu = xu.tpOv or Nu >= 6;
    else
    Hu = Qu;
  end;
    if Hu then
    qu, tu, xu = D[11], Nu >= 6 and "Walk";
      if tu then
      xu = tu;
      else
      Qu = D[20];
      xu = Qu.tpOv;
    end;
    local Ru = D[20];
    qu("Lost " .. Nu .. " times, trying " .. xu ..(Ru.agForce and " with Anti Guard" or ""));
  end;
    if yu then
      if Nu >= 6 then
      xu = D[20];
      xu.tpFail[Vu.Uid][2] = os.clock();
    end;
  end;
    if Vu.held then
    Eu = "Taken by someone";
    else
    qu = D[20];
      if qu.tpNow then
      ou = true;
      xu, tu = Gu(Vu, pu);
        if tu == "grabbed" then
        su, Eu = Ku(Vu.Uid, iu);
        else
        su, Eu = xu, tu;
      end;
        if su then
        else
          if iu() then
          Qu = D[1];
            if Qu.Character == Yu then
              if wu(Vu.Uid) then
              local Gu, Ru = D[20], D[20];
              Gu.chaseUid, Ru.chaseAt = Vu.Uid, os.clock();
              su, Eu = ku(Vu, iu);
              else
                if Eu == "Dropped on the way" then
                Hu = fu[51];
                  if Hu(Vu.Uid, iu) then
                  su, Eu = Ku(Vu.Uid, iu);
                  else
                end;
                else
              end;
            end;
            else
          end;
          else
        end;
      end;
      local Gu = D[20];
      Gu.tpOv = nil;
      local Ru, Mu = if su then
      not su
      else
      yu;
        if Ru then
        Gu = D[20];
        Mu =(Gu.gotAt[Vu.Uid] or 0) >= Au;
        else
        Mu = Ru;
      end;
      Ru = Mu and ju(Vu.Uid);
      Mu = Ru and(Ru.State == "GuardCarried" or Ru.State == "Slot");
        if Mu then
        Gu = D[20];
        Gu.tpFail[Vu.Uid] = { Nu + 1, os.clock() };
      end;
      else
        for Gu = 1, 2, 1 do
        local Ru, Mu = Wu(Vu, pu);
          if Ru then
          su, Eu = Ru, Mu;
          break;
          elseif Mu == "Taken by someone" then
          su, Eu = Ru, Mu;
          break;
          else
          Gu = D[1];
            if Gu.Character ~= Yu then
            su, Eu = Ru, Mu;
            break;
            elseif iu() then
            local Wu = D[29];
              if not(Wu()) then
              su, Eu = Ru, Mu;
              break;
            end;
            else
            su, Eu = Ru, Mu;
            break;
          end;
        end;
        Gu = D[11];
        Gu("Knocked down, trying again");
        su, Eu = Ru, Mu;
      end;
        if su then
        local Wu = D[18];
          for Gu, Gu in pairs(Wu()) do
            if type(Gu) == "table" then
              if Gu.Uid == Vu.Uid then
                if Gu.State ~= "Slot" then
                  if Gu.State ~= "Dropped" then
                  local Wu, Gu = false, "Taken by someone";
                  su, Eu = Wu, Gu;
                  else
                end;
                else
              end;
              else
            end;
            else
          end;
        end;
        else
      end;
    end;
  end;
  qu = nil;
    if Uu then
    pu = D[21];
    qu = not pu();
    else
    qu = Uu;
  end;
    if qu then
    pu = D[11];
    pu("Better egg: " .. tostring(Uu.Name) .. ", switching");
    return;
  end;
    if Eu == "Taken by someone" then
    Nu, Hu = D[20], D[20];
    Nu.chaseUid, Hu.chaseAt = Vu.Uid, os.clock();
    su, Eu = ku(Vu, iu);
    else
      if su then
        if ou then
        else
        Qu, tu = lu(Vu.Uid, iu, Vu.Pos, true);
        Au, qu = nil;
          if Qu then
          Au, qu = Ku(Vu.Uid, iu);
          else
          Au, qu = Qu, tu;
        end;
          if Au then
          su, Eu = Au, qu;
          else
            if iu() then
              if wu(Vu.Uid) then
              yu, pu = D[20], D[20];
              yu.chaseUid, pu.chaseAt = Vu.Uid, os.clock();
              su, Eu = ku(Vu, iu);
              else
              su, Eu = Au, qu;
            end;
            else
            su, Eu = Au, qu;
          end;
        end;
      end;
      else
    end;
  end;
  xu = nil;
    if nu then
    Nu = D[21];
    xu = not Nu();
    else
    xu = nu;
  end;
    if xu then
      if cu() then
      Hu = D[1];
        if Hu.Character == Yu then
        tu = D[11];
        tu("Admin treadmill is up, switching to Instant steal");
        return Tu.run(Vu, cu);
      end;
    end;
  end;
  pu = D[21];
    if pu() then
    Nu = D[1];
      if Nu.Character == Yu then
        if not(su) then
        xu = fu[43];
          if not(xu()) then
          qu = D[22];
          qu("Egg", "DropFieldEgg", "PlayerRequest");
        end;
      end;
    end;
  end;
    if su then
    Hu = D[20];
      if Hu.chaseUid == Vu.Uid then
      Au = D[20];
      Au.chaseUid = nil;
    end;
  end;
    if not(su) then
    tu, qu, Qu = ju(Vu.Uid), 0;
      if ou then
      Hu = nil;
      Hu, Qu = D[25], tostring(D[25].tpDel):lower() ~= "walk";
      else
      Qu = ou;
    end;
      if Qu then
      qu = 12;
      else
        if tu then
          if tu.State == "GuardCarried" then
          pu = D[11];
          pu("Waiting for the guard to bring " .. Vu.Name .. " back");
        end;
      end;
    end;
      while iu() and qu < 12 do
      Au = ju(Vu.Uid);
        if Au then
          if not(Au.State == "GuardCarried") then
          break;
        end;
        else
        break;
      end;
      xu = D[23];
      qu += xu();
    end;
  end;
    if Eu == "visible" then
    return;
  end;
  qu, Au, Hu = Eu == "Egg went back to its nest", D[20], table.find(D[20].pick, Vu.Uid);
    if su then
      if Hu then
      table.remove(D[20].pick, Hu);
    end;
    yu, xu = D[11], fu[43];
    yu(xu() and "Dropped " .. Vu.Name .. " at the safe zone" or "Stole " .. Vu.Name, "ok");
    tu = fu[43];
    Nu = tu() and iu() and ju(Vu.Uid);
      if Nu then
        if Nu.State == "Dropped" then
        vu[Vu.Uid] = os.clock() + 300;
      end;
    end;
    elseif Eu == nil and su == nil then
    pu = D[11];
    pu("Sent " .. Vu.Name .. " home", "ok");
    else
    Qu = iu();
    local ju;
      if Qu then
      local fu = D[1];
      ju = fu.Character == Yu;
      else
      ju = Qu;
    end;
      if ju and(G()) then
        if Eu == "The carrier got away with the egg" then
        local ju = D[20];
        ju.chaseUid = nil;
        elseif Eu == "No bat to take it back" then
        local ju = D[20];
        ju.chaseUid = nil;
      end;
        if Eu == "No bat to take it back" then
        Cu[Vu.Uid] = os.clock() + 20;
      end;
      Tu.fullTx = nil;
        if Eu == "Pet bag is full" then
        Tu.full = os.clock() + 30;
        Tu.fullTx = "Pet bag is full, sell or fuse pets to steal again";
        elseif Eu == "Bag is full" then
        local ju = D[25];
          if ju.bagSell and hu(Vu.v) then
          Cu[Vu.Uid] = nil;
          else
          Tu.full = os.clock() + 30;
        end;
      end;
      local ju = D[11];
      ju((Eu or "Steal failed") .. " - " .. Vu.Name, "warn");
        if qu and os.clock() >=(Tu.pingAt or 0) then
        ju = 0;
          for fu = 1, 10, 1 do
          fu = D[23];
          ju += fu();
        end;
          local fu, pu, Wu = 10 / math.max(ju, 0.001), pcall(function() return z("Stats").Network.ServerStatsItem["Data Ping"]:GetValue();
        end);
        local ju = pu and Wu;
          if ju then
          Wu = ju;
          else
          pu = D[32];
          Wu = pu() * 1000;
        end;
          if Wu > 300 then
          Tu.pingAt = os.clock() + 60;
          c("High ping: egg went back to nest",("Your ping is %d ms. Hop to a server with lower ping."):format(Wu), "err");
          elseif fu < 15 then
          Tu.pingAt = os.clock() + 60;
          c("Low FPS: egg went back to nest",("You run at %d FPS. Turn on Low graphics or close other apps."):format(fu), "err");
        end;
      end;
    end;
  end;
end;
end)
