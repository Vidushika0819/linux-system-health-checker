#!/bin/bash
# Log Management

# Create logs directory if it does not exist
mkdir -p logs reports

# Generate log filename using current date and time
LOG_FILE="logs/system_health_$(date +%Y-%m-%d_%H-%M-%S).log"
REPORT_FILE="reports/system_report_$(date +%Y-%m-%d_%H-%M-%S).txt"

# Redirect all script output to screen and log file
exec > >(tee -a "$LOG_FILE") 2>&1

#Linux System Health Checker
#Phase 02 - System Information

#Collect system information

HOSTNAME=$(hostname)

source /etc/os-release
OS_NAME=$PRETTY_NAME

KERNEL_VERSION=$(uname -r)

CURRENT_DATE=$(date +"%Y-%m-%d %H:%M:%S")

SYSTEM_UPTIME=$(uptime -p)

#CPU Usage Monitoring

#Function to read CPU statistics
get_cpu_stats() {
	awk '/^cpu / {
		idle = $5 + $6
		total = 0

		for (i = 2; i <= NF; i++) {
			total += $i
		}

		print total, idle
		exit
	}' /proc/stat
}

#First CPU reading
read -r TOTAL1 IDLE1 < <(get_cpu_stats)

#Wait for one second
sleep 1

#Second CPU reading
read -r TOTAL2 IDLE2 < <(get_cpu_stats)

#Calculate CPU usage percentage
CPU_USAGE=$(awk \
	-v total1="$TOTAL1" \
	-v idle1="$IDLE1" \
	-v total2="$TOTAL2" \
	-v idle2="$IDLE2" \
	'BEGIN {
		total_diff = total2 - total1
		idle_diff = idle2 - idle1

		if (total_diff > 0) {
			usage = (total_diff - idle_diff) * 100 / total_diff
			printf "%.2f%%", usage
		} else {
			print "0.00%"
		}
	}'
)

# Memory (RAM) Monitoring

# Read total and available memory
read -r MEM_TOTAL MEM_AVAILABLE < <(
    awk '
        /^MemTotal:/ {
            total = $2
        }

        /^MemAvailable:/ {
            available = $2
        }

        END {
            print total, available
        }
    ' /proc/meminfo
)

# Calculate used memory
MEM_USED=$((MEM_TOTAL - MEM_AVAILABLE))

# Convert memory values to GiB
MEM_TOTAL_GB=$(awk -v value="$MEM_TOTAL" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024
}')

MEM_USED_GB=$(awk -v value="$MEM_USED" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024
}')

MEM_AVAILABLE_GB=$(awk -v value="$MEM_AVAILABLE" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024
}')

# Calculate RAM usage percentage
MEM_USAGE=$(awk \
    -v total="$MEM_TOTAL" \
    -v used="$MEM_USED" \
    'BEGIN {
        if (total > 0) {
            printf "%.2f%%", (used / total) * 100
        } else {
            print "0.00%"
        }
    }')

# Disk Monitoring

# Get disk information for root filesystem
DISK_INFO=$(df -B1 / | awk 'NR==2 {
    print $2, $3, $4, $5
}')

# Store disk values
read -r DISK_TOTAL DISK_USED DISK_AVAILABLE DISK_USAGE < <(
    echo "$DISK_INFO"
)

# Convert bytes to GiB
DISK_TOTAL_GB=$(awk -v value="$DISK_TOTAL" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024 / 1024
}')

DISK_USED_GB=$(awk -v value="$DISK_USED" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024 / 1024
}')

DISK_AVAILABLE_GB=$(awk -v value="$DISK_AVAILABLE" 'BEGIN {
    printf "%.2f GiB", value / 1024 / 1024 / 1024
}')

# Remove percentage symbols for calculations

CPU_VALUE=${CPU_USAGE%\%}
MEM_VALUE=${MEM_USAGE%\%}
DISK_VALUE=${DISK_USAGE%\%}

#Display system information

echo "============================================"
echo "          LINUX SYSTEM HEALTH CHECK"
echo "============================================"

echo ""
echo "Hostname           : $HOSTNAME"
echo "Operating System   : $OS_NAME"
echo "Kernel Version     : $KERNEL_VERSION"
echo "Current Date       : $CURRENT_DATE"
echo "System Uptime      : $SYSTEM_UPTIME"
echo "CPU Usage          : $CPU_USAGE"
echo "Total RAM          : $MEM_TOTAL_GB"
echo "Used RAM           : $MEM_USED_GB"
echo "Available RAM      : $MEM_AVAILABLE_GB"
echo "RAM Usage          : $MEM_USAGE"
echo "Total Disk         : $DISK_TOTAL_GB"
echo "Used Disk          : $DISK_USED_GB"
echo "Available Disk     : $DISK_AVAILABLE_GB"
echo "Disk Usage         : $DISK_USAGE"
echo ""
echo "============================================="
echo "        SYSTEM INFORMATION COMPLETED"
echo "============================================="

# System Health Alerts

echo ""
echo "============================================"
echo "          SYSTEM HEALTH ALERTS"
echo "============================================"

# CPU Alert
if awk -v usage="$CPU_VALUE" 'BEGIN { exit !(usage >= 80) }'; then
    echo "CPU Status        : WARNING - High CPU Usage"
else
    echo "CPU Status        : HEALTHY"
fi

# RAM Alert
if awk -v usage="$MEM_VALUE" 'BEGIN { exit !(usage >= 80) }'; then
    echo "RAM Status        : WARNING - High RAM Usage"
else
    echo "RAM Status        : HEALTHY"
fi

# Disk Alert
if awk -v usage="$DISK_VALUE" 'BEGIN { exit !(usage >= 80) }'; then
    echo "Disk Status       : WARNING - Low Disk Space"
else
    echo "Disk Status       : HEALTHY"
fi

echo "============================================"

# Report Generation

echo ""
echo "============================================"
echo "       SYSTEM HEALTH REPORT COMPLETED"
echo "============================================"

# Copy log file to reports directory
cp "$LOG_FILE" "$REPORT_FILE"

echo ""
echo "Report saved successfully!"
echo "Report Location : $REPORT_FILE"
