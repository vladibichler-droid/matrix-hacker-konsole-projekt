system("clear")

def progress_bar
  steps = [
    "[#---------] 10%",
    "[##--------] 20%",
    "[###-------] 30%",
    "[####------] 40%",
    "[#####-----] 50%",
    "[######----] 60%",
    "[#######---] 70%",
    "[########--] 80%",
    "[#########-] 90%",
    "[##########] 100%"
  ]

  steps.each do |step|
    puts step
    sleep(0.2)
  end
end

def show_header
  puts "########################################"
  puts "#      MATRIX HACKER KONSOLE v1.0      #"
  puts "########################################"
  puts
end

def show_help
  puts "Verfügbare Befehle:"
  puts
  puts "  help     - Hilfe anzeigen"
  puts "  scan     - Netzwerk scannen"
  puts "  connect  - Verbindung herstellen"
  puts "  decrypt  - Datei entschlüsseln"
  puts "  clear    - Bildschirm leeren"
  puts "  exit     - Programm beenden"
end

def show_scan
  puts "[SCAN] Netzwerk wird durchsucht..."
  puts
  puts "Gefundene Systeme:"
  puts
  puts "  192.168.0.10   WEB-GATEWAY     ONLINE"
  puts "  192.168.0.20   DATA-NODE       ONLINE"
  puts "  192.168.0.30   BACKUP-VAULT    GESCHÜTZT"
end

def show_connect
  puts "[CONNECT] Verbindung wird aufgebaut..."
  puts
  puts "Verbindung erfolgreich."
  puts
  puts "Ziel:"
  puts "  WEB-GATEWAY"
  puts
  puts "Status:"
  puts "  VERBUNDEN"
end

def show_decrypt
  puts "[DECRYPT] Verschlüsselte Datei gefunden..."
  puts
  puts "Entschlüsselung läuft..."
  puts

  progress_bar

  puts
  puts "Entschlüsselung erfolgreich."
  puts "Datei geöffnet."
end

show_header
puts "[LOGIN] Anmeldung erforderlich"
puts

print "Benutzername: "
username = gets.chomp

print "Passwort: "
password = gets.chomp

puts

if username == "admin" && password == "matrix"
  puts "[LOGIN] Zugriff erlaubt."
  sleep(1)
  system("clear")
else
  puts "[LOGIN] Zugriff verweigert."
  exit
end

show_header
puts "[SYSTEM] Verbindung hergestellt"
puts "[SYSTEM] Zugriffsebene: ADMIN"
puts "[SYSTEM] Matrix-Konsole bereit"
puts
puts "Tippe 'help' für Hilfe."
puts

loop do
  print "matrix> "

  befehl = gets.chomp.downcase

  puts

  if befehl == "help"
    show_help

  elsif befehl == "scan"
    show_scan

  elsif befehl == "connect"
    show_connect

  elsif befehl == "decrypt"
    show_decrypt

  elsif befehl == "clear"
    system("clear")
    show_header

  elsif befehl == "exit"
    puts "[SYSTEM] Verbindung getrennt."
    puts "[SYSTEM] Matrix-Konsole beendet."
    break

  else
    puts "[FEHLER] Unbekannter Befehl: #{befehl}"
    puts "Tippe 'help' für eine Befehlsübersicht."
  end

  puts
end