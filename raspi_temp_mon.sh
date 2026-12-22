#!/bin/bash

# If one of these temperatures is reached, the system is shut down.
CRIT_TEMP_SOC=85
CRIT_TEMP_PMIC=70

# Test SoC
CURRENT_TEMP_SOC=$(vcgencmd measure_temp | grep -oE '=[0-9]+' | grep -oE '[0-9]+')

if [ -n "$CURRENT_TEMP_SOC" ] && [[ CURRENT_TEMP_SOC -ge CRIT_TEMP_SOC ]]; then
    logger "CRITICAL: raspi_temp_mon: SoC temperature reached ${CURRENT_TEMP_SOC}C. Initiating shutdown."
    /sbin/shutdown -P now "Critical SoC temperature"
fi

# Test PMIC
CURRENT_TEMP_PMIC=$(vcgencmd measure_temp pmic | grep -oE '=[0-9]+' | grep -oE '[0-9]+')

if [ -n "$CURRENT_TEMP_PMIC" ] && [[ CURRENT_TEMP_PMIC -ge CRIT_TEMP_PMIC ]]; then
    logger "CRITICAL: raspi_temp_mon: PMIC temperature reached ${CURRENT_TEMP_PMIC}C. Initiating shutdown."
    /sbin/shutdown -P now "Critical PMIC temperature"
fi

logger "INFO: raspi_temp_mon: SoC: ${CURRENT_TEMP_SOC}C. PMIC: ${CURRENT_TEMP_PMIC}C."
