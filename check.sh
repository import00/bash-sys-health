#!/bin/bash
data=$( date )
source ./config.sh
log="$LOG_PATH"
err="$ERROR_PATH"
exec 2>>"$err"
log() {
	echo "$1" >> "$log"
}
log "$data"
read -r cpu user nice system idle iowait irq softirq steal guest guest nice <<< "$(grep 'cpu ' /proc/stat)"
total=$(( $user + $nice + $system + $idle + $iowait + $irq + $softirq + $steal +$guest + $guest_nice ))
log "CPU:"
log "--------------------------------"
log "Total CPU uptime: $total"
idle_total=$(( $idle + $iowait ))
log "Downtime: $idle_total"
busy=$(( $total - $idle_total ))
log "Opening hours: $busy"
usage=$(( $busy * 100 / $total ))
log "Usage percentage: $usage%"
log
