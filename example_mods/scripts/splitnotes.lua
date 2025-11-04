function onCountdownStarted()
	if dadName == 'dave-3d' or dadName == 'bambi-unfair' or dadName == 'thearchyexpunged' or dadName == 'phonophobiaexpunged' or dadName == 'oppositionexpunged' then --replace the name for your character name dededededDEEZ nuts
		if inGameOver == false then
			for i=0,4,1 do
				setPropertyFromGroup('opponentStrums', i, 'texture', 'polynote')
				setPropertyFromGroup('altStrums', i, 'texture', 'polynote')
			end
			for i = 0, getProperty('unspawnNotes.length')-1 do
				if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
					setPropertyFromGroup('unspawnNotes', i, 'texture', 'polynote'); --Change texture
				end
			end
	    end
	end
end