package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;
import lime.app.Application;

class PlayState extends FlxState
{
	public var bgSide:FlxSprite;
	public var bg:FlxSprite;

	public var left:Bool = false;
	public var moving:Bool = false;

	override public function create()
	{
		bgSide = new FlxSprite().loadGraphic(Assets.getImagePath('bg-hall'));
		bgSide.scale.set(4, 4);
		bgSide.updateHitbox();
		add(bgSide);

		bg = new FlxSprite().loadGraphic(Assets.getImagePath('bg-section'));
		bg.scale.set(4, 4);
		bg.updateHitbox();
		add(bg);

		bg.screenCenter();

		add(new FlxText(0, 0, FlxG.width, '${Application.current.meta.get('file')}.${Main.BUILD}'));

		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		bgSide.screenCenter();
		/* switch (left)
			{
				case true:
					bgSide.x -= bgSide.width;
				case false:
					bgSide.x += bgSide.width;
		}*/

		if (FlxG.keys.justReleased.LEFT && !moving)
		{
			moving = true;
			left = true;
		}
		if (FlxG.keys.justReleased.RIGHT && !moving)
		{
			moving = true;
			left = false;
		}

		/** idgaf **/
		if (FlxG.keys.justReleased.A && !moving)
		{
			moving = true;
			left = true;
		}
		if (FlxG.keys.justReleased.D && !moving)
		{
			moving = true;
			left = false;
		}

		if (moving)
		{
			FlxTween.tween(bg, {x: (left) ? (640 + 64) : -(640 + 64)}, 0.5, {
				onComplete: tween ->
				{
					left = !left;
					bg.x = (left) ? (640 + 64) : -(640 + 64);
				}
			});

			FlxTimer.wait(1, () ->
			{
				FlxTween.cancelTweensOf(bg);
				FlxTween.tween(bg, {x: 0}, 0.5, {
					onComplete: tween ->
					{
						moving = false;
					}
				});
			});
		}
	}
}
