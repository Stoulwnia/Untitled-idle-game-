function love.load(arg)
  if arg[#arg] == "-debug" then require("mobdebug").start() end
  
  mainFont = love.graphics.newFont("fonts/minecraft.ttf", 20)
  
  --ui
  score = {}
  score.ammount = 0
  score.strenght = 0
  
  freddy = {}
  freddy.name = "freddy"
  freddy.cost = 10
  freddy.ammount = 0
  freddy.sprite = love.graphics.newImage("sprites/freddyHeadSprite.png")
  
  
  
  level = {}
  level.main = 1 -- (1)
  level.cameras = 0 -- (2)
  level.minigames = 0 -- (3)
  
  function selectedLevel(number)
    if number == 3 then
     selectedMinigames()
  end
    if number == 2 then
      selectedCameras()
  end
    if number == 1 then
      selectedMain()
    else
    number = 0
  end
end
  

  function selectedMain()
    --reactive pizza
    love.graphics.setColor(255,255,255)
    love.graphics.draw(pizza.sprite,pizza.posX, pizza.posY)
    pizzaHurtbox(mouse.currentX, mouse.currentY)
    
    --drawing the ui
    scenarioButtons(mouse.currentX, mouse.currentY)
    love.graphics.print(score.ammount, 200, 300)
end
  function selectedCameras()
    love.graphics.setColor(255,255,255)
    
    scenarioButtons(mouse.currentX, mouse.currentY)
    love.graphics.print(score.ammount, 750, 20)
    
    animatronicRectangle(165, 100, 500, 450, freddy.name, freddy.ammount, freddy.sprite)
    
    
end
  function selectedMinigames()
    love.graphics.setColor(255,255,255)
   scenarioButtons(mouse.currentX, mouse.currentY) 
end

function animatronicRectangle(x, y, w, h, animatronic, ammount, sprite)
  
  love.graphics.rectangle("fill", x, y, w, h)
  love.graphics.setColor(0,0,1)
  love.graphics.rectangle("fill", x + 5, y - 5 + 400, w - 10, h - 400)
  
  --love.graphics.setColor(1,0,0)
  -- love.graphics.rectangle("fill", x + 20, y + 25, w - 300, h - 250)
  
  love.graphics.setColor(255,255,255)
  love.graphics.draw(sprite, x + 20, y + 27, 0, 3.2,3.2)

end

function scenarioButtons(x, y)
if level.main == 1 then
  
  love.graphics.rectangle("fill", cameras.posX, cameras.posY, cameras.width, cameras.height)
  love.graphics.rectangle("fill", arcade.posX, arcade.posY, arcade.width, arcade.height)
  
  if x > arcade.posX then
  if y > arcade.posY and y < arcade.posY + 500 then
    level.minigames = 3
    level.cameras = 0
    level.main = 0
  end
end

  if y > cameras.posY then
  if x > cameras.posX and x < cameras.posX + 490 then
    level.main = 0 
    level.cameras = 2
    level.minigames = 0
  end 
end
end

if level.cameras == 2 then
  love.graphics.rectangle("fill", camerasleave.posX, camerasleave.posY, camerasleave.width, camerasleave.height)
  if y < camerasleave.posY then
  if x > camerasleave.posX and x < cameras.posX + 490 then
  level.minigames = 0
  level.cameras = 0
  level.main = 1
  end
end


end

if level.minigames == 3 then
  love.graphics.rectangle("fill", minigamesLeave.posX, minigamesLeave.posY, minigamesLeave.width, minigamesLeave.height)
  if y > minigamesLeave.posY then
  if x > minigamesLeave.posX and x < minigamesLeave.posX + 10 then
  level.minigames = 0
  level.cameras = 0
  level.main = 1
  end
end


end
end


function pizzaHurtbox(x, y)
      if y < pizza.posY + 60 and y > pizza.posY - 1 then
      if x > pizza.posX - 5 and x < pizza.posX + 55 then
      
     love.graphics.draw(pizza.sprite_Clicked, pizza.clickedPosX, pizza.clickedPosY, 0, 1.1,1.1)
     pizzaClick(x, y)
    
  end
  end
  end
  function pizzaClick(x, y)
    function love.mousepressed(x, y, button)
    if button == 1 then
      score.ammount = score.ammount + 1
    end
end
    
  end
  
  
  
  pizza = {}
  pizza.posX = 380
  pizza.posY = 270
  pizza.clickedPosX = 377
  pizza.clickedPosY = 267
  pizza.pi = 40
  pizza.sprite = love.graphics.newImage("sprites/pizza.png")
  pizza.sprite_Clicked = love.graphics.newImage("sprites/pizza_Clicked.png")
  
  cameras = {}
  cameras.posX = 165
  cameras.posY = 570
  cameras.width = 500
  cameras.height = 20
  
  camerasleave = {}
  camerasleave.posX = 165
  camerasleave.posY = 20
  camerasleave.width = 500
  camerasleave.height = 20
  
  minigamesLeave = {}
  minigamesLeave.posX = 5
  minigamesLeave.posY = 100
  minigamesLeave.width = 20
  minigamesLeave.height = 400
  
  arcade = {}
  arcade.posX = 775
  arcade.posY = 100
  arcade.width  = 20
  arcade.height = 400
  
  bottom = {}
  bottom.xp = 100
  bottom.yp = 540
  bottom.xs = 0
  bottom.ys = 2
  bottom.sprite = love.graphics.newImage("sprites/background green.png")
  
  --[[
  leftSide = {}
  leftSide.xp = 0
  leftSide.yp = 0
  leftSide.xs = 100
  leftSide.ys = 640
  ]]
  mouse = {}
  mouse.x = love.mouse.getX
  mouse.y = love.mouse.getY
  mouse.clickx = 0
  mouse.clicky = 0
  mouse.currentX = 0
  mouse.currentY = 0
  mouse.spriteIdle = love.mouse.newCursor("sprites/cursor.png",0,0)
  mouse.spritePressed = love.mouse.newCursor("sprites/cursor.pressed.png",0,0)
  
  
      function love.mousereleased(x, y, button)
    if button == 1 then
        love.mouse.setCursor(mouse.spriteIdle)
    end
  end
  
    function love.keypressed(key, unicode)
  if key == "escape" then
        love.event.quit("restart")
    end
  end
end

function love.update(dt)
  mouse.currentX, mouse.currentY = love.mouse.getPosition()
  
  love.mouse.setCursor(mouse.spriteIdle)
  
    function love.mousepressed(x, y, button)
    if button == 1 then
        love.mouse.setCursor(mouse.spritePressed)
        --mouse coords setup
        mouse.clickx = x
        mouse.clicky = y
    end
end
end

function love.draw()
  
  for key, value in next, level do 
    selectedLevel(value) 
  end
  
  love.graphics.setFont(mainFont)
  love.graphics.setColor(0,255,0)
  -- these are the mouse coords in case i need them (remember to remove once done to post the game)
  love.graphics.print("currentX = " .. mouse.currentX, 650, 490)
  love.graphics.print("currentY = " .. mouse.currentY, 650, 520)
  love.graphics.print("clickX = " .. mouse.clickx, 650, 550)
  love.graphics.print("clickY = " .. mouse.clicky, 650, 580)
  
  -- love.graphics.circle("fill", pizza.posX, pizza.posY, pizza.pi)
end