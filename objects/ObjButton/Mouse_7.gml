
switch (button_id)
{
	case 0: //Resume
	ObjPause.paused = false;
	ObjPause.update_pause();
	break;
	
	case 1: //Retry
	
	game_restart();
	break;
	
	case 2: //Quit
	game_end();
	
	break;
}
	