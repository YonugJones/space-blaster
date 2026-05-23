Missile = Object:extend() -- create Missile class

function Missile:new(x, y)
  self.image = love.graphics.newImage('sprites/missile.png')
  self.speed = 700
  self.dead = false
  self.x = x
  self.y = y
  self.r = math.pi                               -- rotate image so missile is looking down
  self.sx = 0.07                                 -- scale image down horizontally
  self.sy = 0.07                                 -- scale image down vertically
  self.ox = self.image:getWidth() / 2            -- centralize x origin point
  self.oy = self.image:getHeight() / 2           -- centralize y origin point
  self.width = self.image:getWidth() * self.sx   -- get width for collision detection on enemy
  self.height = self.image:getHeight() * self.sy -- get height for collision detection on enemy
end

function Missile:update(dt)
  self.y = self.y + self.speed * dt -- Missile travels down

  if self.y + self.height / 2 > love.graphics.getHeight() then
    love.load()
  end
end

function Missile:draw()
  -- drawable,x,y,r,sx,sy,ox,oy
  love.graphics.draw(self.image, self.x, self.y, self.r, self.sx, self.sy, self.ox, self.oy)
end

function Missile:checkCollision(obj)
  local self_left = self.x - self.width / 2
  local self_right = self.x + self.width / 2
  local self_top = self.y - self.height / 2
  local self_bottom = self.y + self.height / 2

  local obj_left = obj.x - obj.width / 2
  local obj_right = obj.x + obj.width / 2
  local obj_top = obj.y - obj.height / 2
  local obj_bottom = obj.y + obj.height / 2

  if self_left < obj_right
      and self_right > obj_left
      and self_top < obj_bottom
      and self_bottom > obj_top then
    self.dead = true
    score = score + 1

    if obj.speed > 0 then
      obj.speed = obj.speed + 50
    else
      obj.speed = obj.speed - 50
    end
  end
end
