
love.physics.setMeter(5)
local world = love.physics.newWorld(0,5000)

function love.load()
	player = {x = 100, y = 0, w = 10, h = 10, lastX = nil, lastY = nil, speed = 5}
	obstacles = {
		{x = 52, y = 194, w = 100, h = 100},
		{x = 452, y = 194, w = 100, h = 100}
	}
	
	moveVec = {x = 0, y = 0}
	
	player.body = love.physics.newBody(
		world,player.x + player.w/2,
		player.y + player.h/2,
		"dynamic"
	)
	player.shape = love.physics.newRectangleShape(
		player.w,
		player.h
	)
	player.fixture = love.physics.newFixture(
	player.body,
	player.shape
	)
	
	for i in pairs(obstacles) do
		obstacles[i].body = love.physics.newBody(
			world,
			obstacles[i].x + obstacles[i].w/2,
			obstacles[i].y + obstacles[i].h/2
		)
			obstacles[i].shape = love.physics.newRectangleShape(
			obstacles[i].w,
			obstacles[i].h
		)
			obstacles[i].fixture = love.physics.newFixture(
			obstacles[i].body,
			obstacles[i].shape
		)
	end
end

function love.update(dt)

	world:update(dt)
	player_input()
	
	x,y = player.body:getPosition()
	
	player.x = x - player.w/2
	player.y = y - player.h/2
	
end

function love.draw()
	
	love.graphics.setColor(1,0,0)
	love.graphics.print(player.x .. " " .. player.y)
	
	love.graphics.print(moveVec.x .. " " .. moveVec.y, 100)
	
	for i in pairs(obstacles) do
		love.graphics.rectangle("fill", obstacles[i].x, obstacles[i].y, obstacles[i].w, obstacles[i].h)
	end
	
	love.graphics.setColor(1,1,1)
	love.graphics.rectangle("fill", player.x, player.y, player.w, player.h)
	
end

-- // -- // -- // -- // -- // -- // -- //


function player_input()

	local speed = 500
	local dx,dy = 0,0
	
	if love.keyboard.isDown("w") then
		dy = - speed
	end
	if love.keyboard.isDown("a") then
		dx = - speed
	end
	if love.keyboard.isDown("s") then
		dy = speed
	end
	if love.keyboard.isDown("d") then
		dx = speed
	end
	
	player.body:setLinearVelocity(dx,dy)
	
	player.x = player.x + moveVec.x * player.speed
	player.y = player.y + moveVec.y * player.speed

end

function love.keyreleased(key)
end

