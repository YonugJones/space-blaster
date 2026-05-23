Player = Object:extend() -- create Player class

function Player:new(x, y)
  self.image = love.graphics.newImage('sprites/player.png')
  self.speed = 500
  self.x = x
  self.y = y
  self.r = math.pi                               -- rotate image 180 so ship faces down
  self.sx = 0.2                                  -- scale the image down horizontally
  self.sy = 0.2                                  -- scale the image down vertically
  self.ox = self.image:getWidth() / 2            -- center the x origin point
  self.oy = self.image:getHeight() / 2           -- center the y origin point
  self.width = self.image:getWidth() * self.sx   -- get width to use for player boundary
  self.height = self.image:getHeight() * self.sy -- get width for better missile placement
end

function Player:update(dt)
  -- Player movement
  if love.keyboard.isDown('right') then
    self.x = self.x + self.speed * dt
  elseif love.keyboard.isDown('left') then
    self.x = self.x - self.speed * dt
  end

  -- Keep player in bounds
  local window_width = love.graphics.getWidth()
  if self.x - self.width / 2 < 0 then
    self.x = self.width / 2
  elseif self.x + self.width / 2 > window_width then
    self.x = window_width - self.width / 2
  end
end

function Player:draw()
  -- drawable,x,y,r,sx,sy,ox,oy
  love.graphics.draw(self.image, self.x, self.y, self.r, self.sx, self.sy, self.ox, self.oy)
end

function Player:shootMissile(key)
  if key == 'space' then
    table.insert(missileList, Missile(self.x, self.y))
  end
end
