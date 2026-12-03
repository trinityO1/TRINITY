-- hub step 25  37_banjo#1  (e107_91.lua line 13520, 9701 chars)
S("37_banjo#1", function() local K, N, o, U, x, R, ju = { listen = 0, wrong = 0, acks = { }, next = 0 }, { }, D[28], D[28], D[28], D[28], D[28];
  I:ly(N, 0, o(6218.93, 17159.02, 16903.8), U(6257.93, 17159.02, 16912.8), x(6270.93, 17159.02, 16903.8), R(6244.93, 17159.02, 16918.8), ju(6231.93, 17159.02, 16912.8));
  U = D[28];
  local o, x = U(6244.93, 17159.02, 16880), D[28];
  local U, R = x(6272.46, 17164.04, 16958.18), D[28];
  local x, ju = R(6246.9, 17161, 16887), D[28];
  local R, Du = ju(6246.9, 17165, 16881.6), D[28];
  local zu, Su = Du(5905.63, 17027.3, 15610.83), D[28];
  local Du, Tu = Su(6248.72, 17163, 16928), D[28];
  local fu = Tu(6248.72, 17163, 16944);
  local Tu = z("CollectionService");
    local function pu() local Wu = D[67];
    local lu = Wu();
    return lu and type(lu.BanjoCricket) == "table" and lu.BanjoCricket or { };
  end;
      local function Wu(lu) local Gu, Vu = pcall(function() return require(X.Data.BanjoCricket).PlaybackSeconds(lu);
    end);
    return Gu and tonumber(Vu) or lu * 0.65 + 0.5;
  end;
  ju = D[39];
  Su = ju:FindFirstChild("RE/BanjoCricket/Effect");
    if Su then
      d(Su.OnClientEvent, function(ju) if type(ju) ~= "table" then
      return;
    end;
      if ju.Kind == "Playback" and type(ju.Notes) == "table" then
      K.notes, K.listen = ju.Notes, os.clock() + Wu(#ju.Notes);
      elseif ju.Kind == "Note" then
      table.insert(K.acks, { ju.Mushroom, os.clock() });
        if #K.acks > 40 then
        table.remove(K.acks, 1);
      end;
      elseif ju.Kind == "Wrong" then
      K.wrong = os.clock();
      K.notes = nil;
      elseif ju.Kind == "Reset" then
      K.notes = nil;
      elseif ju.Kind == "Solved" then
      K.solved = true;
    end;
  end);
end;
    local function ju(Su) for Wu, Wu in ipairs(Tu:GetTagged("BanjoCricketMushroom")) do
      if Wu:GetAttribute("MushroomIndex") == Su then
      local lu = Wu:FindFirstChild("Hitbox") or Wu:FindFirstChild("Hitbox Part");
        local Gu, Vu = pcall(function() return lu and lu.Position or Wu:GetPivot().Position;
      end);
        if Gu then
          if Vu then
          return Vu;
        end;
      end;
    end;
  end;
  return N[Su];
end;
    local function N() local Su, Wu = pcall(function() return Tu:GetTagged("BanjoCricketNpc")[1]:GetPivot().Position;
  end);
  return Su and Wu or U;
end;
  local function U(...) local Su = D[54];
  local Tu = Su("Build", "EnchantedTreeInterior", "Markers", ...);
  return Tu and Tu:IsA("BasePart") and Tu.Position;
end;
  local function Su() local Tu = D[15];
  local Wu = Tu();
  return Wu ~= nil and(Wu.Position -(U("Passages", "SecretRoomSpawn") or U("SecretRoomSpawn") or x)).Magnitude < 120;
end;
  local function x(Tu) local Wu, lu, Gu = RaycastParams.new(), { }, D[1];
  I:ly(lu, 0, Gu.Character);
  Wu.FilterDescendantsInstances, Wu.FilterType = lu, Enum.RaycastFilterType.Exclude;
  local Gu, Gu, Gu = D[28], D[28], workspace:Raycast(Tu + D[28](0, 20, 0), D[28](0, - 80, 0), Wu);
  lu = nil;
    if Gu then
    Wu = nil;
    Wu, lu = D[28], Gu.Position + D[28](0, 3, 0);
    else
    lu = Gu;
  end;
  return lu or Tu;
end;
  local function Tu(Wu) local lu = D[15];
  local Gu = lu();
    if Gu then
    lu = D[26];
    lu(CFrame.lookAt(Gu.Position, D[28](Wu.X, Gu.Position.Y, Wu.Z)));
  end;
end;
  local function Wu(lu, Gu) local Vu, Ku = ju(lu), D[28];
  local ju = Ku(Vu.X - o.X, 0, Vu.Z - o.Z);
  Ku = ju.Magnitude > 0.1 and ju.Unit;
    if Ku then
    ju = Ku;
    else
    local o = D[28];
    ju =(o(0, 0, 1));
  end;
  Ku = D[53];
    if not(Ku(x(Vu + ju * 6.5), Gu, 60)) then
    return false;
  end;
  Tu(Vu);
  Gu = D[20];
  Ku, Vu = Gu.bat(), D[8];
  Gu = Vu();
    if Ku then
      if not Gu then
      return false;
    end;
    else
    return false;
  end;
  Vu = D[1];
    if Ku.Parent ~= Vu.Character then
    pcall(Gu.EquipTool, Gu, Ku);
    task.wait(0.25);
  end;
  l("RE/BanjoCricket/Aim", lu);
  Vu = os.clock() + 2;
    while os.clock() < Vu and Ku:GetAttribute("CooldownActive") == true and V() <(tonumber(Ku:GetAttribute("CooldownEndTime")) or 0) do
    task.wait(0.05);
  end;
  pcall(Ku.Activate, Ku);
  return true;
end;
  local function o(ju, lu, Gu) local Vu = os.clock() + Gu;
    while os.clock() < Vu do
      if K.wrong > lu then
      return "wrong";
    end;
      for Gu, Gu in ipairs(K.acks) do
        if Gu[1] == ju then
          if Gu[2] > lu then
          return "ok";
        end;
      end;
    end;
    task.wait(0.05);
  end;
end;
  local function ju(lu) local Gu = os.clock() + 300;
  K.notes = nil;
  local Vu, Ku = 0, 0;
    while lu() and os.clock() < Gu do
    local Gu = D[1];
      if Gu:GetAttribute("InEnchantedTree") then
        if not(Su()) then
        return false;
      end;
      else
      return false;
    end;
      if K.solved then
      return true;
      elseif pu().Solved == true then
      return true;
    end;
    Gu = K.notes;
      if Gu then
        if os.clock() < K.listen then
        task.wait(0.05);
        else
        Ku = 0;
        K.notes = nil;
        local hu = D[11];
        hu(("Playing back %d notes"):format(#Gu));
        hu = ipairs;
          for wu, yu in hu(Gu) do
          wu = nil;
            for Gu = 1, 2, 1 do
            Gu = os.clock();
              if not(Wu(yu, lu)) then
              break;
            end;
            wu = o(yu, Gu, 1.6);
              if wu then
              break;
            end;
          end;
            if wu ~= "ok" then
            yu = D[11];
            yu("Missed a note, starting over", "warn");
            break;
          end;
        end;
        Vu = os.clock();
      end;
      else
        if os.clock() - Vu > 4 then
        Ku += 1;
          if Ku > 12 then
          local o = D[11];
          o("The mushrooms do not answer", "warn");
          return false;
        end;
        local o = D[11];
        o("Waking the mushrooms");
        Wu(4, lu);
        Vu = os.clock();
        else
      end;
      task.wait(0.1);
    end;
  end;
  return false;
end;
  local function o(Wu) if Su() then
  return true;
end;
  for lu = 1, 2, 1 do
  lu = D[54];
  local Gu = lu("Build", "EnchantedTreeInterior", "SecretLeapHint", "Streaks");
  local Vu, Ku = Gu and Gu:IsA("BasePart") and Gu.Position or zu, D[15];
  Gu = Ku();
    if not Gu then
    return false;
  end;
  Ku = D[11];
  Ku("Flying to the Secret Leap");
  Ku, lu = D[53], D[28];
    if Ku(lu(Gu.Position.X, Vu.Y + 18, Gu.Position.Z), Wu, 120) then
    local zu, Ku = D[53], D[28];
      if not(zu(Vu + Ku(0, 18, 0), Wu, 120)) then
      return false;
    end;
    else
    return false;
  end;
  lu = D[11];
  lu("Taking the Secret Leap");
  Gu = os.clock() + 8;
    while os.clock() < Gu and(Wu()) and not Su() do
    task.wait(0.1);
  end;
    if Su() then
    task.wait(1);
    return true;
  end;
end;
return false;
end;
  local function zu(Wu) task.wait(5);
    for lu = 1, 3, 1 do
    local Gu, Vu = N(), D[15];
    lu = Vu();
      if lu and(lu.Position - Gu).Magnitude > 9 then
      Vu = D[11];
      Vu("Going to Jitterbug");
      local N = D[28];
      local Ku = N(fu.X - Gu.X, 0, fu.Z - Gu.Z);
      N = Ku.Magnitude > 0.1 and Ku.Unit;
        if N then
        Ku = N;
        else
        local hu = D[28];
        Ku =(hu(0, 0, - 1));
      end;
      local hu, wu = ipairs, { x(Du), x(fu), x(Gu + Ku * 6) };
        for x, x in hu(wu) do
        N = D[53];
          if not(N(x, Wu, 60)) then
          return false;
        end;
      end;
      Tu(Gu);
    end;
    lu = D[11];
    lu("Claiming Cricket's Banjo");
    Gu = D[9];
    lu, Vu = Gu("RF/BanjoCricket/AskClaim");
      if Vu == true then
      return true;
      elseif pu().Claimed == true then
      return true;
    end;
    task.wait(1);
  end;
  return pu().Claimed == true;
end;
  local function N() local x = D[8];
  local Du = x();
    local function Tu() return true;
  end;
    if Du then
    pcall(Du.UnequipTools, Du);
  end;
    if Su() then
    Du, x = U("Passages", "SecretRoomExit") or R, D[53];
    x(Du, Tu, 60);
    local U = os.clock() + 5;
      while os.clock() < U and(Su()) do
      local U, x = D[26], D[27];
      U(x(Du));
      task.wait(0.1);
    end;
  end;
  Tu = D[20];
  Tu.leaveTree();
end;
local U = Lu({ name = "Banjo", mover = true, gap = 3, pri = 6, soft = true });
  U.on = function() local x = D[25];
  return x.banjo and not K.done;
end;
  local function x(R) local Du = D[20];
    if Du.wispSay then
    local Du = D[20];
    Du.wispSay("Banjo cricket: " .. R);
  end;
end;
  U.want = function() if pu().Claimed == true then
  K.done = true;
  return x("done, Cricket's Banjo is yours");
end;
local R = D[1];
  if R:GetAttribute("EnchantedTreeUnlocked") ~= true then
  return x("needs the Enchanted Tree open (finish the wisp quest)");
end;
R = D[20];
  if not(R.bat()) then
  return x("needs a bat in your bag");
end;
  if os.clock() < K.next then
  return;
end;
return true;
end;
  U.run = function(U, R) U = D[20];
    if not(U.needBody()) then
    return x("leaving invisibility first");
  end;
  K.next = os.clock() + 15;
    if D[13](R) then
    U = D[20];
      if not(U.enterTree(R)) then
      return x("could not get into the Enchanted Tree");
    end;
    else
    return x("could not get into the Enchanted Tree");
  end;
    if not(o(R)) then
    N();
    return x("could not take the Secret Leap");
  end;
    if pu().Solved ~= true then
      if not(K.solved) then
        if not(ju(R)) then
        N();
        return x("puzzle not solved, trying again");
      end;
    end;
  end;
    if zu(R) then
    K.done = true;
    c("Banjo", "Cricket's Banjo claimed", "ok");
    x("done, Cricket's Banjo is yours");
  end;
  N();
end;
end)
