if(global.arenaShrink)
{
    repeat(global.extraFrames + 1)
    {
        ticks++;
        if (ticks >= ticksUntilShrink)
		{
		    if (radius > minSize)
		    {
		        radius--;
		        
		    }

		    ticks = 0;
		} 
    }
}
alarm[0] = global.GAME_SPEED;

