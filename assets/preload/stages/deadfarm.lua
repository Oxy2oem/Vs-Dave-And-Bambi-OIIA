

function onCreate()

	makeLuaSprite('theBg','oiia/dave/sky',-680,-130)
	addLuaSprite('theBg',false)
	setLuaSpriteScrollFactor('theBg', 0.2, 0.2)

	makeLuaSprite('flat','oiia/bambi/dead_flatgrass',350, 95)
	addLuaSprite('flat',false)
	setLuaSpriteScrollFactor('flat', 0.65, 0.65)
	scaleObject('flat', 0.34, 0.34);

	makeLuaSprite('hills','oiia/bambi/tanish_hills', -380, 160)
	addLuaSprite('hills',false)
	setLuaSpriteScrollFactor('hills', 0.65, 0.65)

	makeAnimatedLuaSprite('farm','oiia/bambi/burningfarmhouse', -30,-20)addAnimationByPrefix('farm','burn','the Haha',24,true)
    objectPlayAnimation('farm','burn',false)
	addLuaSprite('farm',false)
    setScrollFactor('farm', 0.7, 0.7);

	makeLuaSprite('ground','oiia/bambi/dead_grass_lands', -480, 600)
	addLuaSprite('ground',false)
	setLuaSpriteScrollFactor('ground', 1, 1)

	makeAnimatedLuaSprite('corn1','oiia/bambi/DeadCornys', -345,395)addAnimationByPrefix('corn1','sway','swaying corn',24,true)
    objectPlayAnimation('corn1','sway',false)
	addLuaSprite('corn1',false)
    setScrollFactor('corn1', 1, 1);
	makeAnimatedLuaSprite('corne','oiia/bambi/DeadCornys', -445,395)addAnimationByPrefix('corne','sway','swaying corn',24,true)
    objectPlayAnimation('corne','sway',false)
	addLuaSprite('corne',false)
    setScrollFactor('corne', 1, 1);
	makeAnimatedLuaSprite('cornex','oiia/bambi/DeadCornys', -245,395)addAnimationByPrefix('cornex','sway','swaying corn',24,true)
    objectPlayAnimation('cornex','sway',false)
	addLuaSprite('cornex',false)
    setScrollFactor('cornex', 1, 1);

	makeAnimatedLuaSprite('corn2','oiia/bambi/DeadCornys', 1085, 395)addAnimationByPrefix('corn2','sway','swaying corn',24,true)
    objectPlayAnimation('corn2','sway',false)
	addLuaSprite('corn2',false)
    setScrollFactor('corn2', 1, 1);
	makeAnimatedLuaSprite('corn22','oiia/bambi/DeadCornys', 985, 395)addAnimationByPrefix('corn22','sway','swaying corn',24,true)
    objectPlayAnimation('corn22','sway',false)
	addLuaSprite('corn22',false)
    setScrollFactor('corn22', 1, 1);
	makeAnimatedLuaSprite('corn2','oiia/bambi/DeadCornys', 1085, 395)addAnimationByPrefix('corn2','sway','swaying corn',24,true)
    objectPlayAnimation('corn2','sway',false)
	addLuaSprite('corn2',false)
    setScrollFactor('corn2', 1, 1);
	makeAnimatedLuaSprite('corn222','oiia/bambi/DeadCornys', 1185, 395)addAnimationByPrefix('corn222','sway','swaying corn',24,true)
    objectPlayAnimation('corn222','sway',false)
	addLuaSprite('corn222',false)
    setScrollFactor('corn222', 1, 1);
	makeAnimatedLuaSprite('corn2222','oiia/bambi/DeadCornys', 1285, 395)addAnimationByPrefix('corn2222','sway','swaying corn',24,true)
    objectPlayAnimation('corn2222','sway',false)
	addLuaSprite('corn2222',false)
    setScrollFactor('corn2222', 1, 1);

	makeLuaSprite('fence','oiia/bambi/dead_crazy_fences', -575, 400)
	addLuaSprite('fence',false)
	setLuaSpriteScrollFactor('fence', 1, 1)

	makeLuaSprite('sign','oiia/bambi/deadsign', -140, 375)
	addLuaSprite('sign',false)
	setLuaSpriteScrollFactor('sign', 1, 1)


end

