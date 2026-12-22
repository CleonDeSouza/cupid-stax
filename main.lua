function love.load()
  -- Runs once when the game starts.
  love.window.setTitle("Stax")
  cam = 0
  bigFont = love.graphics.newFont("fonts/Mochi-Playful-Demo.ttf",48)
  smallFont = love.graphics.newFont("fonts/Soto-Retro-Demo.ttf",16)
  placeSound = love.audio.newSource("sfx/sound-effect.wav", "static")

  blocks = {
    {0.937, 0.278, 0.435}, -- #EF476F
    {1.000, 0.820, 0.400}, -- #FFD166
    {0.024, 0.839, 0.627}, -- #06D6A0
    {0.067, 0.541, 0.698}, -- #118AB2
    {0.027, 0.231, 0.298}, -- #073B4C
}

  blockHeight = 36
  stack = { { x = 265, y = 380, w = 220, color = blocks[1] } }
  moving = { x = 0, y = 380 - blockHeight, w = 220, dir = 1, color = blocks[2] }
    gameOver = false
  cam = 0
end

function love.draw()
 love.graphics.clear(0.53, 0.81, 0.98)
  love.graphics.push()
  love.graphics.translate(0, cam)

  for _, b in ipairs(stack) do
    love.graphics.setColor(b.color)
    love.graphics.rectangle("fill", b.x, b.y, b.w, blockHeight - 2, 6, 6)
  end

  love.graphics.setColor(1, 1, 1, 0.4)
  local top = stack[#stack]
  love.graphics.rectangle("fill", top.x, -cam, 2, 450)
  love.graphics.rectangle("fill", top.x + top.w - 2, -cam, 2, 450)

  love.graphics.setColor(moving.color)
  love.graphics.rectangle("fill", moving.x, moving.y, moving.w, blockHeight - 2, 6, 6)

  love.graphics.pop()
  love.graphics.setColor(1,1,1)
  love.graphics.setFont(bigFont)
  love.graphics.printf(tostring((#stack - 1)), 0, 0, 750, "left")
 if gameOver then
    love.graphics.setColor(0.03, 0.10, 0.22, 0.95)
    love.graphics.rectangle("fill", 0, 0, 800, 650)

    if (#stack - 1) <= 10 then
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(bigFont)
    love.graphics.printf("Rank: A newbie", 0, 155, 750, "center") end

    if (#stack - 1) > 10 and (#stack - 1) <= 50 then
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(bigFont)
    love.graphics.printf("Rank: A normi", 0, 155, 750, "center") end

    if (#stack - 1) > 50 and (#stack - 1) < 100 then
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(bigFont)
    love.graphics.printf("Rank: An advanced newbie", 0, 155, 750, "center") end
    
    if (#stack - 1) >= 100 then
    love.graphics.setColor(1.0, 0.41, 0.71)
    love.graphics.setFont(bigFont)
    love.graphics.printf("Rank: Prime LeBron James of Stax", 0, 155, 750, "center") end
    
    love.graphics.setColor(1, 0.82, 0.40)
    love.graphics.setFont(smallFont)
    love.graphics.printf("SCORE = " .. (#stack - 1)*100, 0, 400, 750, "center")

  end

end


function love.update(dt)
  if gameOver then return end
  moving.x = moving.x + moving.dir * 250 * dt
  if moving.x + moving.w > 750 then moving.dir = -1 end
  if moving.x < 0 then moving.dir = 1 end
  local target = math.max(0, 220 - moving.y)
  cam = cam + (target - cam) * 5 * dt
end

function love.mousepressed()
  if gameOver then love.load() return end
  local top = stack[#stack]
  local left = math.max(moving.x, top.x)
  local w = math.min(moving.x + moving.w, top.x + top.w) - left
  if w <= 0 then gameOver = true return end

  table.insert(stack, { x = left, y = moving.y, w = w, color = moving.color })
  placeSound:stop()
  placeSound:play()
  moving = {
    x = 0, y = moving.y - blockHeight, w = w, dir = 1,
    color = blocks[(#stack % #blocks) + 1]
  }
  end

  function love.keypressed(k)
    if k == "space" then love.mousepressed() end
end
