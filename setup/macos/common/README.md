# Power management

Balanced system longevity, efficiency, yet allow access to maximum safe performance levels.
You must balance power consumption, data integrity, security, NAND wear appropriately as per the situation.
Use Caffeine on macbooks to keep the system running for tasks like compiling, rendering, or running simulations.
Use TouchID for convenience or disable lock upon screen sleep
Sources:

- [SS64](https://ss64.com/mac/pmset.html)
- [UNIX manual](https://www.unix.com/man_page/osx/1/pmset/)
- [DSSW](https://www.dssw.co.uk/reference/pmset/)

## displaysleep ( No HID input > Display sleep )

 Display sleep timer in minutes.
 Set to a low value to avoid display burn-in, discoloration, and reduce power consumption.
 0: Display never turns off after idling
 X: Display turns off after X minutes of inactivity (should be ideally less than Y / sleep timer)

 sleep ( No HID input or process wakelock > System sleep )
 Sleep timer in minutes, can halt important background tasks, recommended for battery life
 0: System never sleeps
 Y: System sleeps after Y minutes of inactivity

## disksleep ( No I/O activity to target external HDD > Disk sleeps )
 Sleep timer for external HDDs
 0: Motor never stops, but high disk lifes
 +ve X  integers: Make disk sleep after X minutes of inactivity. Some believe that the value does not matter, as the hardware decides when to make the disk sleep.
 No impact on SSDs, Internal NAND chip is firmware managed.

## hibernatemode

### 0: ( HB0: RAM only sleep, never hibernate to disk )

 Hibernation triggers do not do anything.
 Less SSD writes, but uses more long term power.

### 3: ( HB3: First sleep as RAM, then eventually write to disk, then wipe RAM )

 RAM + Disk, minor power consumption, best with BAT/UPS
 Balances power consumption and data safety. Power management is done on a slow-halting spectrum.

### 25: ( HB25: Disk only hibernation )

  RAM contents are discarded immediately after hibernation, so startup takes time.
  Good for emergencies, but can stop WoL and PowerNap.
