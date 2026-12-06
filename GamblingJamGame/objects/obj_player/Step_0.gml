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
}
collision();
CheckIfCanJump();

y += yVelocity;
x += xVelocity;