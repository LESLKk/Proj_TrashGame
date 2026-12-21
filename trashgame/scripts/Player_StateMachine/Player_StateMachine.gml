function Scr_PlayerWalk(){
	var key_dir = keyboard_check(ord("D"));
	var key_cim = keyboard_check(ord("W"));
	var key_esq = keyboard_check(ord("A"));
	var key_bai = keyboard_check(ord("S"));
	var key_dash = mouse_check_button_pressed(mb_right);
	var key_atk = mouse_check_button_pressed(mb_left);
	
	var move = key_dir or key_esq or key_cim or key_bai;
	
	var xDir = key_dir - key_esq;
	var yDir = key_bai - key_cim;
	velocDir = point_direction(x,y,x+xDir,y+yDir);

	if move{
		Hveloc = lerp(Hveloc,lengthdir_x(Veloc,velocDir),Acl);
		Vveloc = lerp(Vveloc,lengthdir_y(Veloc,velocDir),Acl);
	}

	else{
		Hveloc = lerp(Hveloc,0,Acl);
		Vveloc = lerp(Vveloc,0,Acl);
		
		if Hveloc <= Acl
		{
			Hveloc = 0;
		}
		
		else if Vveloc <= Acl
		{
			Vveloc = 0;
		}
	}


	if place_meeting(x+Hveloc,y,Obj_Parede)
	{
		while !place_meeting(x+sign(Hveloc),y,Obj_Parede)
		{
			x += sign(Hveloc);
		}
	
		Hveloc = 0;
	}

	if place_meeting(x,y + Vveloc,Obj_Parede)
	{
		while !place_meeting(x,y+sign(Vveloc),Obj_Parede)
		{
			y += sign(Vveloc);
		}
	
		Vveloc = 0;
	}


	x += Hveloc;
	y += Vveloc;
	
	
	if key_dash{
		alarm[0] = dashTime;
		dashDir = point_direction(x,y,mouse_x,mouse_y);
		state = Scr_PlayerDash;
	}
	
	
}


function Scr_PlayerDash(){
    Hveloc = lengthdir_x(DashVeloc, dashDir);
    Vveloc = lengthdir_y(DashVeloc, dashDir);

    with(instance_create_depth(x, y, depth + 1, oTrail)) {
        sprite_index = other.sprite_index;
        image_blend = c_aqua;
        image_alpha = .7;
    }

    if (place_meeting(x + Hveloc, y, Obj_Parede)) {
        while (!place_meeting(x + sign(Hveloc), y, Obj_Parede)) {
            x += sign(Hveloc);
        }
        Hveloc = 0;
    }
    x += Hveloc;

    
    if (place_meeting(x, y + Vveloc, Obj_Parede)) {
        while (!place_meeting(x, y + sign(Vveloc), Obj_Parede)) {
            y += sign(Vveloc);
        }
        Vveloc = 0;
    }
    y += Vveloc;

    x = round(x);
    y = round(y);
}