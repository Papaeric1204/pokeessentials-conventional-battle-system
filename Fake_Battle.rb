#=====================================#
#    Alt. Battle by Eric (me)         #
#=====================================#

#===========Fight!=============#

#Max hp
#pbset(28) = pbGet(36) * pbGet(29) / 1.5

#Ehp = 30

#Php = pbGet(28)


def pbAnimatePlayer(timer, pAction, pArt)
		Graphics.update
		timer += 1
		if pAction == 1
			if timer <= 8
				pArt.src_rect.set(0, 0, 64, 64)
			elsif timer <= 16
				pArt.src_rect.set(64, 0, 64, 64)
				timer = 0 if timer == 16
			end
		elsif pAction == 2
			if timer <= 8
				pArt.src_rect.set(0, 64, 64, 64)
			elsif timer <= 16
				pArt.src_rect.set(64, 64, 64, 64)
				timer = 0 if timer == 16
			end
		elsif pAction == 3
			if timer <= 8
				pArt.src_rect.set(0, 64*3, 64, 64)
			elsif timer <= 16
				pArt.src_rect.set(0, 64, 64, 64)
			elsif timer <= 32
				pArt.src_rect.set(64, 64*3, 64, 64)
				timer = 0 if timer == 32
			end
		elsif pAction == 4
			if timer <= 8
				pArt.src_rect.set(0, 64*4, 64, 64)
			elsif timer <= 16
			pbSEPlay("Battle damage normal") if timer == 9 
				pArt.src_rect.set(64, 64*4, 64, 64)
				timer = 0 if timer == 16
			end
		end
		return timer
end

def pbBattleFake
	turn = 1
	timer = 0
	PBDebug.log("")
	PBDebug.log("Fake battle starts here")
	viewport = Viewport.new(0, 0, 512, 336)
	viewport.z = 99999 
#	bgBitmap = Bitmap.new(512, 336)
#	bgBitmap.fill_rect(0, 0, 512, 336, Color.new(48, 122, 49))
#	bg = Sprite.new(viewport)
#	bg.bitmap = bgBitmap
	#bg = Sprite.new(viewport)
	bg = RPG::Cache.load_bitmap("Plugins/Altered battle/BG", "mountain")
	
	player = Bitmap.new("Plugins/Altered battle/BattleChars/#{$player.trainer_type_name}")
	pArt = Sprite.new(viewport)
	pArt.bitmap = player
	PBDebug.log("No problemo.")
	pAction = 1
	pbToneChangeAll(Tone.new(0, 0, 0, 0), 10)
	loop do
	
	break if $DEBUG && turn >=10
		pArt.x = 512/2+(64*2)
		pArt.y = 384/2-64
		#bg.src_rect.set(0, 0, 512, 384)
		Graphics.update
		choice = pbMessage(_INTL("What will #{$player.name} do?"), [
		_INTL("Fight"),
		_INTL("Magic"),
		_INTL("Bag")
		], -1){
		pAction = 2
			timer = pbAnimatePlayer(timer, pAction, pArt)
		}
		case choice
		when 0 # "Fight"
		pAction = 4
			16.times do
				pArt.x -= 10
				Graphics.update
			end
			32.times do
				Graphics.update
				timer = pbAnimatePlayer(timer, pAction, pArt)
			end
			16.times do
				pArt.x += 10
				Graphics.update
			end
			turn += 1
			print("turn = #{turn}")
			pAction = 1
		when 1 # "Magic"
			pAction = 3
			32.times do
				timer = pbAnimatePlayer(timer, pAction, pArt)
			end
			turn += 1
			print("turn = #{turn}")
		print(turn)
			pAction = 1
		when 2 # "Bag"
			turn += 1
			print("turn = #{turn}")
			pAction = 1
		end
		Graphics.update
		Input.update
	end
	if $DEBUG && turn >=10
		Graphics.update
		pAction = 1
		timer = pbAnimatePlayer(timer, pAction, pArt)
		pbBGMPlay(pbGetWildVictoryBGM)
		pbMessage(_INTL("Battle ended."))
	end
	pArt.dispose
	player.dispose
	bg.dispose
	#bgBitmap.dispose
	viewport.dispose

end