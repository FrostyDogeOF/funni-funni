function love.draw()
    sprm:draw()
    stateManager:draw()
    love.graphics.print("FPS: "..FPS:getFps(), 0, 0)
    love.graphics.print("Testing x3", 300, 400)
end

