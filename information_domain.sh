#!/bib/bash
clear
echo -n "Enter the domain to query: "
read domain

if [ -z $domain ]; then
	echo "You did not enter any domain"
	exit
fi

echo "Domain information collection started $domain"
read -p "Press ENTER to continue"
firefox https://mxtoolbox.com/SuperTool.aspx?action=mx%3a$domain&run=toolpage &
sleep
firefox -new-tab https://intodns.com/$domain
