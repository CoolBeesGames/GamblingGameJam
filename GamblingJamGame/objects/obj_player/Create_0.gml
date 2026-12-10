xSpeed = 10;
xVelocity = 0;
yVelocity = 0;
myGravity = 0.6;
wallSkid = 0.3;
jumpForce = -16;
enum movementStates{
	base,
	wallHang,
	wallJump,
	stuck,
	damageStun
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

stickyJumpCount = 0;

maxHealth = 5;
currentHealth = 5;
iFrames = 10;
currentIFrames = 0;