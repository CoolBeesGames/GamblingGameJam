
function CheckIfCanJump(){
	if place_meeting(x, y+2, obj_collision)
	{
		jumpPossible = true;
		coyoteTimer = coyoteTime;
	}
	else 
	{
	if coyoteTimer < 0 {
		jumpPossible = false;
	}
	else 
	{
		coyoteTimer--
	}
}
}
function Gravity(){
	yVelocity += myGravity
}
function collision(){
	var subPixel = .1;
	var pixelCheck = subPixel * sign(yVelocity);
	if place_meeting(x,y+yVelocity+sign(yVelocity),obj_collision)
	{
		if !place_meeting(x,y+pixelCheck,obj_collision)
		{
			y += pixelCheck;
		}
		yVelocity = 0;
	}
	var pixelCheck = subPixel * sign(xVelocity);
	if place_meeting(x+xVelocity+sign(xVelocity),y,obj_collision)
	{
		collisionAdditional(instance_place(x+xVelocity+sign(xVelocity),y,obj_collision).type, self)
		while !place_meeting(x+pixelCheck,y,obj_collision)
		{
			x += pixelCheck;
		}
		xVelocity = 0;
	}
}
function Jump(){
	if keyboard_check_pressed(vk_space) && jumpPossible
	{
		yVelocity = jumpForce;
	}
	if yVelocity < 0 && !keyboard_check(vk_space)
	{
		yVelocity = max(yVelocity, -1);
	}
}
function WallJump(){
	if keyboard_check_pressed(vk_space)
	{
		yVelocity = jumpForce / 1.5;
		xVelocity = jumpForce * facingDirection;
		movementState = movementStates.wallJump;
		wallJumpTimer = wallJumpTime;
		facingDirection = -facingDirection;
	}
}

enum CollisionType{
	base,
	damage,
	sticky
}

function collisionAdditional(Type, player){
	if movementState == movementStates.base || movementState == movementStates.wallHang
	{
		switch Type{
			case CollisionType.base:
				if facingDirection ==  xMoveInput && !player.jumpPossible{
					movementState = movementStates.wallHang;
				}
				break;
			case CollisionType.damage:
				player.currentHealth--;
				player.movementState = movementStates.damageStun
				break;
			case CollisionType.sticky:
				player.yVelocity = 0;
				player.stickyJumpCount = 0
				player.movementState = movementStates.stuck;
				break;
		}
	}
}