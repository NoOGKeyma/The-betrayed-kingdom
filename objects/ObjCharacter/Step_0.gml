rightkey = keyboard_check(ord("D"));
leftkey = keyboard_check(ord("A"));
jumpkeypresssed = keyboard_check_pressed(ord("W"));
attackkey = mouse_check_button_pressed(mb_left);
healkey = mouse_check_button_pressed(mb_right);


if (rightkey == true) {face = 1;}
if (leftkey == true) {face = -1;}


//in x eje

	WallJDelay = max(WallJDelay-1,0)
	if (WallJDelay == 0)
	{
		moveDir = rightkey - leftkey;

		xspd = moveDir * movespd;

		var _subPixel = .5;
		if place_meeting(x + xspd, y, ObjWall) {
	
			var pixelcheck = _subPixel * sign(xspd);
			while !place_meeting(x + pixelcheck, y, ObjWall) {
				x +=pixelcheck;	
			}	
			xspd = 0;
		}

		x += xspd;
	}


// in y eje

    //gravedad

	yspd += grav;

	//if yspd > termVel {yspd = termVel; };
	//jump 
	if jumpkeypresssed && place_meeting(x,y+1, ObjWall){
		
		yspd = jspd;
	}
	
//wallJump

	OnWall = place_meeting(x+1,y,ObjWall) - place_meeting(x-1, y,ObjWall);
	
	if (OnWall !=0) && (!OnGround)&&(jumpkeypresssed)
	{
		WallJDelay = WallJdelayMax;
		count = 0;
		xspd = -OnWall*Wxspd;
	    x += xspd;
		yspd = Wjspd;
	}

//dustpart	
if (!OnGround)
{
	if (OnWall != 0){
		var side = bbox_left;
		if (OnWall == 1)side = bbox_right;
		dust++;
		if ((dust>2) && (yspd > 0)) with (instance_create_layer(side,bbox_top,"Behind",ObjDust)){
		     other.dust = 0;
			 hspeed = -other.OnWall*0.5;
		}
		
	}else{
	dust = 0;
	
	}
}	
	
//colision
	
	var _subPixel = .5;
	if place_meeting(x, y + yspd, ObjWall)
	{
		OnGround = true;
		var pixelcheck = _subPixel*sign(yspd);
		while !place_meeting(x, y + pixelcheck, ObjWall)
		{
			y += pixelcheck;
		}
	
		yspd = 0;
	
	}else { OnGround=false; }
	y += yspd; 
	
// vida

if vida <=0{
	sprite_index = Sprite4_1;
	instance_destroy(ObjCharacter);
}


//weapons


if place_meeting(x,y,ObjPistol) && keyboard_check(ord("E"))
{
    hasWeapon = true;
	range = ObjPistol.rangex;
	Def = ObjPistol.Defensa;
	jspd = ObjPistol.jump;
	movespd = ObjPistol.xspd;
	heal = 0;
	mana = 0;

}

else if place_meeting(x,y,ObjBook) && keyboard_check(ord("E"))
{
    hasWeapon = true;
	range = ObjBook.rangex;
	Def = ObjBook.Defensa;
	jspd = ObjBook.jump;
	movespd = ObjBook.xspd;
	heal = 5;
	mana = 20;

}

else if place_meeting(x,y,ObjSword) && keyboard_check(ord("E"))
{
    hasWeapon = true;
	range = ObjSword.rangex;
	Def = ObjSword.Defensa;
	jspd = ObjSword.jump;
	movespd = ObjSword.xspd;
	heal = 0;
    mana = 0;
}



//attack

if (hasWeapon == true){
	if (attackkey == true)
	{
		var c = (50 + range) * face ;
		instance_create_layer(ObjCharacter.x + c, ObjCharacter.y,"Behind",ObjHitbox);
   
	}
	if (healkey == true){
		if (mana > 0){
			mana -= 5;
			vida += heal;
			if (vida > 20)
				{vida = 20;}
		}
	}
}