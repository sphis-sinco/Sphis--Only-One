package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import lime.app.Application;

class PlayState extends FlxState
{
	public var bgSide:FlxSprite;
	public var bg:FlxSprite;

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
		bgSide.screenCenter();
		bgSide.x -= bgSide.width;

		add(new FlxText(0, 0, FlxG.width, '${Application.current.meta.get('file')}.${Main.BUILD}'));

		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
