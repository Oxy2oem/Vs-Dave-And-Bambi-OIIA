function onCreate()
	setProperty('camHUD.alpha', 0)
	setProperty('camera.alpha', 0)
end
function onUpdatePost()
	if curBeat == 64 then
		doTweenAlpha('reveahud', 'camHUD', 1, 1, 'linear');
		doTweenAlpha('reveahud', 'camera', 1, 1, 'linear');
		cameraFlash('game','0xFFFFFFFF',1.2,false)
	end
	if curBeat == 1792 then
		setProperty('camHUD.alpha', 0)
		setProperty('camera.alpha', 0)
	end
end