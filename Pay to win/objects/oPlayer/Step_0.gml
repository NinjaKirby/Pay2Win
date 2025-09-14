//Get inputs

getControls()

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
	
	//reset/prepare jump varibales
	if OnGround
	{
		JumpCount = 1
		JumpHoldTimer=0
		
	}else{
		
		// no extra jump
		if JumpCount == 0 { JumpCount = 1}
	}
	
	//initiate the Jump
	
		if JumpKeyBuffer && JumpCount < JumpMax
		{
			//Reset the buffer
			JumpKeyBuffer = false
			JumpKeyBufferTimer= 0
		
			//increased jumps
			JumpCount++
		
			//set the jump hold timer
			JumpHoldTimer=JumpHoldFrames[JumpCount]
		}
	
		//cut off the jump by releasing the jump
		if !jumpkey{JumpHoldTimer = 0}
	
		// jump based on the timer/holding the button
		if JumpHoldTimer > 0
		{
			//constantly set the yspd to be to be jump speed
			yspd=jspd [JumpCount]
			//count down
			JumpHoldTimer--
		
		}

		//cap falling speed
		if yspd=tremVel{yspd = tremVel}

	//Y colision
	
			var _subPixal = .5
		if place_meeting(x, y+ yspd, oWall)
		{
			// Scoot up to the wall prescisaly 
			var _pixalCheack = _subPixal* sign (yspd)
			while !place_meeting(x,y+ _pixalCheack, oWall){y+=_pixalCheack}
			
			//bonk code
			if yspd<0{JumpHoldTimer=0}
		
			//set yspd to 0 to colide
			yspd=0
	
		}
	//Set if i am on the ground
	if yspd >= 0 && place_meeting( x, y+1,oWall){
		OnGround=true
	}else{
		OnGround = false 	
	}
	
	//move
	y+= yspd