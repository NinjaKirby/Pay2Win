
function controlSetUp()
{
	
	bufferTime=3
	
	JumpKeyBuffer = 0
	JumpKeyBufferTimer =0
	
	
}



function getControls()
{
	//directional inputs
	rightkey = keyboard_check(vk_right)+ keyboard_check(ord("D"))+ gamepad_button_check(0,gp_padr)
		rightkey = clamp(rightkey, 0, 1)
	
	leftkey = keyboard_check( vk_left )+ keyboard_check(ord("A"))+ gamepad_button_check(0,gp_padl)
		leftkey = clamp(leftkey, 0, 1)
	
	//action inputs
	jumpkeyPressed = keyboard_check_pressed( vk_space)+ keyboard_check(vk_up)+ gamepad_button_check_pressed(0,gp_face1)
		jumpkeyPressed = clamp(jumpkeyPressed, 0, 1)

	jumpkey = keyboard_check( vk_space)+ keyboard_check(vk_up)+ gamepad_button_check(0,gp_face1)
		jumpkey = clamp(jumpkey, 0, 1)

	//Jump key Buffering
	
	if jumpkeyPressed
	{
		
		JumpKeyBufferTimer=bufferTime
		
	}
	
	if JumpKeyBufferTimer > 0
	{
		JumpKeyBuffer=1
		JumpKeyBufferTimer--
		
	} else {
		
		JumpKeyBuffer=0
		
		}

}