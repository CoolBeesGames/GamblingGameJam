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
		collision();
		break;
	case movementStates.wallHang:
		yVelocity = 0;
		if facingDirection !=  xMoveInput{
			movementState = movementStates.base;
		}
		WallJump();
		break;
	case movementStates.wallJump:
		Gravity()
		if wallJumpTimer < 0 {
			movementState = movementStates.base;
		}
		wallJumpTimer--;
		collision();
		break;
}

CheckIfCanJump();

y += yVelocity;
x += xVelocity;