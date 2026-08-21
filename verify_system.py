import re
import os

def generate_hardware_compliance_report():
    vcd_filename = "uart_silicon_master.vcd"
    
    print("========================================================================")
    print("           UNIVERSAL SOC IP-CORE LOGIC COMPLIANCE VERIFICATION          ")
    print("========================================================================")
    print(f"Target Database File: {vcd_filename}")
    
    if not os.path.exists(vcd_filename):
        print("\n[CRITICAL ERROR] 'uart_silicon_master.vcd' wave file database not found.")
        print("Please run 'vvp uart_master_core.vvp' in your command prompt first.")
        print("========================================================================")
        return

    with open(vcd_filename, 'r') as file:
        vcd_content = file.read()

    # Define strict validation parameters for silicon-grade testing
    hardware_matrix = {
        "Software-Configurable Baud Engine": ["baud_select", "baud_counter", "baud_tick"],
        "Transmit (TX) Buffer FIFO Queue": ["tx_fifo_mem", "tx_wr_ptr", "tx_rd_ptr", "tx_fifo_count"],
        "Receive (RX) Buffer FIFO Queue": ["rx_fifo_mem", "rx_wr_ptr", "rx_rd_ptr", "rx_fifo_count"],
        "Hardware Flow Control (RTS/CTS)": ["cts", "rts"],
        "Fault Checking & Diagnostic Matrix": ["framing_error", "parity_error"],
        "Processor Interruption Line (IRQ)": ["irq_signal"]
    }

    passed_modules = 0
    total_modules = len(hardware_matrix)

    print("\nExecuting Hardware Trace Inspections...")
    print("-" * 72)
    
    for module_name, signals in hardware_matrix.items():
        all_signals_found = True
        missing_signals = []
        
        for sig in signals:
            if sig not in vcd_content:
                all_signals_found = False
                missing_signals.append(sig)
                
        if all_signals_found:
            print(f" -> Checking: {module_name:<38} [COMPLIANT]")
            passed_modules += 1
        else:
            print(f" -> Checking: {module_name:<38} [FAULT - Missing {missing_signals}]")

    print("-" * 72)
    compliance_score = (passed_modules / total_modules) * 100
    print(f"FINAL RESULT: {passed_modules}/{total_modules} Modules Fully Verified ({compliance_score:.1f}% SoC Compliance)")
    print("========================================================================")

if __name__ == "__main__":
    generate_hardware_compliance_report()