-- hub step 48  53_promo#1  (e107_91.lua line 29610, 4358 chars)
S("53_promo#1", function() local L, j, l = Color3.fromRGB, "https://discord.gg/CJK4bs2mgT", { { "#FF6A55", "New Scripts &amp; Updates", "Patch notes and new game scripts are posted there first." }, { "#FFB054", "Giveaways", "Member giveaways and events are announced in the server." }, { "#9AA3FF", "Support", "Ask for help, report bugs and get answers from the team." }, { "#6EE49C", "Suggestions", "Request features and vote on what gets added next." } };
  local K, h, w = 11.4 + #l * 3.35 + 2.4 + 0.4, { Perks = { } }, 0;
    local function i() local C = pcall(setclipboard or toclipboard, j);
    c(C and "Discord Link Copied" or "Discord Link", j);
      if not(h.Copy) then
      return;
    end;
    w += 1;
    local N = w;
    h.Copy.Set({ Text = C and "<b>Copied!</b>" or "<b>See Notice</b>", Background = C and "#2EB070" or "#5865F2" });
      task.delay(1.8, function() if N == w then
      h.Copy.Set({ Text = "<b>Copy Link</b>", Background = "#5865F2" });
    end;
  end);
end;
  local function w(C, ...) local N = { ... };
    for q, q in ipairs(N) do
    q.Set({ Width = C });
  end;
end;
  local function C(N, q, Y) q = math.max(q / math.max(Y, 1), 14) - 0.4;
  w(q, h.Hero, h.Invite, h.Header, h.Tip);
  w(math.max(1, q - 5.2 - 0.5), h.Title, h.Subtitle, h.Members);
  w(math.max(1, q - 6.4 - 1.5), h.Label, h.Link);
  N, Y = h.Copy.Set, { };
  Y.X = q - 6.4 - 0.5;
  N(Y);
    for N, N in ipairs(h.Perks) do
    w(q, N[1]);
    w(math.max(1, q - 1.2), N[2], N[3]);
  end;
end;
  local function w(N) local q = ColorSequenceKeypoint.new;
    local function Y(E, o, Q, U, H, x, R, B) B = B or { };
    B.Parent, B.X, B.Y, B.Height, B.Scale, B.Text, B.Color, B.Wrap = E, o, Q, U, H, x, R, B.Wrap or false;
    return N:Text(B);
  end;
  h.Hero = N:Frame({ Name = "Hero", X = 0.2, Y = 0.2, Height = 5.4, Background = "#FFFFFF", Gradient = ColorSequence.new(L(74, 24, 18), L(14, 11, 15)), GradientRotation = 0, Corner = 0.35, StrokeColor = "#FF6A40", StrokeThickness = 0.0909, StrokeTransparency = 0.55 });
  N:Image({ Parent = h.Hero, X = 0.5, Y = 0.6000000000000001, Width = 4.2, Height = 4.2, Image = u[2]("logo") });
  h.Title = Y(h.Hero, 5.2, 0.45, 1.6, 1.45, "<b>TRINITY</b>", nil, { Gradient = ColorSequence.new({ q(0, L(255, 218, 96)), q(0.5, L(255, 152, 60)), q(1, L(255, 82, 64)) }), GradientRotation = 0, TextStrokeTransparency = 1 });
  h.Subtitle = Y(h.Hero, 5.2, 2.1, 1, nil, "Official Discord Community", "#DCDCE8");
  h.Members = Y(h.Hero, 5.2, 3.3, 1.2, nil,("<font color=\"#6EE49C\">%s</font>  <b>%s</b>  <font color=\"#B8B8CC\">Members</font>"):format(utf8.char(9679), "180K+"));
  h.Invite = N:Frame({ Name = "Invite", X = 0.2, Y = 6.2, Height = 3.6, BackgroundTransparency = 0.5, Corner = 0.35, StrokeColor = "#5865F2", StrokeThickness = 0.0909, StrokeTransparency = 0.35 });
  h.Label = Y(h.Invite, 0.6, 0.35, 0.9, 0.78, "<b>INVITE LINK</b>", "#9C9CB4");
  h.Link = Y(h.Invite, 0.6, 1.35, 1.6, 1.05, j:sub(9), nil, { Font = "code" });
  h.Copy = N:Button({ Parent = h.Invite, Y = 0.8, Width = 6.4, Height = 2, Text = "<b>Copy Link</b>", Background = "#5865F2", BackgroundTransparency = 0, HoverTransparency = 0.15, PressTransparency = 0.3, StrokeColor = "#9AA3FF", StrokeThickness = 0.0909, Callback = i });
  h.Header = Y(nil, 0.30000000000000004, 10.45, 1, 0.8, "<b>WHAT YOU GET</b>", "#9C9CB4");
    for j, E in ipairs(l) do
    q = N:Frame({ Name = "Perk", X = 0.2, Y = 11.4 +(j - 1) * 3.35 + 0.2, Height = 3, BackgroundTransparency = 0.68, Corner = 0.35 });
    N:Frame({ Parent = q, X = 0.3, Y = 0.45, Width = 0.22, Height = 2.1, Background = E[1], Corner = 0.11 });
    h.Perks[j] = { q, Y(q, 0.85, 0.3, 1.1, nil, "<b>" .. E[2] .. "</b>", E[1]), Y(q, 0.85, 1.35, 1.5, 0.86, E[3], "#C8C8D8", { Wrap = true }) };
  end;
  h.Tip = Y(nil, 0.30000000000000004, K - 2.2 - 0.2, 2, 0.8, "Paste the copied link into your browser or the Discord app to join.", "#8A8AA2", { Wrap = true });
  N:SetContentLines(K);
  N:OnResize(C);
end;
local j, l = Xu.Community, { Name = "Discord", ShowTitle = false, Layout = "free" };
l.Style, l.Build = { TextScale = 0.84, LineHeight = 1.1, MinLines = math.ceil(K), MaxLines = math.ceil(K), BackgroundTransparency = 0.5, ScrollBarColor = L(170, 174, 184), TextColor = L(255, 255, 255), TextStrokeTransparency = 0.7 }, w;
j:Surface(l);
Xu.Community:Button("Copy Discord Link", nil, i);
end)
