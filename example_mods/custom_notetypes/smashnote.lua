function noteMiss(membersIndex, noteData, noteType, isSustainNote)
    if noteType == 'smashnote' then
        noteTweenAlpha('alphaTween', noteData + 4, 0, 0.01, 'linear')
        runTimer('fadebackwait', 3)
        function onTimerCompleted(tag, loops, loopsLeft)
            if tag == 'fadebackwait' then
                for i = 4,7 do
                    if isSustainNote == false then
                        noteTweenAlpha('alphaTween2'..i, i, 1, 5, 'easeInExpo')
                    else
                        noteTweenAlpha('alphaTween3'..i, i, 0.4, 5, 'easeInExpo')
                    end
                end
            end
        end
    end
end