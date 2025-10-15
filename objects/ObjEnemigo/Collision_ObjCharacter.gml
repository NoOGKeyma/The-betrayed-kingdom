//ObjCharacter.x = ObjCharacter.x - 50;
//ObjCharacter.y = ObjCharacter.y - 10;

xrest = ObjCharacter.moveDir * 30;
ObjCharacter.x = ObjCharacter.x - xrest;

ObjCharacter.Def = ObjCharacter.Def - ataque;
if ObjCharacter.Def <=0
{
	
ObjCharacter.vida = ObjCharacter.vida - ataque;

}

