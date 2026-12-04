"""Bench check for the four DAC input pairs in Manual 5.2, Task I2.

Run on your computer with `python test.py` in the course Python environment.
Connect the Student Pico over USB and close other serial sessions first.

Wire DAC A to the R1 input and DAC B to the R2 input. Select the 3.0 V DAC
reference on J205. Connect Uvar1 to the bottom of R4 and use a common ground.
Measure this reference at R4 with the DMM and enter it when prompted.
Connect the subtractor output to ADC0 U+ and jumper ADC0 U- to GNDA.
Set ADC0 to DC coupling, 1x input and amplifier gain, and leave J302 open.
Set J301 to connect IA REF to AGND.
Keep the photodiode converters disconnected from the subtractor for this test.
"""

import argparse
from typing import NamedTuple

from alpaca import list_boards
from belay import BelayException, Device, PyboardError, PyboardException


ADC_FULL_SCALE_V = 3.0
ADC_MARGIN_V = 0.10
# Allow for the kit resistors and board voltage references in this bench check.
TOLERANCE_V = 0.20

BENCH_CASES = (
    (0.5, 1.5),
    (1.5, 0.5),
    (0.5, 0.5),
    (1.5, 1.5),
)


class CaseResult(NamedTuple):
    passed: bool
    sign_reversed: bool


def run_tests(pico, reference_v):
    @pico.task
    def setup():
        from dac import DAC
        from machine import ADC

        global dac_a, dac_b, adc0
        dac_a = DAC("A", v_ref=3000, gain=1)
        dac_b = DAC("B", v_ref=3000, gain=1)
        adc0 = ADC(26)

    @pico.task
    def set_inputs(left_v, right_v):
        dac_a.write(left_v)
        dac_b.write(right_v)

    @pico.task
    def read_adc0():
        from time import sleep_ms

        sleep_ms(150)
        total = 0
        lowest = 65535
        highest = 0
        for _ in range(64):
            sample = adc0.read_u16()
            total += sample
            lowest = min(lowest, sample)
            highest = max(highest, sample)
            sleep_ms(1)
        return total / 64, lowest, highest

    def check_case(left_v, right_v):
        set_inputs(left_v, right_v)
        mean, low, high = read_adc0()
        volts_per_count = ADC_FULL_SCALE_V / 65535
        output_v = mean * volts_per_count
        difference_v = right_v - left_v
        expected_v = reference_v + difference_v
        in_range = (
            low * volts_per_count >= ADC_MARGIN_V
            and high * volts_per_count <= ADC_FULL_SCALE_V - ADC_MARGIN_V
        )
        passed = abs(output_v - expected_v) <= TOLERANCE_V and in_range
        sign_reversed = (
            in_range
            and difference_v != 0
            and not passed
            and abs(output_v - (reference_v - difference_v)) <= TOLERANCE_V
        )
        status = "PASS" if passed else "FAIL"
        reading = f"{output_v:+.3f}" if in_range else "--"
        print(
            f"{left_v:5.2f} {right_v:5.2f} {expected_v:+11.3f} "
            f"{reading:>11}  {status}",
            flush=True,
        )
        if not in_range:
            print("  ADC0 samples approached a rail. Check Uvar1, J301 and the output with the DMM.")
        return CaseResult(passed, sign_reversed)

    setup()
    print(f"Measured R4 reference {reference_v:.3f} V. Output tolerance +/-{TOLERANCE_V:.2f} V.")
    print("  A/V   B/V  Expected/V  Measured/V  Result")
    try:
        # Equal inputs should put the output near the measured reference.
        if not check_case(1.0, 1.0).passed:
            print("Setup check failed. Verify Uvar1 at R4 and J301 at AGND.")
            print("Overall FAIL (the four I2 cases were skipped).")
            return 1

        results = [check_case(left, right) for left, right in BENCH_CASES]
        passed_count = sum(result.passed for result in results)
        if passed_count == len(results):
            print("Overall PASS (all 4 I2 cases passed).")
            return 0

        if all(
            result.passed if left == right else result.sign_reversed
            for (left, right), result in zip(BENCH_CASES, results)
        ):
            print("Both readings move opposite to the prediction. DAC A and DAC B may be swapped.")
            print("Check that DAC A goes to R1 and DAC B goes to R2.")
            print("Also check that ADC0 U+ goes to the subtractor output and U- to GNDA.")
        print(f"Overall FAIL ({passed_count}/{len(results)} I2 cases passed).")
        return 1
    finally:
        set_inputs(1.0, 1.0)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--port", help="Student Pico serial port")
    parser.add_argument("--reference", type=float, help="Reference measured at R4 in volts")
    args = parser.parse_args()

    reference_v = args.reference
    if reference_v is None:
        try:
            reference_v = float(input("Reference measured at R4 (V): "))
        except (ValueError, EOFError):
            parser.error("Enter the reference measured at R4 as a number in volts.")
    if not 1.1 <= reference_v <= 1.9:
        parser.error("Use a reference between 1.1 and 1.9 V for these DAC cases.")

    try:
        port = args.port
        if port is None:
            boards = list_boards()
            if not boards:
                print("No Student Pico serial port found. Check the USB connection.")
                return 2
            if len(boards) > 1:
                ports = ", ".join(board.to_port() for board in boards)
                print(f"Multiple serial ports found ({ports}). Use --port for the Student Pico.")
                return 2
            port = boards[0].to_port()

        print(f"Manual 5.2, Task I2 on {port}")
        with Device(port) as pico:
            return run_tests(pico, reference_v)
    except (BelayException, PyboardError, PyboardException, OSError) as exc:
        details = str(exc) or type(exc).__name__
        print(f"Could not finish the board test ({details}).")
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
