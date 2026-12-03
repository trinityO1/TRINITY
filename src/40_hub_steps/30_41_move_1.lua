-- hub step 30  41_move#1  (e107_91.lua line 16744, 9690 chars)
S("41_move#1", function() local L, K = Xu.Movement, false;
      P(L, "Speed Boost", "boostOn", false, function(N) Ju("boost", N and e, function() local N = D[8];
      local o, U = N(), D[15];
      N = U();
        if D[4] then
        K = false;
        return;
        elseif o then
          if N then
            if N.Anchored then
            K = false;
            return;
            elseif o.Sit then
            K = false;
            return;
            elseif o.PlatformStand then
            K = false;
            return;
            else
            U = D[29];
              if U() then
              K = false;
              return;
            end;
          end;
          else
          K = false;
          return;
        end;
        else
        K = false;
        return;
      end;
      local x, R = o.MoveDirection, N.AssemblyLinearVelocity.Y;
        if x.Magnitude > 0.1 then
        local ju, Du, zu, zu, zu = D[28], x.X, D[25], D[28];
        zu, K = ju(Du, 0, x.Z).Unit * D[25].boost + D[28](0, R, 0), true;
        N.AssemblyLinearVelocity = zu;
        elseif K then
        U, o = D[28];
        o, K = U(0, R, 0), false;
        N.AssemblyLinearVelocity = o;
      end;
    end);
  end);
  r(L, "Boost Speed", "boost", 20, 1000, 350, "studs/s", 5);
  local K, N = false, 0;
    d(e, function() local o = D[8];
    local U, x = o(), D[15];
    local R, ju = x(), U and U.Jump or false;
    o, x = ju and R;
      if o then
      local Du = K;
      local zu = not Du;
        if Du then
        local Du = D[25];
        x = Du.jump and os.clock() > N;
        else
        x = zu;
      end;
      else
      x = o;
    end;
      if x then
      N = os.clock() + 0.25;
      local N, x = R.Anchored and not D[4];
        if N then
        o = D[20];
        x =(o.hold or 0) == 0;
        else
        x = N;
      end;
      N = nil;
        if x then
        local o;
        o, N = D[20], os.clock() >(D[20].doffAt or 0) + 0.6;
        else
        N = x;
      end;
        if N then
        x = D[20];
        x.doffAt = os.clock();
        task.spawn(D[9], "RF/Treadmill/AskDoff");
        else
        local N = D[25];
          if N.jump then
            if not(R.Anchored) then
            U:ChangeState(Enum.HumanoidStateType.Jumping);
          end;
        end;
      end;
    end;
    K = ju;
  end);
  P(L, "Infinite Jump", "jump", false);
  L = D[25];
  L.god = false;
  local K, N = pcall(require, X.Shared.Modules.Ragdoll);
  local o = { };
  o[Enum.HumanoidStateType.Physics] = true;
  o[Enum.HumanoidStateType.Ragdoll] = true;
  o[Enum.HumanoidStateType.FallingDown] = true;
    local function U() local x = D[1];
    local R, ju = x.Character, D[8];
    local Du, zu = ju(), D[15];
    x = zu();
      if R then
        if Du then
          if x then
          zu = D[20];
            if zu.agBusy then
            return;
          end;
          else
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    zu, ju = x.AssemblyLinearVelocity, D[28];
    local Su, Tu = ju(zu.X, 0, zu.Z), D[44];
    ju = Tu() + 5;
    Su = if Su.Magnitude > ju then
    Su.Unit * ju
    else
    Su;
    Tu = D[28];
    x.AssemblyLinearVelocity = Tu(Su.X, math.min(zu.Y, 0), Su.Z);
      if K then
      pcall(N.ClearClientRagdoll);
      pcall(N.Unragdoll, R);
    end;
      for x, x in ipairs(R:GetDescendants()) do
        if x:IsA("BallSocketConstraint") then
        x:Destroy();
        elseif x:IsA("NoCollisionConstraint") then
        x:Destroy();
        elseif x:IsA("HingeConstraint") then
        x:Destroy();
        elseif x:IsA("Motor6D") then
          if not(x.Enabled) then
          x.Enabled = true;
        end;
        elseif x:IsA("AnimationConstraint") then
          if not(x.Enabled) then
          x.Enabled = true;
        end;
      end;
    end;
      if o[Du:GetState()] then
      Du:ChangeState(Enum.HumanoidStateType.Running);
    end;
      if not D[4] then
      Du.PlatformStand = false;
    end;
    workspace.CurrentCamera.CameraSubject = Du;
  end;
    local function o() local x = D[20];
      if x.rag then
      return;
    end;
        task.spawn(function() for x = 1, 15, 1 do
        pcall(U);
        task.wait(0.033);
      end;
    end);
  end;
  L = D[20];
  L.burst = o;
  local U, x = Xu.Character, D[20];
  x.prot = U;
    P(U, "Invisibility", "invis", false, function(x) local R = D[20];
      if R.invPin then
      local R = D[20];
      R.invPin(x);
    end;
  end, "Makes you invisible to other players");
    P(U, "Anti Ragdoll", "antiRag", true, function(x) local R;
      if x then
      local ju = D[1];
      R =(ju:GetAttributeChangedSignal("RagdollEndTime"));
      else
      R = x;
    end;
      Ju("ragAttr", R, function() local R = D[29];
        if R() then
        o();
      end;
    end);
    Ju("ragRemote", x and K and N.ClientRagdollRemote and N.ClientRagdollRemote.OnClientEvent, o);
  end);
  local K = { };
    local function N(o) local x = D[1];
      if o:GetAttribute("Owner") == x.Name then
      return;
    end;
    local x, R = ipairs, { o, table.unpack(o:GetDescendants()) };
      for o, o in x(R) do
        if o:IsA("BasePart") then
          if o.CanTouch then
          K[o] = true;
          o.CanTouch = false;
        end;
      end;
    end;
  end;
  local o = z("CollectionService");
      P(U, "Anti Trap", "traps", true, function(x) Ju("trap", x and o:GetInstanceAddedSignal("PlacedTrap"), function(R) task.defer(pcall, N, R);
    end);
      if x then
        for x, x in ipairs(o:GetTagged("PlacedTrap")) do
        pcall(N, x);
      end;
      else
      local N = K;
        for o in next, N, nil do
          if o.Parent then
          o.CanTouch = true;
        end;
      end;
      K = { };
    end;
  end, "Traps from other players cannot catch you");
  local K, N, o, x = { }, { ClaimLostPart = true, CatchPrompt = true }, { }, false;
    local function R(ju) if not(ju:IsA("ProximityPrompt")) then
    return;
  end;
    if ju.Name == "CatchPrompt" then
    local Du, zu = ipairs, getconnections and getconnections(ju.PromptButtonHoldEnded) or { };
      for Su, Su in Du(zu) do
        if not(o[Su]) then
        o[Su] = true;
        pcall(Su.Disable, Su);
      end;
    end;
    elseif ju.HoldDuration > 0 then
      if not(N[ju.Name]) then
      local N = K;
      N[ju] = N[ju] or ju.HoldDuration;
      ju.HoldDuration = 0;
    end;
  end;
end;
  local function N(ju) if ju.Name ~= "CatchPrompt" then
  return;
  elseif x then
  return;
end;
R(ju);
x = true;
  task.spawn(function() local Du = D[9];
  local zu, Su = Du("RF/ShootingStar/AskState");
    if zu and type(Su) == "table" and Su.Id then
    local zu, Tu = os.clock(), true;
      while true do
      local fu, pu = os.clock() - zu, tonumber;
        if not(fu <(pu(Su.HoldSeconds) or 1.6) + 0.3) then
        break;
      end;
      pu = D[15];
      Du, fu = pu(), ju.Parent;
      pu = Du and fu and fu:IsA("BasePart");
      if if pu then
      (Du.Position - fu.Position).Magnitude > ju.MaxActivationDistance + 2
      else
        not pu then
        Tu = false;
        break;
      end;
      task.wait(0.1);
    end;
      if Tu then
      l("RE/ShootingStar/Catch", Su.Id);
      else
      l("RE/ShootingStar/Hold", Su.Id, false);
    end;
  end;
  x = false;
end);
end;
  P(U, "Instant Prompts", "prompts", true, function(U) local x = z("ProximityPromptService");
  Ju("prompt", U and x.PromptShown, R);
  Ju("starTap", U and x.PromptButtonHoldBegan, N);
    if not(U) then
    x = K;
      for N, U in next, x, nil do
        if N.Parent then
        N.HoldDuration = U;
      end;
    end;
    local N = o;
      for U in next, N, nil do
      pcall(U.Enable, U);
    end;
    K, o = { }, { };
  end;
end);
local K = { idle = { } };
  local function N() K.act = { };
  local o, o, U = D[1], pcall(getconnections, D[1].Idled);
    for x, x in ipairs(o and U or { }) do
    local R, ju = pcall(debug.getupvalues, x.Function);
      for x, x in next, R and ju or { }, nil do
        if typeof(x) == "Instance" then
          if x.ClassName == "TeleportService" then
          return;
        end;
      end;
    end;
  end;
  U, o = pcall(getgc, false);
    for x, R in ipairs(U and o or { }) do
      if x % 120 == 0 then
      task.wait();
    end;
      if type(R) == "function" then
        if islclosure(R) then
        local o, U = pcall(debug.info, R, "s");
          if o then
            if type(U) == "string" then
              if U:find("AntiAFK", 1, true) then
              local o, o = pcall(debug.info, R, "n");
                if o == "markActive" or o == "reportActiveFromInput" then
                K.act[#K.act + 1] = R;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
  local function o(U) if U then
  local U, x, R = ipairs, getconnections;
    if x then
    local ju;
    ju, R = D[1], getconnections(D[1].Idled);
    else
    R = x;
  end;
    for x, x in U(R or { }) do
      if pcall(x.Disable, x) then
      K.idle[#K.idle + 1] = x;
    end;
  end;
  return;
end;
  for U, U in ipairs(K.idle) do
  pcall(U.Enable, U);
end;
K.idle = { };
K.act = nil;
end;
P(Xu.Utility, "Anti AFK", "afk", true, o);
  table.insert(D[20].cleanup, function() o(false);
end);
local U = Lu({ name = "Afk", gap = 120, at = os.clock() + 60 });
  U.on = function() local x = D[25];
  return x.afk;
end;
  U.fn = function() o(true);
    if not(K.act) then
    N();
  end;
    for N, N in ipairs(K.act) do
    pcall(N);
  end;
end;
L = D[1];
  d(L.CharacterAdded, function() local L = D[25];
    if L.afk then
    task.delay(1, o, true);
  end;
end);
end)
