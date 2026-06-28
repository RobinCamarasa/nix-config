selectedPassword=$(find ~/.password-store/ -name '*.gpg' | sed -e 's:^.*password-store/\(.*\).gpg$:\1:g' | fzf)

killWg () {
	tmpdir=$(mktemp -d)
	confFile="$tmpdir/$1.conf"
	pass show "wg/$1" > "$confFile"
	wg-quick down "$confFile"
	rm -r "$tmpdir"
}

if [[ "$selectedPassword" == otp* ]]; then
	pass otp -c "$selectedPassword"
elif [[ "$selectedPassword" == ssh* ]]; then
	eval "$(ssh-agent)"
	trap "ssh-agent -k > /dev/null 2>&1" EXIT
	ssh-add <(pass show $selectedPassword)
	bash
elif [[ "$selectedPassword" == wg* ]]; then
	# Clean up
	wg show interfaces | while read -r iface; do
		killWg "$iface"
	done

	tmpdir=$(mktemp -d)
	confFile="$tmpdir/${selectedPassword##wg/}.conf"
	pass show $selectedPassword > "$confFile"
	wg-quick up "$confFile"
	rm -r "$tmpdir"
else
	pass -c $selectedPassword
fi


