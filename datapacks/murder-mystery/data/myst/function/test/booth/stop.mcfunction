# Called when the booth test ends, or by an admin to end it early. Moves everyone back.
schedule clear myst:test/booth/begin
schedule clear myst:test/booth/tick
function myst:booth/close_all
tag @a remove myst.booth_test
