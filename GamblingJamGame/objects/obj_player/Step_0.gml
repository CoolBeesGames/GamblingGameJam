xMoveInput = keyboard_check(ord("D"))-keyboard_check(ord("A"))

switch(movementState)
{
	case movementStates.base:
		xVelocity = xMoveInput * xSpeed;
		if xVelocity != 0{
			facingDirection = sign(xVelocity);
		}
		Gravity();
		Jump();
		break;
	case movementStates.wallHang:
		xVelocity = facingDirection;
		if -facingDirection ==  xMoveInput || !place_meeting(x+facingDirection, y, obj_collision){
			movementState = movementStates.base;
		}
		yVelocity = wallSkid;
		WallJump();
		break;
	case movementStates.wallJump:
		Gravity()
		if wallJumpTimer < 0 {
			movementState = movementStates.base;
		}
		wallJumpTimer--;
		break;
	case movementStates.stuck:
		if keyboard_check_pressed(vk_space){
			if stickyJumpCount >= 3{
				WallJump();
			}
			stickyJumpCount++
		}
		break;
	case movementStates.damageStun:
		if currentIFrames < 0
		{
			movementState = movementStates.base;
		}
		currentIFrames--
		Gravity();
		break;
}
collision();
CheckIfCanJump();

y += yVelocity;
x += xVelocity;