xSpeed = 10;
xVelocity = 0;
yVelocity = 0;
myGravity = 0.6;
wallSkid = 0.3;
jumpForce = -16;
enum movementStates{
	base,
	wallHang,
	wallJump
}
movementState = movementStates.base;
jumpPossible = false;
facingDirection = 1;
xMoveInput = 1;

//timers
coyoteTime = 10;
coyoteTimer = 0;
wallJumpTime = 10;
wallJumpTimer = 0;