killWg () {
	tmpdir=$(mktemp -d)
	confFile="$tmpdir/$1.conf"
	pass show "wg/$1" > "$confFile"
	wg-quick down "$confFile"
	rm -r "$tmpdir"
}

wg show interfaces | while read -r iface; do
	killWg "$iface"
done
