package;

#if desktop
import Discord.DiscordClient;
#end
import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.FlxSubState;
import flixel.addons.transition.FlxTransitionableState;
import flixel.graphics.atlas.FlxAtlas;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.math.FlxPoint;
import flixel.system.FlxSound;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import haxe.Json;
import lime.utils.Assets;
import flixel.group.FlxSpriteGroup;
import openfl.Lib;
import flixel.effects.FlxFlicker;
import flixel.group.FlxGroup.FlxTypedGroup;
import WeekData;
import flixel.addons.display.FlxBackdrop;

class StoryMenuState extends MusicBeatState
{
	var week1:FlxSprite;
	var o:FlxSprite;
	var lol:Bool = false;
	var lol2:Bool = false;
	var lol3:Bool = false;
	var canExit:Bool = true;
	var week1text:FlxText;
	var week2text:FlxText;
	var week2:FlxSprite;
	var week3:FlxSprite;
	var week3text:FlxText;
	var arrowshit:FlxSprite;
	var menuItems:FlxTypedGroup<FlxSprite>;
	var text:FlxText;
	var text2:FlxText;

	var bg:FlxSprite = new FlxSprite();

	public static var bgPaths:Array<String> = 
	[
		'menuDesat'
	];

	public static var weekCompleted:Map<String, Bool> = new Map<String, Bool>();

