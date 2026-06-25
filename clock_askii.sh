#!/usr/bin/env bash

declare -A zero
zero[0]='  ___  '
zero[1]=' / _ \ ' 
zero[2]='| | | |'
zero[3]='| | | |'
zero[4]='| |_| |' 
zero[5]=' \___/ '
declare -A one
one[0]='  __'  
one[1]='/_ |' 
one[2]=' | |' 
one[3]=' | |' 
one[4]=' | |' 
one[5]=' |_|'
declare -A two
two[0]=' ___   '
two[1]='|__  \ '
two[2]='   ) | '
two[3]='  / /  '
two[4]=' / /__ '
two[5]='|_____|'
declare -A three 
three[0]='  ____  '
three[1]=' |___ \ '
three[2]='  __) | '
three[3]=' |__ <  '
three[4]=' ___) | '
three[5]='|____/  '
declare -A four 
four[0]=' _  _   '
four[1]='| || |  '
four[2]='| || |_ '
four[3]='|__   _|'
four[4]='   | |  '
four[5]='   |_|  '
declare -A five 
five[0]='  _____ '
five[1]=' | ____|'
five[2]=' | |__  '
five[3]=' |___ \ '
five[4]=' ___) | '
five[5]='|____/  '
declare -A six 
six[0]='   __  '
six[1]='  / /  '
six[2]=' / /_  '
six[3]='|  _ \ '
six[4]='| (_) |'
six[5]=' \___/ '

declare -A seven 
seven[0]=' ______ '
seven[1]='|____  |' 
seven[2]='    / / '
seven[3]='   / /  '
seven[4]='  / /   ' 
seven[5]=' /_/    '
declare -A eight 
eight[0]='  ___  '
eight[1]=' / _ \ ' 
eight[2]='| (_) |'
eight[3]=' > _ < '
eight[4]='| (_) |' 
eight[5]=' \___/ '

declare -A nine 
nine[0]='  ___  '
nine[1]=' / _ \ ' 
nine[2]='| (_) |'
nine[3]=' \__, |'
nine[4]='   / / ' 
nine[5]='  /_/  '

arrs=(zero one two three four five six seven eight nine)
printf '\e[0m'
current_time_h=$(date +%H)
current_time_m=$(date +%M)
current_time_s=$(date +%S)

seconds=$(date +%S)
prev=$(date +%S)

while true
do 
seconds=$(date +%S)
	if [ $seconds -ne $prev ]
	then
		
	min=$(date +%M)
	hours=$(date +%H)
		
	tens="${seconds:0:1}"
	ones="${seconds:1:1}"
	tens=$((10#$tens))
	ones=$((10#$ones))

	tenm="${min:0:1}"
	onem="${min:1:1}"
	tenm=$((10#$tenm))
	onem=$((10#$onem))
	
	tenh="${hours:0:1}"
	oneh="${hours:1:1}"
	tenh=$((10#$tenh))
	oneh=$((10#$oneh))
	
	printf '\033[2J\033[H'
	

	declare -n refones="${arrs[$ones]}"
	declare -n reftens="${arrs[$tens]}"
	declare -n refonem="${arrs[$onem]}"
	declare -n reftenm="${arrs[$tenm]}"
	declare -n refoneh="${arrs[$oneh]}"
	declare -n reftenh="${arrs[$tenh]}"
	# printf " ${reftens[0]} ${refones[0]}\n${reftens[1]} ${refones[1]}\n${reftens[2]} ${refones[2]}\n"


	printf "${reftenh[0]}${refoneh[0]}::${reftenm[0]}${refonem[0]}::${reftens[0]}${refones[0]}\n${reftenh[1]}${refoneh[1]}  ${reftenm[1]}${refonem[1]}  ${reftens[1]}${refones[1]}\n${reftenh[2]}${refoneh[2]}  ${reftenm[2]}${refonem[2]}  ${reftens[2]}${refones[2]}\n${reftenh[3]}${refoneh[3]}  ${reftenm[3]}${refonem[3]}  ${reftens[3]}${refones[3]}\n${reftenh[4]}${refoneh[4]}  ${reftenm[4]}${refonem[4]}  ${reftens[4]}${refones[4]}\n${reftenh[5]}${refoneh[5]}::${reftenm[5]}${refonem[5]}::${reftens[5]}${refones[5]}\n"
	fi

done
