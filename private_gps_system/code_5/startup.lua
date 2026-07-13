local modem = peripheral.find("modem")
if not modem then
    print("no modem found")
    return
end

local SECRET_CHANNEL = 4242
local PASSWORD = "my_secret_password"

local myX, myY, myZ = -5012, -34, 5628
myX = myX + 328
myY = myY + 3
myZ = myZ + 667

modem.open(SECRET_CHANNEL)
print("Hosted on channel " .. SECRET_CHANNEL)

while true do
    local event, side, channel, replyChannel, message, distance = os.pullEvent("modem_message")

    if channel == SECRET_CHANNEL and type(message) == "table" and message.password == PASSWORD then

        local response = { myX, myY, myZ }

        modem.transmit(replyChannel, SECRET_CHANNEL, response)
        print("Got request at the distance of " .. (distance and math.floor(distance) or "unknown (cross-dimension)"))
    end
end
