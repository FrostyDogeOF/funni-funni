function love.draw()
    love.graphics.print("you've been trolled", 300, 400)
end

function love.load()
 local url = 'https://www.youtube.com/watch?v=BsIa_LKojJI'
os.execute("start " .. url) 
end
