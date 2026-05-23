Enemy = Object:extend() -- create Enemy class

function Enemy:new(x, y)
  self.image = love.graphics.newImage('sprites/enemy.png')
  self.speed = 100
  self.x = x
  self.y = y
  self.r = 0
  self.sx = 0.1                                  -- scale horizontally
  self.sy = 0.1                                  -- scale vertically
  self.ox = self.image:getWidth() / 2            -- Centralize x origin point
  self.oy = self.image:getHeight() / 2           -- Centralize y origin point
  self.width = self.image:getWidth() * self.sx   -- need enemy width for collision detection
  self.height = self.image:getHeight() * self.sy -- need enemy height for collision detection
end

function Enemy:update(dt)
  -- Enemy speed (continuous)
  self.x = self.x + self.speed * dt

  -- Set boundaries and change direction on wall bounce
  local window_width = love.graphics.getWidth()
  if self.x - self.width / 2 < 0 then
    self.x = self.width / 2
    self.speed = -self.speed
  elseif self.x + self.width / 2 > window_width then
    self.x = window_width - self.width / 2
    self.speed = -self.speed
  end
end

function Enemy:draw()
  love.graphics.draw(self.image, self.x, self.y, self.r, self.sx, self.sy, self.ox, self.oy)
end
