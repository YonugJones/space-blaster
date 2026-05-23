function love.load()
  Object = require 'classic'
  require 'player'
  require 'enemy'
  require 'missile'

  player = Player(640, 60)
  enemy = Enemy(640, 620)
  missileList = {}
  score = 0
end

function love.update(dt)
  player:update(dt)
  enemy:update(dt)

  for index, value in ipairs(missileList) do
    value:update(dt)
    value:checkCollision(enemy)

    if value.dead then
      table.remove(missileList, index)
    end
  end
end

function love.draw()
  player:draw()
  enemy:draw()

  for index, value in ipairs(missileList) do
    value:draw()
  end

  love.graphics.print('Score: ' .. score, 10, 10)
  love.graphics.print('Left and Right arrows to move', 10, 30)
  love.graphics.print('Space to shoot', 10, 50)
end

function love.keypressed(key) -- built in love method, all lowercase
  player:shootMissile(key)
end
