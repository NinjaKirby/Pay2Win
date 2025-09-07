//Get inputs

rightkey = keyboard_check(vk_right)
leftkey = keyboard_check( vk_left )
jumpkeyPressed = keyboard_check_pressed( vk_space)

//XMmovement
	//Direction
	movedir = rightkey - leftkey

	//Get our xspd
	xspd = movedir * moveSpd

	//x collision
	var _subPixal = .5
	if place_meeting( x+ xspd, y, oWall)
	{

		//Scoot up to wall prescisly 
		var _pixalCheack = _subPixal * sign(xspd)
		while !place_meeting( x+ _pixalCheack, y, oWall)
		{
			x+= _pixalCheack
		}
		//Set xspd to zero to "colide"
		xspd=0
	}

	//Move

	x+= xspd
	
//Y Movement

	//Gravity
	yspd +=grav
	
	//cap falling speed
	if yspd > tremVel {yspd = tremVel}
	
	//Jump
	
	if jumpkeyPressed && place_meeting( x, y+1,oWall)
	{
		yspd=jspd
	}
	
	//Y colision
	
		var _subPixal = .5
	if place_meeting(x, y+ yspd, oWall)
	{
		// Scoot up to the wall prescisaly 
		var _pixalCheack = _subPixal* sign (yspd)
		while !place_meeting(x,y+ _pixalCheack, oWall)
		{
		
			y+=_pixalCheack
		}
	
		//set yspd to 0 to colide
		yspd=0
	
	}

	//move
	y+= yspd