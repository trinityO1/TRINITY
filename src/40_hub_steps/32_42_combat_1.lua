-- hub step 32  42_combat#1  (e107_91.lua line 17540, 12656 chars)
S("42_combat#1", function() local L, K, N, o, U, x = Xu.Combat, D[25], D[25], D[25], D[25], D[25];
  K.skipFr = true;
  N.hitLead = - 275;
  o.hitSweep = 60;
  U.hitMax = 750;
  x.chase = 400;
  local R, ju, Du = 0, 0, 0;
    local function zu(Su, Tu) local fu = D[1];
      if Su == fu then
      return;
      elseif Su.Parent ~= g then
      return;
    end;
    fu = Su.Character;
    local pu, Wu = fu and(fu:FindFirstChildOfClass("Humanoid")), fu and(fu:FindFirstChild("HumanoidRootPart"));
      if pu then
        if Wu then
          if pu.Health <= 0 then
          return;
          elseif fu:GetAttribute("IsTrapped") then
          return;
          elseif Su:GetAttribute("InBossArena") then
          return;
          else
          local fu = D[16];
            if fu(Wu.Position) then
            return;
          end;
        end;
        else
        return;
      end;
      else
      return;
    end;
      if not(Tu) then
        if(tonumber(Su:GetAttribute("RagdollEndTime")) or 0) > V() then
        return;
      end;
    end;
    return Wu;
  end;
    local function Su(Tu) if Tu then
    else
    local fu = D[20];
    local pu, pu = fu.bat();
    Tu = pu;
  end;
  return(17 +(Tu or 0)) *(workspace:GetAttribute("DragonEggEventActive") and 2.5 or 1) - 1;
end;
  local function Tu(fu, pu) if workspace:GetAttribute("PvPDisabled") then
  return;
end;
local Wu = D[20];
local lu, Gu = Wu.bat();
Wu = D[15];
local Vu, Ku = Wu(), Su(Gu);
  if lu then
    if Vu then
    Gu = D[20];
      if not(Gu.needBody()) then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
Gu = D[8];
local hu, wu = Gu(), D[1];
  if lu.Parent ~= wu.Character then
    if hu then
    pcall(hu.EquipTool, hu, lu);
  end;
end;
Wu = D[1];
  if lu.Parent ~= Wu.Character then
  return;
end;
wu = D[20];
  if wu.scrambler(lu) then
    if os.clock() - Du > 0.3 then
    Du = os.clock();
    pcall(lu.Activate, lu);
  end;
  return;
end;
wu = D[20];
  if wu.raygun(lu) then
  Wu = D[20];
    if Wu.wReady(lu) then
      if(pu.Position - Vu.Position).Magnitude < 19 then
        if os.clock() - Du > 0.3 then
        Du = os.clock();
        pcall(lu.Activate, lu);
      end;
    end;
  end;
  return;
end;
Gu = D[32];
wu, Wu = Gu(), Vu.Position - Vu.AssemblyLinearVelocity * 0.18;
  if(pu.Position + pu.AssemblyLinearVelocity * wu - Wu).Magnitude > Ku then
    if(pu.Position - Wu).Magnitude > Ku then
    return;
  end;
end;
  if V() <(tonumber(lu:GetAttribute("CooldownEndTime")) or 0) - wu * 0.5 then
  return;
end;
  if os.clock() - ju < math.max(0.12, wu * 1.5) then
  return;
end;
ju = os.clock();
R += 1;
pu = D[1];
l("RE/BatSwing/Trigger", fu,("%d:%d:%d"):format(pu.UserId, R, math.floor(V() * 1000)));
pcall(lu.Activate, lu);
end;
local R = D[20];
  R.chase = function(R, ju) local Du, fu = zu(R, ju), D[15];
  local pu, Wu = fu(), D[8];
  ju = Wu();
    if Du then
      if pu then
        if not ju then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  ju.PlatformStand = true;
  Wu, fu, ju = D[32], D[28], Du.Position + Du.AssemblyLinearVelocity *(D[32]() + 0.2) + D[28](0, 1.5, 0);
  local fu, Wu = Du.AssemblyLinearVelocity +(ju - pu.Position) / 0.12, D[25];
    if fu.Magnitude > Wu.chase * 1.8 then
    ju = nil;
    ju, fu = D[25], fu.Unit * D[25].chase * 1.8;
    else
  end;
  ju = nil;
  ju, pu.CFrame = D[28], CFrame.lookAt(pu.Position, D[28](Du.Position.X, pu.Position.Y, Du.Position.Z));
  Wu = D[33];
  pu.AssemblyLinearVelocity = fu;
  pu.AssemblyAngularVelocity = Wu;
  Tu(R, Du);
  return true;
end;
K, U = setmetatable, { __mode = "k" };
local R, ju = K({ }, U), D[20];
  ju.huntStep = function(ju, Du, fu) local pu = D[15];
  local Wu, lu = pu(), D[8];
  pu = lu();
    if Wu then
      if not pu then
      return;
    end;
    else
    return;
  end;
  pu.PlatformStand = true;
  pu = R[ju] or { };
  R[ju] = pu;
  local R, R = D[28], Du.AssemblyLinearVelocity * D[28](1, 0, 1);
  pu.s = pu.s and pu.s:Lerp(R, 0.25) or R;
    if pu.s.Magnitude > 1 then
    pu.hd =(pu.hd and pu.hd:Lerp(pu.s.Unit, 0.25) or pu.s.Unit).Unit;
  end;
  local Gu, Vu, Vu, Ku, hu = pu.s.Magnitude, D[28],(Wu.Position - Du.Position) * D[28](1, 0, 1), pu.hd;
    if Ku then
    hu = Ku;
    else
    R = Vu.Magnitude > 0.1 and Vu.Unit;
      if R then
      hu = R;
      else
      lu = D[28];
      hu =(lu(0, 0, 1));
    end;
  end;
  R, lu = D[32], D[25];
  local wu, yu, iu = Du.Position + pu.s *(R() + 0.38 + lu.hitLead / 1000), Gu > 1 and pu.s.Unit * 3.6;
    if yu then
    iu = yu;
    else
    lu = D[33];
    iu = lu;
  end;
  lu, R = wu + iu, D[28];
  wu = R(- hu.Z, 0, hu.X);
  wu = if wu:Dot(Wu.Position - lu) < 0 then
  - wu
  else
  wu;
  yu = os.clock() * 2 * 3.141592653589793;
  local ku, ku, ku, Cu = D[25], D[28], lu + hu *(math.sin(yu / 1.1) * 0.5 + 0.5) * math.max(5, math.min(Su() * 0.7, 6 + Gu * 0.07)) * D[25].hitSweep / 100 + wu *(Gu < 35 and 3 or 1.5) + D[28](0, math.sin(yu / 0.8) * 2.5, 0), D[29];
  iu, R = Cu() and 1500 or Vu.Magnitude > 60 and 1000;
    if iu then
    R = iu;
    else
    wu, lu, Vu = nil;
    wu, lu, Vu, R = D[25], D[25], D[25], math.min(D[25].chase + Gu, math.max(D[25].chase, D[25].hitMax));
  end;
  iu = pu.s +(ku - Wu.Position) / math.max(0.12, fu);
  iu = if iu.Magnitude > R then
  iu.Unit * R
  else
  iu;
  Ku, Gu = D[28],(Du.Position - Wu.Position) * D[28](1, 0, 1);
    if Gu.Magnitude > 0.05 then
    Wu.CFrame = CFrame.lookAt(Wu.Position, Wu.Position + Gu.Unit);
  end;
  R, pu = D[28];
  pu, Wu.AssemblyLinearVelocity = D[33], iu + R(0, workspace.Gravity * fu * 0.5, 0);
  Wu.AssemblyAngularVelocity = pu;
  Tu(ju, Du);
end;
o, x = setmetatable, { __mode = "k" };
local R = o({ }, x);
    local function o(ju) task.spawn(function() local Du, Du, Du, fu = D[1], D[1], pcall(D[1].IsFriendsWith, D[1], ju.UserId);
    R[ju] = Du and fu;
  end);
end;
Ju("friends", g.PlayerAdded, o);
  for ju, ju in ipairs(g:GetPlayers()) do
  o(ju);
end;
  local function ju(Du) local fu = D[25];
  return not(fu.skipFr and R[Du]);
end;
  local function R(Du, fu) local pu = D[15];
  local Wu, lu = pu(), Du or 1 / 0;
    if not(Wu) then
    return;
  end;
  Du, pu = nil;
    for Gu, Vu in ipairs(g:GetPlayers()) do
    Gu =(if fu then
    fu[Vu]
    else
    not fu) and ju(Vu) and zu(Vu);
      if Gu then
        if(Gu.Position - Wu.Position).Magnitude < lu then
        local ju =(Gu.Position - Wu.Position).Magnitude;
        lu, Du, pu = ju, Vu, Gu;
        else
      end;
      else
    end;
  end;
  return Du, pu;
end;
local ju = 0;
local Du = Lu({ name = "Combat", mover = true, gap = 0.5, pri = 7, soft = true });
local zu, fu, pu = B("hitSt", L:Text("Hit Status", "Idle")), { };
  local function Wu(lu, Gu) if lu.Value then
  local Vu = D[25];
    if Vu.invis then
      O("hg" .. Gu, function() lu:Set(false);
    end);
    c(Gu, "Turn off Invisibility first, both cannot be on at the same time");
    return true;
  end;
end;
end;
    local function lu(Gu) for Vu, Vu in ipairs(fu) do
      if Vu ~= Gu then
        if Vu.Value then
        Vu:Set(false);
      end;
    end;
  end;
end;
local Gu = { "Nearest player", "Egg holders", "Chosen player" };
  local function Vu() local Ku, hu = D[25], D[25];
  Ku.combat = false;
  hu.hitWho = nil;
  hu = ipairs;
    for wu, yu in hu(fu) do
      if yu.Value then
        if wu <= 3 then
        local hu, yu = D[25], D[25];
        hu.combat, yu.hitWho = true, Gu[wu];
      end;
    end;
  end;
  Ku = D[25];
    if not(Ku.combat) then
    uu(Du);
  end;
  Z();
end;
U = { "Auto Hit Nearest Player", "Auto Hit Egg Holders", "Auto Hit Specific Player" };
  for Z, Gu in ipairs(U) do
  local Ku;
    Ku = L:Toggle(Gu, false, function(hu) if Wu(Ku, Gu) then
    return;
  end;
    if hu then
    lu(Ku);
  end;
  Vu();
end);
fu[Z] = Ku;
end;
  local function Z() local Gu, Vu, Ku = { }, ipairs, I[118](g:GetPlayers());
    for hu, wu in Vu(I:Vy(Ku)) do
    hu = D[1];
      if wu ~= hu then
      Gu[#Gu + 1] = wu.Name;
    end;
  end;
  table.sort(Gu);
  return #Gu > 0 and Gu or { "No Players" };
end;
  L:Dropdown("Hit Player", Z, nil, function(Gu) pu = Gu;
end, false, nil, fu[3]);
local Gu;
  Gu = L:Toggle("Hit Aura", false, function(Vu) if Wu(Gu, "Hit Aura") then
  return;
end;
  if Vu then
  lu(Gu);
end;
local Wu = D[25];
Wu.aura = Vu;
  Ju("aura", Vu and e, function() if os.clock() - ju < 0.05 then
  return;
  elseif D[4] then
    if D[4].name == "Steal" then
    return;
    elseif D[4].name == "Bloom" then
    return;
  end;
end;
ju = os.clock();
local ju, Wu = R(Su() + 6);
  if ju then
  Tu(ju, Wu);
end;
end);
end);
fu[4] = Gu;
Z = D[20];
K, x, o = D[20], b(Z.ownedWeapons, D[20].weaponIcon);
  local function K(Z) local ju = D[25];
  ju.weap = nil;
  ju = ipairs;
    for Su, Tu in ju(Z) do
      if Su <= 2 then
      local Z, ju = D[25], D[25];
      Z.weap = ju.weap or { };
      ju, Z = D[25];
      Z, ju.weap[D[20].weaponId[Tu] or Tu] = D[20], true;
    end;
  end;
end;
U = L:Dropdown("Swap Weapons", x, { }, K, true, "Pick up to 2 weapons you own to switch between while hitting (empty = best bat only)");
o(U);
N = D[25];
N.swapT = 0.35;
  L:Slider("Weapon 1 Hold", 0.2, 1.5, 0.3, function(K) local N = D[25];
  N.swapT = K;
end, "s", 0.01, nil, U);
  L:Slider("Weapon 2 Hold", 0.2, 1.5, 0.4, function(K) local N = D[25];
  N.swapT2 = K;
end, "s", 0.01, nil, U);
U = L:Label("Chase Settings", "Chase Settings");
r(L, "Hit Tween Speed", "chase", 100, 1000, 400, "studs/s", 10, nil, nil, U);
r(L, "Hit Max Speed", "hitMax", 100, 1000, 750, "studs/s", 10, nil, nil, U);
r(L, "Hit Lead", "hitLead", - 400, 100, - 275, nil, 1, nil, "Stand further ahead of the target (+) or closer to them (-)", U);
r(L, "Hit Sweep", "hitSweep", 0, 250, 60, "%", 1, nil, "How far you move back and forth in front of the target", U);
  L:Button("Add/Remove Hits On Quick Bar 2", "Add", function() local L, K = M:State("Quick Pinned Features", { }), M:State("Quick Pin Groups", { });
  local N, o, U, x, Z, ju = table.clone(type(L.Value) == "table" and L.Value or { }), table.clone(type(K.Value) == "table" and K.Value or { }), { }, ipairs, { fu[1], fu[2], Gu }, true;
    for Su, Su in x(Z) do
    U[#U + 1] = Su.Path;
    ju = if table.find(N, Su.Path) then
      if tonumber(o[Su.Path]) == 2 then
      ju
      else
      false
      else
      false;
    end;
      for x, Z in ipairs(U) do
      x = table.find(N, Z);
        if ju then
          if x then
          table.remove(N, x);
        end;
        o[Z] = nil;
        else
          if not x then
          N[#N + 1] = Z;
        end;
        o[Z] = 2;
      end;
    end;
    K.Value = o;
    L:Set(N);
  end, "Pin or unpin the hit toggles on Quick Bar 2", "Done!");
  local L = Lu({ name = "HitInfo", gap = 1, info = true });
    L.on = function() return au("Player");
  end;
    L.fn = function() local L, K = D[4] == Du and "Chasing";
      if L then
      K = L;
      else
      local N = D[25];
      K = N.combat and "Looking for a target";
    end;
    L = nil;
      if K then
      L = K;
      else
      local K = D[25];
      L = K.aura and "Hit Aura on";
    end;
    zu(L or "Idle");
  end;
    local function L() local K, N, o = { }, pairs, D[18];
    local U = I[118](o());
      for x, Z in N(I:Vy(U)) do
      x, o = type(Z) == "table" and Z.State == "Carried" and tonumber(Z.CarrierUserId);
        if x then
        Z = D[1];
        o = x ~= Z.UserId;
        else
        o = x;
      end;
      Z = o and(g:GetPlayerByUserId(x));
        if Z then
        K[Z] = true;
      end;
    end;
    return K;
  end;
    local function K() local N = D[25];
      if N.hitWho == "Egg holders" then
      return R(nil, L());
    end;
    N = D[25];
      if N.hitWho == "Chosen player" then
      local L = pu and g:FindFirstChild(pu);
      return L and R(nil, {[L] = true });
    end;
    return R();
  end;
    Du.on = function() local L = D[25];
    return L.combat;
  end;
    Du.want = function() return K();
  end;
    Du.run = function(L, N) local o = D[20];
      if o.needBody() then
        if D[13](N) then
        local U = D[14];
          if not(U(N)) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    o = os.clock();
      while N() do
        if os.clock() - o > 0.3 then
        o, L = os.clock(), K();
          if not(L) then
          break;
        end;
        else
      end;
      local K = D[20];
        if not(K.chase(L)) then
        break;
      end;
      K = D[23];
      K();
    end;
    N = D[8];
    o = N();
      if o then
      o.PlatformStand = false;
    end;
  end;
end)
