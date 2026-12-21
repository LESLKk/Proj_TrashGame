

//colocar as cordenadas pra ir

x_to = follow.x;
y_to = follow.y;

//dando update na posicao da camera

var _dx = (x_to - x);
var _dy = (y_to - y);

x += _dx/10;
y += _dy/10;

// manter a camera na sala

x = clamp(x,0+view_w_half,room_width-view_w_half);
y = clamp(y,0+view_h_half,room_height-view_h_half);

//mandar a view seguir o objetoadkjasdhdlfkjsahlfkdjhsdafkluh 

camera_set_view_pos(cam,x-view_w_half,y-view_h_half);
