-- Cette ligne permet d'afficher des traces dans la console pendant l'éxécution
io.stdout:setvbuf('no')

-- Empèche Love de filtrer les contours des images quand elles sont redimentionnées
-- Indispensable pour du pixel art
love.graphics.setDefaultFilter("nearest")

-- Cette ligne permet de déboguer pas à pas dans ZeroBraneStudio
if arg[#arg] == "-debug" then require("mobdebug").start() end

heros = {}

math.randomseed(love.timer.getTime())

-- Listes d'éléments
liste_sprites = {}
liste_tirs= {}
liste_aliens = {}

-- Niveau 16*52
niveau = {}
table.insert(niveau, { 3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3 }) --1
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --2
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --3
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --4
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --5
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --6
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --7
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --8
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --9
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --10
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --11
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --12
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --13
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --14
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --15
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --16
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --17
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --18
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --19
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --20
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --21
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --22
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --23
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --24
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --25
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --26
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --27
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --28
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --29
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --30
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --31
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --32
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --33
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --34
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --35
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --36
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --37
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --38
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --39
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --40
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --41
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --42
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --43
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --44
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --45
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --46
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --47
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --48
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --49
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --50
table.insert(niveau, { 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1 }) --51
table.insert(niveau, { 3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3 }) --52

-- Camera
camera = {}
camera.y = hauteur
camera.vy = 1

-- Ecran courant
ecran_courant = "menu"

victoire = false
timerVictoire = 0

-- Images des tuiles
imgTuiles = {}
local n
for n= 1, 3 do
  imgTuiles[n] = love.graphics.newImage("images/tuile_"..n..".png")
end

-- Image des explosions
imgExplosion = {}
for n = 1, 5 do
  imgExplosion[n] = love.graphics.newImage("images/explode_"..n..".png")
end

imgMenu = love.graphics.newImage("images/menu.jpg")
imgVictory = love.graphics.newImage("images/victory.jpg")
imgGameOver = love.graphics.newImage("images/gameover.jpg")

sonShoot = love.audio.newSource("sons/shoot.wav","static")
sonExplode = love.audio.newSource("sons/explode_touch.wav","static")


function math.angle(x1,y1, x2,y2) return math.atan2(y2-y1, x2-x1) end

function collide(a1, a2)
  if (a1 == a2) then return false end
    local dx = a1.x - a2.x
    local dy = a1.y - a2.y
    if (math.abs(dx) < a1.image:getWidth()+a2.image:getWidth()) then
      if (math.abs(dy) < a1.image:getHeight()+a2.image:getHeight()) then
      return true
      end
    end
    return false
end

function CreeTir(pType, pNomImage, pX, pY, pVitesseX, pVitesseY)
    local tir = CreeSprite(pNomImage, pX, pY)
    tir.type = pType
    tir.vx = pVitesseX
    tir.vy = pVitesseY
    table.insert(liste_tirs, tir)
     
    love.audio.play(sonShoot)
end
function CreeAlien (pType, pX, pY)
  
  local nomImage = ""
  if pType == 1 then
     nomImage = "enemy1"
  elseif pType == 2 then
     nomImage = "enemy2"
  elseif pType == 3 then
     nomImage = "tourelle"
  elseif pType == 10 then
     nomImage = "enemy3"
  end
  
  local alien = CreeSprite(nomImage, pX, pY)
    
    alien.type = pType
    
    alien.endormi = true
    alien.chronotir = 0
    
  if pType == 1 then
     alien.vy = 1
     alien.vx = 0
     alien.energie = 1
  elseif pType == 2 then
     alien.vy = 2
     local direction = math.random(1,2)
     if direction == 1 then
        alien.vx = 1
     else
        alien.vx = -1
     end
     alien.energie = 2
  elseif pType == 3 then
     alien.vx = 0
     alien.vy = camera.vy
     alien.energie = 3
  elseif pType == 10 then
     alien.vx = 0
     alien.vy = camera.vy * 2
     alien.energie = 20
     alien.angle = 0
  end
  table.insert(liste_aliens, alien)

end


function CreeSprite(pNomImage, pX, pY)
  
  sprite = {}
  sprite.x = pX
  sprite.y = pY
  sprite.supprime = false
  sprite.image = love.graphics.newImage("images/"..pNomImage..".png")
  sprite.l = sprite.image:getWidth()
  sprite.h = sprite.image:getHeight()
  
  sprite.frame = 1
  sprite.listeFrames = {}
  sprite.maxFrame = 1
  
  table.insert(liste_sprites, sprite)
  
  return sprite
  
end

function CreeExplosion(pX, pY)
  local nouvExplosion = CreeSprite("explode_1", pX, pY)
  nouvExplosion.listeFrames = imgExplosion
  nouvExplosion.maxFrame = 5
end

function love.load()
  
  love.window.setMode(1024, 704)
  love.window.setTitle("Shooter")
  
  largeur = love.graphics.getWidth()
  hauteur = love.graphics.getHeight()
  
  heros = CreeSprite("heros", largeur/2, hauteur/2)
  heros.energie = 10
  
  DemarreJeu()
end

function DemarreJeu()
  
  heros.x = largeur/2
  heros.y = hauteur - (heros.h*2)
  
  -- Création des aliens
  local ligne
  
  -- Alien de type 1
  ligne = 14
  CreeAlien(1, 212, hauteur - 32 - (64 * (ligne - 1)))
  ligne = 14
  CreeAlien(1, largeur/2, hauteur - 32 - (64 * (ligne - 1))) 
  ligne = 14
  CreeAlien(1, 812, hauteur - 32 - (64 * (ligne - 1)))
  
  -- Alien de type 2
  ligne = 18
  CreeAlien(2, largeur/2, hauteur - 32 -(64 * (ligne - 1)))
  ligne = 20
  CreeAlien(2, largeur/2, hauteur - 32 - (64 * (ligne - 1)))
  ligne = 22
  CreeAlien(2, largeur/2, hauteur - 32 - (64 * (ligne - 1)))
  
  -- Alien de type 3 (tourelle)
  ligne = 20
  CreeAlien(3, 3 * 64, hauteur - 32 - (64 * (ligne - 1)))
  ligne = 22
  CreeAlien(3, 13 * 64, hauteur - 32 - (64 * (ligne - 1)))
  
  -- Alien de type 10
  ligne = 30
  CreeAlien(10, largeur/2, hauteur - 32 - (64 * (ligne - 1)))

  -- Remise à zero de la camera
  camera.y = hauteur
end

function updateMenu(dt)
  
end

function updateVictoire(dt)
  
end

function updateJeu(dt)
-- Avance la camera
    camera.y = camera.y + camera.vy
    
    local n
    
    -- Traitement des tirs
    for n = #liste_tirs, 1, -1 do
        local tir = liste_tirs[n]
        tir.x = tir .x + tir.vx
        tir.y = tir .y + tir.vy

      -- Vérifie si on touche le héros
      if tir.type == "alien" then
        if collide(heros, tir) then
           heros.energie = heros.energie - 1
           print("Je suis touché")
           tir.supprime = true
           table.remove(liste_tirs, n)
           if heros.energie == 0 then
              ecran_courant = "gameover"
           end
        end
      end
      
      -- Vérifie si on touche un alien
      if tir.type == "heros" then
        local nAlien
        for nAlien = #liste_aliens, 1, -1 do
          local alien = liste_aliens[nAlien]
          if alien.endormi == false then
            if collide(tir, alien) then
              alien.energie = alien.energie - 1
              print("Alien touché")
              tir.supprime = true
              table.remove(liste_tirs, n)
              love.audio.play(sonExplode)
              if alien.energie <= 0 then
                local nExplosion
                for nExplosion = 1, 5 do
                  CreeExplosion(alien.x + math.random(-10, 10), alien.y + math.random(-10, 10))
                end
                if alien.type == 10 then
                   victoire = true
                   timerVictoire = 300
                   for nExplosion = 1, 20 do
                    CreeExplosion(alien.x + math.random(-100, 100), alien.y + math.random(-100, 100))
                   end
                end
                alien.supprime = true
                table.remove(liste_aliens, nAlien)
              end
            end
          end
        end
      end          
      
      -- Vérifie si le tir n'est pas sortit de l'écran
      if (tir.y < 0 or tir.y > hauteur or tir.x < 0 or tir.x > largeur) and tir.supprime == false then
      
      -- Marque le sprite pour le supprimer plus tard
        tir.supprime = true
        table.remove(liste_tirs, n)
      end
    end
    
    -- Traitement des aliens
    for n= #liste_aliens, 1, -1 do
        local alien = liste_aliens[n]
        
        if alien.y > 0 then
           alien.endormi = false
        end
        
        if alien.endormi == false then
           alien.x = alien.x + alien.vx
           alien.y = alien.y + alien.vy
           
          if alien.type == 1 or alien.type == 2 then
             alien.chronotir = alien.chronotir - 1
            if alien.chronotir <= 0 then
               alien.chronotir = math.random(60, 100)
               CreeTir("alien", "laser2", alien.x, alien.y, 0, 10)
            end
          elseif alien.type == 3 then
            alien.chronotir = alien.chronotir - 1
            if alien.chronotir <= 0 then
               alien.chronotir = math.random(20, 30)
               local vx, vy
               local angle
               angle = math.angle(alien.x, alien.y, heros.x, heros.y)
               vx = 10 * math.cos(angle)
               vy = 10 * math.sin(angle)
               CreeTir("alien", "laser2", alien.x, alien.y, vx, vy)
            end
          elseif alien.type == 10 then
            if alien.y > hauteur/3 then
              alien.y = hauteur/3
            end
            alien.chronotir = alien.chronotir - 1
            if alien.chronotir <= 0 then
               alien.chronotir = 8
               local vx, vy
               alien.angle = alien.angle + 0.5
               vx = 10 * math.cos(alien.angle)
               vy = 10 * math.sin(alien.angle)
               CreeTir("alien", "laser2", alien.x, alien.y, vx, vy)
            end
          end
          
        else
           alien.y = alien.y + camera.vy
        end
        
        if alien.y > hauteur then
           alien.supprime = true
           table.remove(liste_aliens, n)
        end
        
    end
    
    -- Traitement et purge des sprites
    for n= #liste_sprites, 1,-1 do
      local sprite = liste_sprites[n]
      -- Le sprite est il animé ?
      if sprite.maxFrame > 1 then
        sprite.frame = sprite.frame + 0.2
        if math.floor(sprite.frame) > sprite.maxFrame then
          sprite.supprime = true
        else
          sprite.image = sprite.listeFrames[math.floor(sprite.frame)]
        end
      end
      if sprite.supprime == true then
         table.remove(liste_sprites, n)
      end
    end
    
    if love.keyboard.isDown("right") and heros.x < largeur then
       heros.x = heros.x + 300 * dt
    end
    
    if love.keyboard.isDown("left") and heros.x > 0 then
       heros.x = heros.x - 300 * dt
    end
    
    if love.keyboard.isDown("up") and heros.y > 0 then
       heros.y = heros.y - 300 * dt
    end  
    
    if love.keyboard.isDown("down") and heros.y < hauteur then
       heros.y = heros.y + 300 * dt
    end
    
    if victoire == true then
       timerVictoire = timerVictoire - 1
       if timerVictoire == 0 then
       ecran_courant = "victoire"
       end
    end
end

function drawMenu()
  love.graphics.draw(imgMenu,0, 0)
end

function drawVictory()
  love.graphics.draw(imgVictory, 0, 0)
end
function drawJeu()
  -- Dessin du niveau
  local nbLignes = #niveau
  local ligne, colonne
  local x,y
  
  x = 0
  y = (0 - 64) + camera.y
  for ligne = nbLignes,1, -1 do
    for colonne = 1, 16 do
      -- Dessine la tuile
      local tuile = niveau[ligne][colonne]
      if tuile > 0 then
     love.graphics.draw(imgTuiles[tuile], x, y, 0, 2, 2)
      end
      x = x + 64
    end
    x = 0
    y = y - 64
  end
    
  local n
  for n = 1, #liste_sprites do
    local s = liste_sprites[n]
    love.graphics.draw(s.image, s.x,s.y, 0, 2, 2, s.l/2, s.h/2)
  end
  
  love.graphics.print("Nombre de tirs = "..#liste_tirs.." Nombre de sprites = "..#liste_sprites.." Nombre d'aliens = "..#   liste_aliens, 0, 0)
  
  love.graphics.print("Energie hero = "..heros.energie, 0, 100)
end

function drawGameOver()
  love.graphics.draw(imgGameOver, 0, 0)
end

function love.update(dt)
  
  if ecran_courant == "jeu" then
     updateJeu(dt)
  elseif ecran_courant == "menu" then
     updateMenu(dt)
  elseif ecran_courant == "victoire" then
     updateVictoire(dt)
  end
end

function love.draw()
    
  if ecran_courant == "jeu" then
     drawJeu()
  elseif ecran_courant == "menu" then
     drawMenu()
  elseif ecran_courant == "gameover" then
     drawGameOver()
  elseif ecran_courant == "victoire" then
     drawVictory()
  end
end

function love.keypressed(key)
  if ecran_courant == "jeu" then
    if key == "kp." then
       CreeTir("heros", "laser1", heros.x, heros.y - (heros.h*2)/2, 0, -10)
    end
  elseif ecran_courant == "menu" then
    if key == "space" then
       ecran_courant = "jeu"
    end
  end
  
  if ecran_courant == "victoire" or ecran_courant == "gameover" then
      if key == "space" then
        local nAlien
        for nAlien = #liste_aliens, 1, -1 do
          local alien = liste_aliens[nAlien]
          alien.supprime = true
          table.remove(liste_aliens, nAlien)
        end
        
        local nTir
        for nTir = #liste_tirs, 1, -1 do
          local tir = liste_tirs[nTir]
          tir.supprime = true
        end
          ecran_courant = "menu"
          DemarreJeu()
          heros.energie = 10
      end
  end
end