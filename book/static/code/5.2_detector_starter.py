
## setup

@pico.task
def setup_detector():
    from machine import ADC
    global detector_adc
    detector_adc = ADC(26)


@pico.task
def read_block(n=100, interval_us=1000):
    from time import sleep_us
    total = 0
    low = 65535
    high = 0
    for _ in range(n):
        value = detector_adc.read_u16()
        total += value
        low = min(low, value)
        high = max(high, value)
        sleep_us(interval_us)
    return total / n, low, high


setup_detector()

## calibration

scale = 65535 / 3.0
calibration = [read_block()[0] for _ in range(20)]
baseline = sum(calibration) / len(calibration)
noise = max(abs(value - baseline) for value in calibration)
deadband = max(round(0.050 * scale), int(3 * noise) + 1)
strong = round(0.750 * scale)
if deadband >= strong:
    raise ValueError("Reduce noise before using the five-level display.")
print("Baseline, noise, deadband, strong:", baseline, noise, deadband, strong)

## usage 
from time import sleep


def position_level(delta, deadband, strong):
    if delta > strong:
        return 2
    if delta > deadband:
        return 1
    if delta < -strong:
        return -2
    if delta < -deadband:
        return -1
    return 0


labels = ("far left", "left", "centre", "right", "far right")
for _ in range(200):
    mean, low, high = read_block()
    if low < 0.1 * scale or high > 2.9 * scale:
        print("Near ADC limit: move the light away and check the circuit.")
        break
    delta = mean - baseline
    level = position_level(delta, deadband, strong)
    index = 2 - level
    cells = ["."] * 5
    cells[index] = "*"
    print("[" + "|".join(cells) + "]", labels[index],
          "U =", round(mean / scale, 3), "V; corrected =", round(delta))
    sleep(0.05)