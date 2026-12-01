"""Starter script for Manual 4.1, Tasks I5 and I6 (transimpedance measurement).

Task I5: fill in main() with the *_dryrun functions (no ALPACA needed) and
         write your own plots.
Task I6: remove "_dryrun" from the three hardware calls in main() and run the
         script once per LED.

Wiring for Task I6: DAC+DC (J402) -> LED anode, LED cathode -> GNDA,
opamp output -> ADC0 U+ (1x gain, DC coupling, Ref = GND).
"""

import numpy as np

RF_OHM = 100e3          # Feedback resistor [Ohm]
ADC_VREF = 3.0          # ADC0 full scale at 1x gain [V]
MAINS_HZ = 50.0         # Mains frequency [Hz]
SAMPLE_DT_MS = 1        # Time between ADC0 samples [ms]
AMBIENT_SAMPLES = 50    # Ambient burst: 50 ms (2.5 mains cycles)
SWEEP_SAMPLES = 30      # Burst at each LED step: 30 ms (1.5 mains cycles)
SETTLE_MS = 150         # Wait after each LED step [ms] (DAC+DC time constant is 33 ms)
MAX_LED_V = 4.0         # Peak LED drive voltage [V] (DAC+DC gives 0 to 5 V)

# LED drive voltages: 0 V up to MAX_LED_V in 12 steps, then back down to 0 V
U_UP = [MAX_LED_V * i / 12 for i in range(13)]
U_LED = U_UP + U_UP[-2::-1]


# =============================================================================
# Block 1: Connection
# =============================================================================
def connect_alpaca():
    """Connect to the first ALPACA board found over USB."""
    from alpaca import list_boards
    from belay import Device

    boards = list_boards()
    if not boards:
        raise RuntimeError("No ALPACA board found over USB.")
    return Device(boards[0].to_port())


class _NoBoard:
    def close(self):
        pass


def connect_alpaca_dryrun():
    """Stand-in for connect_alpaca() so Task I5 runs without an ALPACA."""
    return _NoBoard()


# =============================================================================
# Block 2: Acquisition (each burst is a list of raw 16-bit ADC0 counts)
# =============================================================================
def _measure(pico, u_led_list, n_samples):
    """On the ALPACA: for each LED voltage, set DAC+DC, wait, record one burst."""

    @pico.task
    def task(u_led_list, n_samples, settle_ms, dt_ms):
        import helper
        import utime
        from machine import ADC

        adc0 = ADC(26)
        helper.link.uart.init(115200, timeout=2)  # fast replies from the helper
        helper.awg_r2r_stop()

        bursts = []
        for u_led in u_led_list:
            # DAC+DC full scale is 3.3 V * (1 + 5.1k/10k), about 5.0 V
            helper.awg_r2r_offset(min(u_led / 5.0, 1.0), False)
            utime.sleep_ms(settle_ms)

            burst = []
            t_next = utime.ticks_ms()
            for _ in range(n_samples):
                while utime.ticks_diff(t_next, utime.ticks_ms()) > 0:
                    pass  # wait for the next sample time
                burst.append(adc0.read_u16())
                t_next = utime.ticks_add(t_next, dt_ms)
            bursts.append(burst)
        return bursts

    return task(u_led_list, n_samples, SETTLE_MS, SAMPLE_DT_MS)


def _measure_dryrun(u_led_list, n_samples):
    """Synthetic twin of _measure(): a model LED, ambient light, and 50 Hz hum."""
    rng = np.random.default_rng()
    t_s = np.arange(n_samples) * SAMPLE_DT_MS / 1000.0
    bursts = []
    for u_led in u_led_list:
        u_photo = 0.85 * max(u_led - 2.4, 0.0)  # model LED lights up above 2.4 V
        hum = 0.12 * np.sin(2 * np.pi * MAINS_HZ * t_s + rng.uniform(0, 2 * np.pi))
        u_out = 0.18 + u_photo + hum + rng.normal(0.0, 0.002, n_samples)
        counts = np.clip(u_out, 0.0, ADC_VREF) / ADC_VREF * 65535
        bursts.append([int(c) for c in counts])
    return bursts


def measure_ambient(pico):
    """LED off: one raw ADC0 burst of AMBIENT_SAMPLES samples."""
    return _measure(pico, [0.0], AMBIENT_SAMPLES)[0]


def measure_ambient_dryrun(pico):
    return _measure_dryrun([0.0], AMBIENT_SAMPLES)[0]


def measure_sweep(pico):
    """One raw ADC0 burst of SWEEP_SAMPLES samples for every voltage in U_LED."""
    return _measure(pico, U_LED, SWEEP_SAMPLES)


def measure_sweep_dryrun(pico):
    return _measure_dryrun(U_LED, SWEEP_SAMPLES)


# =============================================================================
# Block 3: Unit conversion
# =============================================================================
def counts_to_volts(counts):
    """Convert raw 16-bit ADC0 counts (one value or a list) to volts."""
    return np.asarray(counts, dtype=float) * ADC_VREF / 65535


# =============================================================================
# Block 4: Mains-aware averaging (PROVIDED)
# =============================================================================
def average_mains_aware(samples, sample_dt_ms=SAMPLE_DT_MS, mains_hz=MAINS_HZ):
    """Return the mean of `samples` over the largest whole number of mains cycles.

    Over one full mains cycle the 50 Hz hum averages to zero, so only whole
    cycles are kept and the trailing partial cycle is dropped.
    """
    samples_per_cycle = round(1000.0 / mains_hz / sample_dt_ms)  # 20 at 50 Hz, 1 ms
    n_used = (len(samples) // samples_per_cycle) * samples_per_cycle
    if n_used == 0:  # burst shorter than one cycle: use the plain mean
        return float(np.mean(samples))
    return float(np.mean(samples[:n_used]))


# =============================================================================
# Block 5: Main workflow (FILL IN DURING TASK I5)
# =============================================================================
def main():
    # Step 1: Connect.
    #   Task I5: pico = connect_alpaca_dryrun()
    #   Task I6: pico = connect_alpaca()
    pico = connect_alpaca_dryrun()

    # Step 2: Measure the raw ambient burst (LED off).
    #   Task I5: ambient_raw = measure_ambient_dryrun(pico)
    #   Task I6: ambient_raw = measure_ambient(pico)
    # YOUR CODE HERE

    # Step 3: Measure the raw sweep bursts (one burst per voltage in U_LED).
    #   Task I5: sweep_raw = measure_sweep_dryrun(pico)
    #   Task I6: sweep_raw = measure_sweep(pico)
    # YOUR CODE HERE

    pico.close()

    # Step 4: Convert every burst to volts (counts_to_volts) and average it
    #   (average_mains_aware): one ambient voltage, one voltage per sweep step.
    # YOUR CODE HERE

    # Step 5: Subtract the ambient voltage from every sweep voltage to get
    #   U_out, then compute the photocurrent I_photo = U_out / RF_OHM in uA.
    # YOUR CODE HERE

    # Step 6: Plot with matplotlib:
    #   1) one raw burst against time in ms (check the 50 Hz ripple),
    #   2) U_out and I_photo against U_LED. Label each graph with the LED name.
    # YOUR CODE HERE


if __name__ == "__main__":
    main()