	override function create()
	{
		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();
		
		#if desktop
		// Updating Discord Rich Presence
		DiscordClient.changePresence("In Story Menu", null);
		#end

		#if android
		addVirtualPad(FULL, A_B_X_Y);
		addPadCamera();
		#end
		
		super.create();

		FlxG.mouse.visible = true;

		if (CoolUtil.difficultyString() == 'EXPERT')
		{
			FlxG.switchState(new CrasherState());
		}

		bg.loadGraphic(randomizeBG());
		bg.color = 0xFF202020;
		bg.scrollFactor.set();
		add(bg);

		var slider2:FlxBackdrop;
		#if (flixel  < "5.0.0")
		slider2 = new FlxBackdrop(Paths.image('hahaslider'),1,0,true,false);
		#else
		slider2 = new FlxBackdrop(Paths.image('hahaslider'),XY);
		#end
		slider2.velocity.set(-14,0);
		slider2.x = -20;
		slider2.y = 350;
		slider2.setGraphicSize(Std.int(slider2.width * 0.65));
		//add(slider2); // i borrowed this from tricky hhehehehehe
		
		menuItems = new FlxTypedGroup<FlxSprite>();
		add(menuItems);
		
		week1 = new FlxSprite(100, 70).loadGraphic(Paths.image('strweeks/story1'));
		week1.scale.set(0.8, 0.8);
		week1.updateHitbox();
		week1.antialiasing = ClientPrefs.globalAntialiasing;
		menuItems.add(week1);

		week1text = new FlxText(87.5, 480, 320, "Dave");
		week1text.setFormat(Paths.font("comic-sans.ttf"), 40, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		week1text.scrollFactor.set();
		week1text.borderSize = 3.25;
		week1text.visible = true;
		menuItems.add(week1text);

		week2 = new FlxSprite(500, 70).loadGraphic(Paths.image('strweeks/story2'));
		week2.scale.set(0.8, 0.8);
		week2.updateHitbox();
		week2.antialiasing = ClientPrefs.globalAntialiasing;
		menuItems.add(week2);

		week2text = new FlxText(487.5, 480, 320, "Bambi");
		week2text.setFormat(Paths.font("comic-sans.ttf"), 40, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		week2text.scrollFactor.set();
		week2text.borderSize = 3.25;
		week2text.visible = true;
		menuItems.add(week2text);

		week3 = new FlxSprite(900, 70).loadGraphic(Paths.image('strweeks/story3'));
		week3.scale.set(0.8, 0.8);
		week3.updateHitbox();
		week3.antialiasing = ClientPrefs.globalAntialiasing;
		menuItems.add(week3);
		
		week3text = new FlxText(887.5, 480, 320, "Expunged");
		week3text.setFormat(Paths.font("comic-sans.ttf"), 40, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		week3text.scrollFactor.set();
		week3text.borderSize = 3.25;
		week3text.visible = true;
		menuItems.add(week3text);
		
		var textBG:FlxSprite = new FlxSprite(0, FlxG.height - 46).makeGraphic(FlxG.width, 56, 0xFF000000);
		textBG.alpha = 0.6;
		menuItems.add(textBG);
		var leText:String = "Use your mouse to select a week.";
		text = new FlxText(textBG.x + -10, textBG.y + 3, FlxG.width, leText, 21);
		text.setFormat(Paths.font("comic-sans.ttf"), 18, FlxColor.WHITE, CENTER);
		text.scrollFactor.set();
		menuItems.add(text);

		var leText2:String = "Press CTRL to open the Gameplay Modifier Menu";
		text2 = new FlxText(10, 690, 0, leText2, 21);
		text2.setFormat(Paths.font("comic-sans.ttf"), 18, FlxColor.WHITE, LEFT);
		text2.scrollFactor.set();
		//menuItems.add(text2);
		
	}
	  override public function update(elapsed:Float)
	  {
		var clicked = FlxG.mouse.overlaps(week1) && FlxG.mouse.justPressed && !lol;
		var clicked2 = FlxG.mouse.overlaps(week2) && FlxG.mouse.justPressed && !lol2;
		var clicked3 = FlxG.mouse.overlaps(week3) && FlxG.mouse.justPressed && !lol3;

		if (clicked)
		{
			lol = true;
			FlxG.mouse.visible = false;
			FlxG.sound.play(Paths.sound('confirmMenu'));
			startSong('house/house-hard', 'memory', 'interdimensional');	
		}

		if (clicked2)
		{
			lol2 = true;
			FlxG.mouse.visible = false;
			FlxG.sound.play(Paths.sound('confirmMenu'));
			startSong2('blocked/blocked-hard', 'indignancy', 'reality-breaking');	
		}

		
		if (clicked3)
		{
			lol3 = true;
			FlxG.sound.play(Paths.sound('confirmMenu'));
			FlxG.mouse.visible = false;
			startSong3('unfairness/unfairness-hard', 'thearchy', 'phonophobia');	
		}
		  
		if(controls.BACK)
		{
			FlxG.mouse.visible = false;
			FlxG.sound.play(Paths.sound('cancelMenu'));
			MusicBeatState.switchState(new MainMenuState());
		}
		
		if(FlxG.keys.justPressed.CONTROL)
		{
			persistentUpdate = false;
			openSubState(new GameplayChangersSubstate());
		}
		
		super.update(elapsed);
	  }
	  
    function startSong(songName1:String, songName2:String, songName3:String)
    {
	   FlxFlicker.flicker(week1, 1, 0.06, false, false, function(flick:FlxFlicker)
	   {
	    PlayState.storyPlaylist = [songName1, songName2, songName3];
		PlayState.isStoryMode = true;
	    PlayState.storyWeek = 1;
	    //PlayState.storyDifficulty = 1;
	    PlayState.SONG = Song.loadFromJson(PlayState.storyPlaylist[0], '');
	    PlayState.campaignScore = 0;
	    PlayState.campaignMisses = 0;
	    FlxTween.tween(FlxG.camera, {zoom: 5}, 0.8, {ease: FlxEase.expoIn});
	    menuItems.forEach(function(spr:FlxSprite) {
		FlxTween.tween(camera, {alpha: 0}, 0.8, {ease: FlxEase.expoIn});
	    FlxTween.tween(spr, {alpha: 0}, 0.4, {
	  	    ease: FlxEase.quadOut,
		    onComplete: function(twn:FlxTween)
		    {
		  	    spr.kill();
		    }
	      });
       });
	    new FlxTimer().start(1, function(tmr:FlxTimer)
	    {
		    LoadingState.loadAndSwitchState(new PlayState());
	    });
	   });
	}

	function startSong2(songName1:String, songName2:String, songName3:String)
		{
		   FlxFlicker.flicker(week2, 1, 0.06, false, false, function(flick:FlxFlicker)
		   {
			PlayState.storyPlaylist = [songName1, songName2, songName3];
			PlayState.isStoryMode = true;
			PlayState.storyWeek = 2;
			//PlayState.storyDifficulty = 1;
			PlayState.SONG = Song.loadFromJson(PlayState.storyPlaylist[0], '');
			PlayState.campaignScore = 0;
			PlayState.campaignMisses = 0;
			FlxTween.tween(FlxG.camera, {zoom: 5}, 0.8, {ease: FlxEase.expoIn});
			//FlxTween.tween(bg, {angle: 45}, 0.8, {ease: FlxEase.expoIn});
			//FlxTween.tween(bg, {alpha: 0}, 0.8, {ease: FlxEase.expoIn});
			menuItems.forEach(function(spr:FlxSprite) {
			FlxTween.tween(camera, {alpha: 0}, 0.8, {ease: FlxEase.expoIn});
			FlxTween.tween(spr, {alpha: 0}, 0.4, {
				  ease: FlxEase.quadOut,
				onComplete: function(twn:FlxTween)
				{
					  spr.kill();
				}
			  });
		   });
			new FlxTimer().start(1, function(tmr:FlxTimer)
			{
				LoadingState.loadAndSwitchState(new PlayState());
			});
		   });
		}

		function startSong3(songName1:String, songName2:String, songName3:String)
			{
			   FlxFlicker.flicker(week3, 1, 0.06, false, false, function(flick:FlxFlicker)
			   {
				PlayState.storyPlaylist = [songName1, songName2, songName3];
				PlayState.isStoryMode = true;
				PlayState.storyWeek = 3;
				//PlayState.storyDifficulty = 1;
				PlayState.SONG = Song.loadFromJson(PlayState.storyPlaylist[0], '');
				PlayState.campaignScore = 0;
				PlayState.campaignMisses = 0;
				FlxTween.tween(FlxG.camera, {zoom: 5}, 0.8, {ease: FlxEase.expoIn});
				//FlxTween.tween(bg, {angle: 45}, 0.8, {ease: FlxEase.expoIn});
				//FlxTween.tween(bg, {alpha: 0}, 0.8, {ease: FlxEase.expoIn});
				menuItems.forEach(function(spr:FlxSprite) {
				FlxTween.tween(camera, {alpha: 0}, 0.8, {ease: FlxEase.expoIn});
				FlxTween.tween(spr, {alpha: 0}, 0.4, {
					  ease: FlxEase.quadOut,
					onComplete: function(twn:FlxTween)
					{
						  spr.kill();
					}
				  });
			   });
				new FlxTimer().start(1, function(tmr:FlxTimer)
				{
					LoadingState.loadAndSwitchState(new PlayState());
				});
			   });
			}

	function weekIsLocked(weekNum:Int) {
		var leWeek:WeekData = WeekData.weeksLoaded.get(WeekData.weeksList[weekNum]);
		return (!leWeek.startUnlocked && leWeek.weekBefore.length > 0 && (!weekCompleted.exists(leWeek.weekBefore) || !weekCompleted.get(leWeek.weekBefore)));
	}
	public static function randomizeBG():flixel.system.FlxAssets.FlxGraphicAsset
		{
			var chance:Int = FlxG.random.int(0, bgPaths.length - 1);
			return Paths.image(bgPaths[chance]);
		}

}
