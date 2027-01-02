#!/bin/sh
# fw4 include: runs on every firewall reload. fw4 recreates the upnp_* nft
# chains empty, so re-sync miniupnpd shortly after the new ruleset is loaded
# (miniupnpd restores its mappings from /var/run/miniupnpd.leases).
(
	sleep 4
	/etc/init.d/miniupnpd restart >/dev/null 2>&1
	logger -t miniupnpd-watch "restarted miniupnpd after firewall reload"
) >/dev/null 2>&1 &
exit 0
