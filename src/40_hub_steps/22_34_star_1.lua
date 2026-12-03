-- hub step 22  34_star#1  (e107_91.lua line 12404, 7743 chars)
S("34_star#1", function() local K, N = { pay = nil, caught = 0, slipped = 0, askAt = 0, jumped = { } }, D[20];
  N.SS = K;
  local o = Lu({ name = "Star", mover = true, gap = 0.5, pri = 2 });
  N = Xu["Shooting Star"];
  local U = N:Text("Shooting Star Status", "Off");
    local x = { Set = function(R, R, ju) if R == "Status" then
    U:Set(ju);
  end;
end
};
  P(N, "Auto Catch Shooting Star", "star", false, function(N) if not(N) then
  uu(o);
end;
end);
  local function N(U) if type(U) == "table" then
    if U.Id ~= nil then
      if K.pay then
        if not(K.pay.Id == U.Id) then
        K.slipped = 0;
      end;
      else
      K.slipped = 0;
    end;
    K.pay = U;
  end;
end;
end;
  local function U() K.askAt = os.clock() + 15;
    task.spawn(function() local R = D[9];
    local ju, Du = R("RF/ShootingStar/AskState");
      if ju then
      N(Du);
    end;
  end);
end;
  local function R(ju, Du) local zu = D[39];
  local Su = zu:FindFirstChild(ju);
    if Su then
      if Su:IsA("RemoteEvent") then
      d(Su.OnClientEvent, Du);
    end;
  end;
end;
R("RE/ShootingStar/Fall", N);
  R("RE/ShootingStar/Wander", function(N, ju) if K.pay then
    if K.pay.Id == N then
      if type(ju) == "table" then
      K.pay.Leg = ju;
    end;
  end;
end;
end);
  R("RE/ShootingStar/Slipped", function(N) if K.pay then
    if K.pay.Id == N then
    K.slipped = K.slipped + 1;
    K.hold = nil;
  end;
end;
end);
  R("RE/ShootingStar/Claimed", function(N) if K.pay then
    if K.pay.Id == N then
    K.caught = K.caught + 1;
    K.pay = nil;
    uu(o);
    c("Shooting Star", "Caught a star", "ok");
  end;
end;
end);
  R("RE/ShootingStar/Expired", function(N) if K.pay then
    if K.pay.Id == N then
    K.pay = nil;
    uu(o);
  end;
end;
end);
U();
  local function N(R) local ju = workspace:FindFirstChild("ShootingStarClient");
  local Du = ju and(ju:FindFirstChild("Buddy"));
  ju = Du and(Du:FindFirstChild("RootPart"));
    if ju then
      if ju:IsA("BasePart") then
      return ju.Position;
    end;
  end;
  Du, ju = V(), R.Leg;
    if type(ju) == "table" then
      if typeof(ju.From) == "Vector3" then
        if typeof(ju.To) == "Vector3" then
        local zu = tonumber(ju.StartAt) or Du;
        local Su =(tonumber(ju.ArriveAt) or zu) - zu;
        local Tu, fu = Su > 0 and math.clamp((Du - zu) / Su, 0, 1) or 1, ju.To - ju.From;
        local Du, Su, pu = ju.From:Lerp(ju.To, Tu), Tu < 1 and fu.Magnitude > 0.5;
          if Su then
          zu = D[28];
          pu = zu(fu.X, 0, fu.Z).Unit;
          else
          pu = Su;
        end;
        return Du, pu or nil;
      end;
    end;
  end;
  ju = R.Landing;
    if typeof(ju) == "CFrame" then
    return ju.Position;
  end;
  return typeof(ju) == "Vector3" and ju or nil;
end;
  local function R(ju) local Du = V();
  return ju and Du >=(tonumber(ju.LandAt) or Du) and(tonumber(ju.ExpiresAt) or 1 / 0) > Du;
end;
local ju = D[20];
  ju.starWants = function() local ju = D[25];
  return ju.star and R(K.pay);
end;
  o.on = function() if os.clock() >= K.askAt then
  U();
end;
  if K.pay then
    if(tonumber(K.pay.ExpiresAt) or 1 / 0) <= V() then
    K.pay = nil;
  end;
end;
local ju = D[25];
return ju.star and R(K.pay);
end;
  o.want = function() local R = D[21];
    if R() then
    return;
  end;
  return K.pay;
end;
  o.run = function(R, ju) local Du = D[1];
  local zu = Du.Character;
    local function Su() local Tu, fu = ju() and K.pay == R;
      if Tu then
      local ju = D[1];
      fu = ju.Character == zu;
      else
      fu = Tu;
    end;
    return fu;
  end;
    if D[13](Su) then
    Du = D[14];
      if not(Du(Su)) then
      return;
    end;
    else
    return;
  end;
  Du = D[15];
  local ju = Du();
  Du = nil;
    if ju then
    local zu = D[16];
    Du = zu(ju.Position);
    else
    Du = ju;
  end;
    if Du then
    local zu = D[17];
      if not(zu(Su, "Shooting Star")) then
      return;
    end;
  end;
    local function zu() local Tu = N(R);
    local fu;
      if Tu then
      local pu = D[28];
      fu = Tu + pu(0, 3, 3);
      else
      fu = Tu;
    end;
    return fu;
  end;
    local function Tu() local fu, pu = zu(), D[15];
    local Wu = pu();
    return fu and Wu and(Wu.Position - fu).Magnitude or 1 / 0;
  end;
    if Tu() > 40 then
      if not(K.jumped[R.Id]) then
      K.jumped[R.Id] = true;
      Du = D[11];
      Du("Ragdoll jump to the star");
      mu(zu, Su);
    end;
  end;
    if Su() then
      if Tu() > 40 then
      Du = D[11];
      Du("Running to the star");
      local fu = zu();
      local zu;
        if fu then
        zu = fu;
        else
        local fu = D[33];
        zu = fu;
      end;
      gu(zu, Su, 30, 40);
    end;
  end;
  Tu, Du =(tonumber(R.HoldSeconds) or 1.6) + 0.3, D[32];
  local zu, fu = 0.5 + Du() * 2, os.clock();
  Du = false;
  local pu;
  local Wu = 0;
    while Su() do
    local lu, Gu = N(R);
    local N = D[15];
    ju = N();
    N = D[8];
    local Vu = N();
      if lu then
        if ju then
          if not(Vu) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
      if ju.Anchored then
      D[13](Su);
    end;
    N = D[28];
    local Su, Ku, hu = lu + N(0, 3, 0), Gu and Gu * 2;
      if Ku then
      hu = Ku;
      else
      Gu = D[28];
      hu =(Gu(0, 0, 3));
    end;
    N = Su + hu - ju.Position;
      if N.Magnitude > 60 then
      return;
    end;
    Vu.PlatformStand = true;
    local Vu, Ku = N * 10, D[28];
    local hu = Ku(lu.X - ju.Position.X, 0, lu.Z - ju.Position.Z);
      if Vu.Magnitude > 200 then
      Vu = Vu.Unit * 200;
      else
    end;
      pcall(function() if hu.Magnitude > 0.05 then
      local wu;
      wu, ju.CFrame = D[27], D[27](ju.Position, ju.Position + hu.Unit);
    end;
    local hu;
    hu, ju.AssemblyLinearVelocity, ju.AssemblyAngularVelocity = D[33], Vu, D[33];
  end);
    if Du then
      if K.hold then
      if if pu then
      not pu
      else
        os.clock() - K.hold >= Tu then
        Wu += 1;
        pu = os.clock();
        l("RE/ShootingStar/Catch", R.Id);
        Gu = D[11];
        Gu("Catching the star (try " .. Wu .. ")");
        else
          if pu then
            if os.clock() - pu >= 2 then
            K.hold = nil;
            l("RE/ShootingStar/Hold", R.Id, false);
              if Wu % 3 == 0 then
              U();
            end;
          end;
        end;
      end;
      else
      pu, K.hold = nil, os.clock();
      l("RE/ShootingStar/Hold", R.Id, true);
      Su = D[11];
      Su("Holding the star" ..(K.slipped > 0 and " (slipped " .. K.slipped .. ")" or ""));
    end;
    else
    fu = if N.Magnitude > 8 then
    os.clock()
    else
    fu;
    Du = os.clock() - fu >= zu;
      if not Du then
      Ku = D[11];
      Ku("At the star, letting the server catch up");
    end;
  end;
  lu = D[23];
  lu();
end;
  if K.pay == R then
  l("RE/ShootingStar/Hold", R.Id, false);
end;
K.hold = nil;
end;
local N = Lu({ name = "StarInfo", gap = 1 });
  N.on = function() local U = au("Event");
  local R;
    if U then
    R = U;
    else
    local U = D[25];
    R = U.farmHud;
  end;
  return R;
end;
  N.fn = function() local N, U = K.pay, V();
  local R, ju, Du = N and(tonumber(N.LandAt) or U) - U, N and tonumber(N.ExpiresAt), { };
  local zu = D[4] == o and(ju and "Catching, " .. h(math.max(ju - U, 0)) .. " left" or "Catching");
  ju, U = zu or N and R > 0 and "Lands in " .. math.ceil(R) .. "s" or N and "Landed";
    if ju then
    U = ju;
    else
    zu = D[25];
    U = zu.star and "Waiting for a shooting star" ..(K.caught > 0 and " (caught " .. K.caught .. ")" or "");
  end;
  Du.Status = U or "Off";
  Du.Caught = tostring(K.caught);
  _("star", x, Du);
end;
end)
