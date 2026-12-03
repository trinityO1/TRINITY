-- hub step 26  38_world#1  (e107_91.lua line 13879, 11786 chars)
S("38_world#1", function() local K, N, o, U, x = { cd = { }, shot = 0, at = 0 }, { Prep = true, Match = true, SuddenDeath = true }, { Intro = true, Reveal = true, Prep = true, Match = true, SuddenDeath = true, Win = true, Outro = true };
  local R = Lu({ name = "Dawn", gap = 1 });
    R.on = function() local R = H() > 0;
      if R then
        if U == false then
        x = os.clock();
      end;
    end;
    U = R;
    return false;
  end;
  local U = D[20];
    U.dawnNow = function() local U = os.clock() -(x or - 99);
    return U < 20;
  end;
  local U = D[20];
    U.stealDawn = function(U, R) local ju, Du = os.clock() -(x or - 99), D[25];
    local x, zu = Du.steal;
      if x then
      Du = R and H() <= 0;
        if Du then
        zu = Du;
        else
        local R = ju < 20;
          if R then
          local Su = ju < 10;
            if Su then
            zu = Su;
            else
            local Su = D[20];
            zu = Su.stealWants();
          end;
          else
          zu = R;
        end;
      end;
      else
      zu = x;
    end;
    Du = nil;
      if zu then
      ju = D[20];
      Du =(ju.rank["Steal:filter"] or 9) < U;
      else
      Du = zu;
    end;
    return Du;
  end;
    local function U(x) local R = D[28];
    return R(x.X, 0, x.Z);
  end;
    local function x(R) if typeof(R) ~= "Instance" then
    return nil;
  end;
    if R:IsA("BasePart") then
    return R.Position;
    elseif R:IsA("Attachment") then
    return R.WorldPosition;
    elseif R:IsA("Model") then
    return R:GetPivot().Position;
  end;
  return R.Parent and x(R.Parent);
end;
local R = D[20];
  R.normalWalk = function(R) if R.WalkSpeed >= 16 then
  return R.WalkSpeed;
end;
  local R, ju = pcall(function() local Du = D[67];
  return require(X.Shared.Util.TreadmillUtil).SpeedPowerToWalkSpeed(Du().SpeedPower);
end);
return R and tonumber(ju) and ju >= 16 and ju or 16;
end;
  local function R(ju) local Du = D[8];
  local zu = Du();
    if ju then
      if zu then
      Du = D[1];
        if ju.Parent ~= Du.Character then
        pcall(zu.EquipTool, zu, ju);
      end;
    end;
  end;
  return ju;
end;
  local function ju(Du) local zu = D[15];
  local Su = zu();
    if Su and Du then
    local zu = U(Du - Su.Position);
      if zu.Magnitude > 0.1 then
        pcall(function() local Du = D[27];
        Su.CFrame = Du(Su.Position, Su.Position + zu.Unit);
      end);
    end;
  end;
end;
  local function Du(zu, Su) local Tu = D[39];
  local fu = Tu:FindFirstChild(zu);
    if fu then
      if fu:IsA("RemoteEvent") then
      d(fu.OnClientEvent, Su);
    end;
  end;
end;
  local function zu(Su) if type(Su) == "table" then
  K.snap, K.at = Su, os.clock();
end;
end;
  K.me = function() local Su, Tu = K.snap, ipairs;
  local fu = Su and type(Su.Entries) == "table" and Su.Entries or { };
    for pu, pu in Tu(fu) do
      if type(pu) == "table" then
      Su = D[1];
        if pu.UserId == Su.UserId then
        return pu;
      end;
    end;
  end;
end;
  K.held = function() local Su = K.snap;
  return Su ~= nil and o[Su.Phase] == true and os.clock() - K.at < 30 and K.me() ~= nil;
end;
local Su, Tu = { Liftoff = true, Launch = true, Chase = true, Boss = true, Finale = true }, D[20];
  Tu.peteRaid = function() return workspace:GetAttribute("PeteRaidLockdown") == true or workspace:GetAttribute("Event_PeteSpaceRaid") == true and Su[workspace:GetAttribute("PeteRaidPhase") or ""] == true;
end;
local Su = D[20];
  Su.lock = function() local Su = D[20];
    if Su.peteRaid() then
    return "PeteRaid";
  end;
  Su = D[20];
    if Su.fuseZone then
    local Su = D[20];
      if Su.fuseZone() then
      return "FuseZone";
    end;
  end;
    if K.held() then
    return "IslandWars";
  end;
end;
local Su = D[20];
  Su.realHum = function() local Su = D[20];
  local Tu, fu = Su.peteRaid() or K.held();
    if Tu then
    fu = Tu;
    else
    Su = D[1];
    fu = Su:GetAttribute("RaceId") ~= nil;
  end;
  return fu;
end;
local Su = D[20];
  Su.highOk = function() local Su = D[20];
  return(Su.lock() or "FuseZone") ~= "FuseZone";
end;
local Su;
local Tu, fu = 0, D[20];
  fu.hideTread = function(fu) Tu = math.max(Tu, os.clock() + fu);
    if Su then
    return;
  end;
  local pu = { };
  Su = pu;
    for Wu, Wu in ipairs(workspace:FindFirstChild("Plots") and workspace.Plots:GetChildren() or { }) do
    fu = { "TreadmillBottom", "TreadmillUpgrade" };
      for lu, Gu in ipairs(fu) do
      lu = Wu:FindFirstChild(Gu);
        for fu, fu in ipairs(lu and(lu:IsA("BasePart") and { lu } or lu:GetDescendants()) or { }) do
          if fu:IsA("BasePart") then
          pu[#pu + 1] = { fu, fu.CanTouch, fu.CanCollide };
          fu.CanTouch = false;
          fu.CanCollide = false;
        end;
      end;
    end;
  end;
      task.spawn(function() while true do
      local fu, Wu = os.clock(), Tu;
        if not(fu < Wu) then
        break;
      end;
      task.wait(0.2);
    end;
      for Tu, Tu in ipairs(pu) do
        if Tu[1].Parent then
        Tu[1].CanTouch, Tu[1].CanCollide = Tu[2], Tu[3];
      end;
    end;
    Su = nil;
  end);
end;
local Su = D[1];
  d(Su.CharacterAdded, function() local Tu = D[20];
  Tu.hideTread(6);
end);
  local function Tu() local fu = D[9];
  local pu, pu = fu("RF/IslandWars/Fetch");
  zu(pu);
end;
  Du("RE/LiveEvents/Began", function(fu) if fu == "CursedIslandWars" then
  K.sd = false;
  K.col = nil;
  task.spawn(Tu);
end;
end);
  Du("RE/LiveEvents/Ended", function(fu) if fu == "CursedIslandWars" then
  K.snap = nil;
  K.sd = false;
  K.col = nil;
end;
end);
local fu = Lu({ name = "IslandWarsInfo", gap = 5 });
  fu.on = function() return K.snap ~= nil and o[K.snap.Phase] == true;
end;
fu.fn = Tu;
Du("RE/IslandWars/State", zu);
  Du("RE/IslandWars/Moment", function(o, zu, fu) if o == "Cooldown" and type(zu) == "string" then
  K.cd[zu] = tonumber(fu) or 0;
  elseif o == "SuddenDeath" or o == "EarlySuddenDeath" or o == "Warning" and tonumber(zu) and tonumber(zu) <= 15 then
  K.sd = true;
  elseif o == "CollapseWarn" and type(zu) == "table" then
  K.col, K.colAt = zu, os.clock();
  elseif o == "Win" then
  K.sd = false;
  elseif o == "Outro" then
  K.sd = false;
end;
end);
  task.spawn(function() local o = D[9];
  local zu, zu = o("RF/LiveEvents/FetchRunning");
    if type(zu) == "table" then
      if zu.CursedIslandWars then
      Tu();
    end;
  end;
end);
    local function o(zu) pcall(function() local Tu = require(X.Controllers.Game.AdminAbuseClientController.Events.CursedIslandWars.Input);
    K.k0 = K.k0 or Tu.Knock;
      Tu.Knock = zu and function()
    end
    or K.k0;
  end);
end;
  table.insert(D[20].cleanup, function() o(false);
end);
  local function zu() local Tu = D[15];
  local fu = Tu();
    if fu then
      if K.col then
        if not(os.clock() - K.colAt < 8) then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  Tu = RaycastParams.new();
  Tu.FilterType = Enum.RaycastFilterType.Include;
  Tu.FilterDescendantsInstances = K.col;
  local pu, pu = D[28], workspace:Raycast(fu.Position, D[28](0, - 14, 0), Tu);
  return pu ~= nil;
end;
    local function Tu(fu) return L(function(L) return L.Name == fu;
  end);
end;
local L = Lu({ name = "IslandWars", mover = true, gap = 0.3, pri = - 2, urgent = true, hold = true, where = "any" });
  L.on = function() local fu, pu, Wu = K.snap, K.me(), D[25];
  return Wu.ciw and fu ~= nil and N[fu.Phase] == true and pu ~= nil and pu.State == "Alive" and os.clock() - K.at < 30;
end;
  L.want = function() return true;
end;
  L.run = function(fu, pu) o(true);
    while pu() do
    local pu, Wu, lu = K.snap, K.me(), D[15];
    fu = lu();
      if pu then
        if Wu then
          if fu then
            if Wu.State == "Alive" then
              if not(N[pu.Phase]) then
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
      else
      break;
    end;
    local N, Gu, Vu = Wu.Team == "Red" and "Blue" or "Red", V(), pu.Island and pu.Island:FindFirstChild("Centre");
    lu = x(Vu and(Vu:FindFirstChild("Top")));
    Wu = lu and(K.sd or pu.Phase == "SuddenDeath" or zu());
      if Wu then
        if U(fu.Position - lu).Magnitude > 18 then
        local zu = D[11];
        zu("Island Wars: moving to the centre");
        local zu, Vu;
        zu, Vu, fu.AssemblyLinearVelocity = D[44], D[28], U(lu - fu.Position).Unit * math.max(D[44](), 30) + D[28](0, fu.AssemblyLinearVelocity.Y, 0);
      end;
    end;
    lu, Wu = 25;
      for U, zu in ipairs(type(pu.Entries) == "table" and pu.Entries or { }) do
      U = type(zu) == "table" and zu.Team == N and zu.State == "Alive" and typeof(zu.Model) == "Instance" and zu.Model:FindFirstChild("HumanoidRootPart");
      zu = U and(U.Position - fu.Position).Magnitude;
        if zu then
          if zu < lu then
          lu, Wu = zu, U;
          else
        end;
        else
      end;
    end;
    local U = D[25];
    Wu = if U.ciwT == "Walls and crystal" then
    nil
    else
    Wu;
      if pu.Phase ~= "Prep" then
      local zu, Vu = Tu("Bat"), Tu("PumpkinLauncher");
        if Wu and lu <= 10 and zu and Gu >=(K.cd.Bat or 0) then
        U = D[11];
        U("Island Wars: hitting an enemy");
        R(zu);
        ju(Wu.Position);
        l("RE/IslandWars/Use", "Swing", Wu);
        K.cd.Bat = math.max(K.cd.Bat or 0, Gu + 0.75);
        elseif Vu then
          if Gu >=(K.cd.PumpkinLauncher or 0) then
          local U, zu = type(pu.Barriers) == "table" and pu.Barriers[N], type(pu.Crystals) == "table" and pu.Crystals[N];
          local Tu = Wu and Wu.Position + Wu.AssemblyLinearVelocity *(lu / 110) or U and(tonumber(U.Health) or 0) > 0 and typeof(U.Model) == "Instance" and x(U.Model:FindFirstChild("Hitbox") or U.Model) or zu and(tonumber(zu.Health) or 0) > 0 and typeof(zu.Model) == "Instance" and x(zu.Model:FindFirstChild("Pivot", true) or zu.Model);
            if Tu then
            U = D[11];
            U(Wu and "Island Wars: shooting an enemy" or "Island Wars: shooting the enemy base");
            R(Vu);
            ju(Tu);
            zu = Vu:FindFirstChild("Handle") and Vu.Handle:FindFirstChild("Muzzle");
            local U, x = zu and zu:IsA("Attachment") and zu.WorldPosition;
              if U then
              x = U;
              else
              local U;
              U, x = D[28], fu.Position + D[28](0, 1.5, 0);
            end;
              if(Tu - x).Magnitude > 1 then
              K.shot = K.shot + 1;
              l("RE/IslandWars/Use", "Launch", K.shot, x,(Tu - x).Unit);
              K.cd.PumpkinLauncher = math.max(K.cd.PumpkinLauncher or 0, Gu + 1.25);
            end;
          end;
        end;
      end;
    end;
    N = D[23];
    N();
  end;
  return true;
end;
Su = Xu["Cursed Island Wars"];
local N = B("ciw", Su:Text("Cursed Island Wars Status", "Waiting for Cursed Island Wars"));
  P(Su, "Auto Play Cursed Island Wars", "ciw", true, function(U) o(U and K.held());
    if not(U) then
    uu(L);
  end;
end);
Du = D[25];
Du.ciwT = "Enemies and base";
  Su:Dropdown("Island Wars Target", { "Enemies And Base", "Walls And Crystal" }, "Enemies And Base", function(L) local o = D[25];
  o.ciwT = L == "Walls And Crystal" and "Walls and crystal" or "Enemies and base";
end);
local L = Lu({ name = "WarsInfo", gap = 1 });
  L.on = function() return au("Admin Abuse") or au("Event");
end;
  L.fn = function() local L, o, U = K.snap, K.me(), D[25];
  local K = U.ciw;
  N((if K then
  not K
  else
  "Off") or L and o and L.Phase .. " | Team " .. tostring(o.Team) .. " | " .. tostring(o.State) or L and "Watching, you are not on a team" or "Waiting for Cursed Island Wars");
end;
end)
