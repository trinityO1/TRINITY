-- hub step 31  41_move#2  (e107_91.lua line 17122, 9065 chars)
S("41_move#2", function() local L = D[20];
  local K, K = L.prot;
  local N, o = false;
  local U = D[20];
    U.invPin = function(U) Ju("invisPin", U and e, K);
  end;
    local function U() local x = D[1];
    local R = x.Character;
    return R ~= nil and R:GetAttribute("InvisApplied") == true;
  end;
  local x, R = D[20], D[20];
  x.invisible = U;
  R.keepVis = 0;
    local function x(ju) local Du = D[8];
    local zu = Du();
      if zu then
      pcall(zu.UnequipTools, zu);
    end;
      for Du, Du in ipairs(ju:GetChildren()) do
        if Du:IsA("Tool") then
          if E() then
          Du.Parent = E();
        end;
      end;
    end;
      for ju = 1, 3, 1 do
      zu = D[23];
      zu();
    end;
  end;
    local function ju() local Du = D[1];
    local zu, Su = Du.Character, D[8];
    local Tu = Su();
      if not(zu and Tu) then
      return;
    end;
    Du, Su = D[20], D[20];
    Du.invisBusy, Su.respawnAt = true, os.clock();
    eu();
    x(zu);
    Su = D[9];
    Su("RF/Treadmill/AskDoff");
      pcall(function() Tu:SetStateEnabled(Enum.HumanoidStateType.Dead, true);
      Tu.BreakJointsOnDeath = true;
      Tu.RequiresNeck = true;
      Tu.Health = 0;
      Tu:ChangeState(Enum.HumanoidStateType.Dead);
      zu:BreakJoints();
    end);
    Su = os.clock() + 60;
      while true do
      Du = D[1];
        if not(Du.Character == zu and os.clock() < Su) then
        break;
      end;
      l("RE/RigSync/AskRigWipe", zu);
      local x = os.clock() + 8;
        while true do
        local Du = D[1];
          if not(Du.Character == zu and os.clock() < x) then
          break;
        end;
        task.wait(0.2);
      end;
    end;
    Su = D[20];
    Su.invisBusy = N;
  end;
  R = D[20];
  R.respawn = ju;
  local x = false;
    local function Du() if x then
    return;
  end;
  x = true;
  local x, zu = ipairs, { "RE/GearSatchel/Lost", "RE/GearSatchel/Gained", "RE/RigSync/ProbeSatchel", "RE/RigSync/SeedSatchel", "RE/RigSync/CorrectionBegan", "RE/RigSync/Refresh", "RE/ToolTrigger/Trigger", "RE/BatSwing/Trigger" };
    for Su, Tu in x(zu) do
    Su = D[39];
    local zu = Su:FindFirstChild(Tu);
      if zu then
        d(zu.OnClientEvent, function()
      end);
    end;
  end;
  x = E();
    if x then
      d(x.ChildAdded, function()
    end);
      d(x.ChildRemoved, function()
    end);
  end;
end;
  local function x(zu) local Su = D[20];
  Su.invisBusy = true;
  local Tu, fu = zu:WaitForChild("Humanoid", 10), zu:WaitForChild("HumanoidRootPart", 10);
  zu:WaitForChild("Head", 10);
    if Tu then
      if not(fu) then
      Su = D[20];
      N = false;
      Su.invisBusy = false;
      return;
    end;
    else
    local pu = D[20];
    N = false;
    pu.invisBusy = false;
    return;
  end;
  task.wait(0.05);
  pcall(Tu.UnequipTools, Tu);
  pcall(Tu.UnequipTools, Tu);
    for pu = 1, 2, 1 do
    pcall(replicatesignal, Tu.ServerBreakJoints);
  end;
  local pu, Wu = Tu.HipHeight, fu.CFrame;
  fu.Anchored = true;
  Tu.HipHeight = 999;
    for lu, lu in ipairs(zu:GetDescendants()) do
      if lu:IsA("Accessory") then
      lu.Parent = nil;
      elseif lu:IsA("BasePart") then
        if lu ~= fu then
          if not(lu:FindFirstAncestorOfClass("Accessory")) then
          lu.Parent = nil;
        end;
      end;
    end;
  end;
  task.wait(0.12);
  Su, Tu = Instance.new("Part"), D[28];
  Su.Name, Su.Size = "RightHand", Tu(0.2, 0.2, 0.2);
  Su.Transparency = 1;
  Su.CanCollide = false;
  Su.CanTouch = false;
  Su.CanQuery = false;
  Su.Massless = true;
  Su.Parent = zu;
  local Tu, lu = Instance.new("Motor6D"), D[27];
  Tu.Name, Tu.C0 = "RightWrist", lu(1.2, 0, 0);
  Tu.Part0 = fu;
  Tu.Part1 = Su;
  Tu.Parent = fu;
  fu.CanCollide = false;
    task.delay(0.2, function() if fu.Parent then
    fu.CanCollide = true;
  end;
end);
  for Su, Su in ipairs(zu:GetChildren()) do
    if Su:IsA("Humanoid") then
    Su.AutomaticScalingEnabled = false;
    Su.HipHeight = pu;
  end;
end;
zu:SetAttribute("InvisHip", pu);
  if fu.Position.Y > Wu.Y + 5 then
  fu.CFrame = Wu;
end;
Tu = D[33];
fu.AssemblyLinearVelocity = Tu;
fu.Anchored = false;
zu:SetAttribute("InvisApplied", true);
Tu = D[20];
Tu.invisSettle = os.clock() + 1;
Wu = D[20];
N = false;
Wu.invisBusy = false;
task.delay(1, Du);
end;
  local function Du() local zu, Su = D[4];
    if zu then
    Su = zu;
    else
    local Tu = D[20];
    local fu = Tu.queue;
      if fu then
      Tu = D[20];
      Su = Tu.queue[1];
      else
      Su = fu;
    end;
  end;
  local Tu, fu = Su ~= nil;
    if Tu then
    zu = D[20];
    fu = zu.needVis ~= nil;
    else
    fu = Tu;
  end;
  Tu = nil;
    if fu then
    zu = D[20];
    Tu = zu.needVis(Su, Su.plan);
    else
    Tu = fu;
  end;
  return Tu;
end;
  local function zu() local Su = D[25];
  local Tu, fu = Su.invis;
    if Tu then
    Su = nil;
    Su, fu = D[20], os.clock() >= D[20].keepVis;
    else
    fu = Tu;
  end;
  Su = nil;
    if fu then
    Tu = nil;
    Tu, Su = D[20], os.clock() -(D[20].flipAt or - 99) > 20;
    else
    Su = fu;
  end;
  fu = nil;
    if Su then
    Tu = D[20];
    local pu, Wu = Tu.lock;
      if pu then
      local Tu = D[20];
      Wu = Tu.lock();
      else
      Wu = pu;
    end;
    fu = not Wu;
    else
    fu = Su;
  end;
  return fu and not Du();
end;
R = D[20];
R.invisWant = zu;
local R = D[20];
  R.needBody = function() local R, Su = D[20];
  Su, R.keepVis = D[20], math.max(D[20].keepVis, os.clock() +(U() and 25 or 5));
  return not U();
end;
local R, Su = { }, D[20];
  Su.body = function(Su) if U() == Su then
  return true;
end;
local Tu = os.clock();
  while R[1] and Tu - R[1] > 60 do
  table.remove(R, 1);
end;
local fu;
  if Su then
  local pu = D[25];
  fu = not pu.invis;
  else
  fu = Su;
end;
  if fu then
  return false;
  else
  local pu = D[21];
    if pu() then
    return false;
    elseif #R >= 6 then
    return false;
  end;
end;
fu = nil;
fu, R[#R + 1] = D[20], Tu;
o = Su;
fu.flipAt = Tu;
fu = D[11];
fu(Su and "Turning invisible" or "Turning visible");
ju();
Tu = os.clock() + 15;
  while true do
  local R, ju = D[56] and os.clock() < Tu;
    if R then
    fu = D[20];
    local Tu = fu.invisBusy or N;
      if Tu then
      ju = Tu;
      else
      local Tu;
      Tu, ju = D[20], os.clock() <(D[20].invisSettle or 0);
    end;
    else
    ju = R;
  end;
    if not ju then
    break;
  end;
  task.wait(0.1);
end;
return U() == Su;
end;
L = D[1];
  d(L.CharacterAdded, function(L) local R, ju = D[20];
  ju, R.invisSettle = D[20], math.max(D[20].invisSettle or 0, os.clock() + 1);
  R = o;
  o = nil;
  R = if R == nil then
  (zu())
  else
  R;
    if R then
    ju = D[20];
    N = true;
    ju.invisBusy = true;
      task.defer(function() if not(pcall(x, L)) then
      local L = D[20];
      N = false;
      L.invisBusy = false;
    end;
  end);
end;
end);
  K = function() local L = D[1];
  local K = L.Character;
    if K then
      if not(K:GetAttribute("InvisApplied")) then
      return;
    end;
    else
    return;
  end;
  local o, x = K:FindFirstChild("RightHand"), K:FindFirstChildOfClass("Tool");
  L = x and(x:FindFirstChild("Handle"));
    if o and L then
      for R, R in ipairs(o:GetChildren()) do
        if R:IsA("JointInstance") then
          if R.Name == "RightGrip" then
          R.Enabled = false;
        end;
      end;
    end;
    L.CFrame = o.CFrame;
    x = D[33];
    L.AssemblyLinearVelocity = x;
  end;
  L = D[8];
  o, x = L(), D[15];
  K = x();
    if o then
      if K then
        if D[4] then
          if o then
          o.AutoRotate = true;
        end;
        elseif K.Anchored then
          if o then
          o.AutoRotate = true;
        end;
        elseif o.MoveDirection.Magnitude > 0.1 then
        o.AutoRotate = false;
        K.CFrame = CFrame.lookAt(K.Position, K.Position + o.MoveDirection);
        elseif o then
        o.AutoRotate = true;
      end;
      elseif o then
      o.AutoRotate = true;
    end;
    elseif o then
    o.AutoRotate = true;
  end;
end;
local L = Lu({ name = "Invis", gap = 1 });
  L.on = function() local K = D[25];
  return K.invis or U();
end;
  L.fn = function() local L, K = D[4];
    if L then
    K = L;
    else
    local o = D[20];
    K = o.invisBusy;
  end;
  local o, x = K or N or carrying();
    if o then
    x = o;
    else
    K = D[20];
    L = K.lock;
      if L then
      local N = D[20];
      x = N.lock();
      else
      x = L;
    end;
  end;
    if x then
    return;
    else
    L, K = D[20], os.clock() -(D[20].mvEnd or 0);
      if K < 1 then
      return;
      else
      local L, N = D[20], D[20];
        if(L.queueAt or 0) <(N.mvEnd or 0) + 0.2 then
        return;
      end;
    end;
  end;
    if U() then
    o = D[25];
      if o.invis then
      x = D[20];
        if os.clock() < x.keepVis then
        K = D[20];
        K.body(false);
        elseif Du() then
        local L = D[20];
        L.body(false);
      end;
      else
      local L = D[20];
      L.body(false);
    end;
    elseif zu() then
    local L = D[20];
    L.body(true);
  end;
end;
end)
