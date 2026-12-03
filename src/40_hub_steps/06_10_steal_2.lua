-- hub step 6  10_steal#2  (e107_91.lua line 4949, 9070 chars)
S("10_steal#2", function() local ju = { };
  local fu = D[20];
  local pu, Wu, lu = fu.stealSec, M:State("Anti Guard Enabled", false), D[25];
  lu.antiGuard = Wu.Value == true;
    lu, fu = Wu.Value, function(Gu) if Wu.Value == true ~= Gu then
    Wu:Set(Gu);
  end;
end;
local Gu = pu:Toggle("Anti Guard", lu == true, fu);
  Wu.ls = { function(fu) local Vu = D[25];
  Vu.antiGuard = fu == true;
  Vu = D[25];
    if Gu.Value ~= Vu.antiGuard then
    fu = D[25];
    Gu:Set(fu.antiGuard);
  end;
  Vu = D[20];
    if Vu.hud then
    fu = D[20];
    fu.hud.Sync();
  end;
end
};
lu = D[20];
lu.agT = Wu;
local fu;
  fu = P(pu, "Drop Eggs At Safe Zone", "dropSafe", false, function(pu) if pu then
    if M.busy then
    return;
    elseif not(M.ready) then
    return;
  end;
  else
  return;
end;
  M:Dialog({ Title = "Drop Eggs At Safe Zone", Warn = "WARNING", Body = "Eggs will be dropped in front of the safe zone. They will NOT be stolen into your base.", Cancel = "Cancel", Accept = "Turn On", no = function() fu:Set(false);
end
});
end);
  local function fu(pu) return pu > 0 and(math.random() * 2 - 1) * pu or 0;
end;
local pu, Wu = { }, D[33];
pu.off = Wu;
pu.freeze = true;
pu.hop = 0;
pu.hold = 0;
pu.steps = { { 0 }, { 1.27, true } };
pu.rel = 1.52;
pu.busy = 2.5;
local Wu, lu, Gu = false, false, { since = 0 };
ju[62] = Wu;
  ju[60] = function() local Wu, Vu, Ku, hu = ipairs, { }, { }, D[28];
  I:ly(Ku, 0, "GearGiver_Slap", "Podium", hu(- 16.415, 21.072, - 6.106));
  local hu, wu = { }, D[28];
  I:ly(hu, 0, "World", "Machines", "RiftMachine", "Rift", "Meshes/VoidPortal_Cube.003", wu(- 26.776, 1.75, 18.665));
  I:ly(Vu, 0, Ku, hu);
    for hu, hu in Wu(Vu) do
    wu = workspace;
      for Wu = 1, #hu - 1, 1 do
      wu = wu and wu:FindFirstChild(hu[Wu]);
    end;
      if wu then
        if wu:IsA("BasePart") then
        return wu.CFrame:PointToWorldSpace(hu[#hu]);
      end;
    end;
  end;
  Ku = D[28];
  return Ku(528.7, 70.57, - 364.11);
end;
  ju[59] = function(Wu) local Vu = D[54];
  local Ku = Vu("Areas", "SeparationLine");
    if Ku then
      if not(Ku:IsA("BasePart")) then
      return;
    end;
    else
    return;
  end;
  local hu, wu = Ku.CFrame, D[28];
  local yu, yu = D[28], wu(0, 1, 0):Cross(Ku.Size.X >= Ku.Size.Z and hu.RightVector or hu.LookVector) * D[28](1, 0, 1);
    if yu.Magnitude <= 0.001 then
    return;
  end;
  yu = yu.Unit;
  Vu, Ku = hu.Position +((Wu - hu.Position):Dot(yu) >= 0 and - yu or yu) * 8, D[28];
  return Ku(Vu.X, Wu.Y + 0.5, Vu.Z);
end;
  ju[57] = function() return pu;
end;
  ju[58] = function(pu) if pu.hop <= 0 then
    if pu.hold <= 0 then
    return pu.steps, pu.rel;
  end;
end;
local Wu, Vu, Ku = { }, 0, 0;
  for hu, wu in ipairs(pu.steps) do
  Vu, Ku = math.max(Vu + math.max(wu[1] - Ku, 0) + fu(wu[2] and pu.hold or pu.hop), 0), wu[1];
  Wu[hu] = { Vu, wu[2] };
end;
return Wu, Vu + math.max(pu.rel - Ku, 0);
end;
local fu;
ju[63] = fu;
local fu = D[20];
  fu.place = function(...) local fu = ju[63];
  return fu(...);
end;
  ju[63] = function(fu, pu, Wu, Vu) pcall(fu.PivotTo, fu, D[27](Wu));
    if(pu.Position - Wu).Magnitude > 3 then
      pcall(function() local Ku = D[27];
      pu.CFrame = Ku(Wu);
    end);
  end;
    if not(Vu) then
    return;
  end;
  local pu, Wu = ipairs, I[118](fu:GetDescendants());
    for fu, fu in pu(I:Vy(Wu)) do
      if fu:IsA("BasePart") then
        pcall(function() local pu, Wu = D[33], D[33];
        fu.AssemblyLinearVelocity = pu;
        fu.AssemblyAngularVelocity = Wu;
      end);
    end;
  end;
end;
  ju[65] = function() local fu = D[15];
  local pu = fu();
    for fu, fu in ipairs(pu and workspace:GetChildren() or { }) do
      if fu:IsA("Model") and fu:FindFirstChild("Hitbox") then
        for Wu, Wu in ipairs(fu:GetDescendants()) do
          if Wu:IsA("JointInstance") or Wu:IsA("WeldConstraint") or Wu:IsA("RigidConstraint") then
            if Wu.Part0 == pu then
            return fu;
            elseif Wu.Part1 == pu then
            return fu;
          end;
        end;
      end;
    end;
  end;
end;
  local function fu() local pu = Gu.dis;
    if not pu then
    return;
  end;
  Gu.dis = nil;
  local Wu, Wu = D[61], D[61];
  pcall(D[61].UnbindFromRenderStep, D[61], "VenyxAG");
  pu.beat:Disconnect();
    pcall(function() pu.cam.CameraType = pu.type == Enum.CameraType.Scriptable and Enum.CameraType.Custom or pu.type;
  end);
  local pu = D[20];
  pu.camScr = false;
  pu = D[20];
  pu.camHome();
end;
  ju[64] = function() local pu = workspace.CurrentCamera;
    if not pu or Gu.dis then
    return;
  end;
  local Wu = { cam = pu };
  Wu.type = pu.CameraType;
  Wu.cf = pu.CFrame;
  local Vu = D[20];
  Gu.dis = Wu;
  Vu.camScr = true;
      local function Ku() pcall(function() pu.CameraType = Enum.CameraType.Scriptable;
      pu.CFrame = Wu.cf;
    end);
  end;
  Ku();
  local pu, pu = D[61], D[61];
  pcall(D[61].BindToRenderStep, D[61], "VenyxAG", Enum.RenderPriority.Last.Value + 1, Ku);
  Vu = D[61];
  Wu.beat = Vu.Heartbeat:Connect(Ku);
end;
  ju[55] = function() fu();
  local fu = D[8];
  local pu = fu();
    if pu and pu.PlatformStand then
      pcall(function() pu.PlatformStand = false;
    end);
  end;
  fu = D[20];
  fu.agBusy = false;
end;
local fu, pu = I:Jy(17, 18, {[1] = D,[15] = D,[8] = D,[20] = D,[55] = ju,[56] = D,[57] = ju,[58] = ju,[59] = ju,[60] = ju,[61] = D,[33] = D,[62] = ju,[63] = ju,[64] = ju,[54] = D,[65] = ju }, L, u, nil), D[20];
  pu.agKick = function() local pu = D[20];
    if pu.agBusy then
    return;
    elseif not D[56] then
    return;
  end;
  local pu, Wu = D[20], D[20];
  pu.agBusy, Gu.since, Wu.agAt = true, os.clock(), os.clock();
    task.spawn(function() if not(pcall(fu, os.clock())) then
    local fu = ju[55];
    fu();
  end;
end);
end;
local fu, pu, Wu = false, false, false;
  local function Vu() local Ku = D[25];
  local hu, wu = Ku.antiGuard;
    if hu then
    wu = hu;
    else
    Ku = D[20];
    wu = Ku.agForce and D[4] == Tu;
  end;
  Ku = nil;
    if wu then
    hu = D[20];
    local yu, iu = hu.tpNow;
      if yu then
      local ku = D[25];
      iu = ku.steal;
      else
      iu = yu;
    end;
    yu = nil;
      if iu then
      local ku = D[20];
      yu = ku.tpCodium();
      else
      yu = iu;
    end;
    Ku = not yu;
    else
    Ku = wu;
  end;
  wu = nil;
    if Ku then
    hu = D[20];
    wu = not hu.agBusy;
    else
    wu = Ku;
  end;
  hu = nil;
    if wu then
    Ku = D[20];
    hu = not Ku.rag;
    else
    hu = wu;
  end;
  wu = nil;
    if hu then
    local yu, iu = D[4];
      if yu then
      Ku = D[4].name ~= "Steal";
        if Ku then
        iu = Ku;
        else
        local Ku = D[20];
        local ku = Ku.cmode(true) ~= "Tween";
          if ku then
          Ku = D[20];
          iu = Ku.cmode(true) ~= "Teleport";
          else
          iu = ku;
        end;
      end;
      else
      iu = yu;
    end;
    wu = not iu;
    else
    wu = hu;
  end;
  return wu;
end;
  local function Ku() local hu = Wu;
  Wu = fu or pu;
    if Wu then
      if not(hu) then
        if Vu() then
        local hu = D[20];
        hu.agKick();
      end;
    end;
  end;
end;
local hu, hu = D[1], tostring(D[1].UserId);
  local function wu() local yu, iu = Gu.area;
    if yu then
    local ku = D[54];
    iu = ku("Areas", "GuardAreas", Gu.area);
    else
    iu = yu;
  end;
  yu = iu and(iu:FindFirstChild("Guard"));
  return yu and yu:GetAttribute("GuardState") ~= "Sleeping" and(yu:GetAttribute("TargetPlayer") == hu or yu:GetAttribute("WakeTargetPlayer") == hu);
end;
  task.spawn(function() local hu = D[34];
  local yu = hu.Egg;
    if yu then
      if not(yu.CarryChanged) then
      return;
    end;
    else
    return;
  end;
    d(yu.CarryChanged, function(hu) fu = type(hu) == "table" and hu.IsCarrying == true and hu.GuardDisabled ~= true;
    Gu.area = fu and type(hu.AreaId) == "string" and hu.AreaId or nil;
    Gu.dirty = true;
    hu = ju[62];
      if hu then
      Gu.dirty = nil;
      Ku();
    end;
  end);
end);
local fu, hu = 0, D[61];
  d(hu.Heartbeat, function(hu) local yu = D[20];
    if yu.agBusy then
    local iu, ku, ku, ku = os.clock() - Gu.since, ju[57], ju[57], math.max(ju[57]().busy, ju[57]().rel + 1);
      if iu > ku then
      local iu = ju[55];
      iu();
    end;
  end;
    if Gu.dirty then
    Gu.dirty = nil;
    Ku();
  end;
    if lu then
      if Wu then
        if os.clock() -(Gu.kAt or 0) > 0.3 then
          if Vu() then
            if wu() then
            Gu.kAt = os.clock();
            yu = D[20];
            yu.agKick();
          end;
        end;
      end;
    end;
  end;
  fu += hu;
  yu = D[25];
    if yu.antiGuard then
      if fu < 0.03 then
      return;
    end;
    else
    hu = D[20];
      if hu.agForce then
        if D[4] == Tu then
          if fu < 0.03 then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
  end;
  fu = 0;
  yu = ju[65];
  hu = yu() ~= nil;
    if hu ~= pu then
    pu = hu;
    Ku();
  end;
end);
table.insert(D[20].cleanup, ju[55]);
end)
