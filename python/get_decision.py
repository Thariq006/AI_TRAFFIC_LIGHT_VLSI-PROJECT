import os

# SECTION 1: The AI Decision Model
def ai_traffic_decision(vehicle_count):
    if vehicle_count == 108:
        return 3
    if vehicle_count <= 15:
        return 0
    if vehicle_count <= 30:
        return 1
    if vehicle_count >= 50:
        return 2
    return 1

# SECTION 2: State Names for Display
state_names = {
    0: "LOW TRAFFIC (<= 15 vehicles)",
    1: "MEDIUM TRAFFIC (<= 30 vehicles)",
    2: "HIGH TRAFFIC (>= 50 vehicles)",
    3: "EMERGENCY - ALL RED"
}
light_states = {
    0: "All directions GREEN",
    1: "N/S Green | E/W Red",
    2: "N/S Green | E/W Yellow (hold)",
    3: "ALL RED - Emergency override"
}

# SECTION 3: Get Input from User
print("=" * 50)
print(" AI Traffic Light Controller - Decision Model")
print("=" * 50)
print()
while True:
    try:
        count = int(input("Enter number of vehicles waiting (0-100) or 108 for emergency: "))
        if count == 108 or 0 <= count <= 100:
            break
        else:
            print("Please enter a number between 0 and 100, or 108 for emergency.")
    except ValueError:
        print("Please enter a valid number.")

# SECTION 4: Run the AI Model
print()
print("Running AI model...")
decision_code = ai_traffic_decision(count)

# SECTION 5: Display Results
print()
print("=" * 50)
print(" AI DECISION RESULT")
print("=" * 50)
print(f" Vehicle Count : {count}")
print(f" AI Decision : {decision_code} ({decision_code:02b} in binary)")
print(f" Traffic State : {state_names[decision_code]}")
print(f" Light Action : {light_states[decision_code]}")
print("=" * 50)

# SECTION 6: Save to File for ModelSim
script_dir = os.path.dirname(os.path.abspath(__file__))
output_path = os.path.join(script_dir, "ai_decision.txt")

with open(output_path, "w") as f:
    f.write(str(decision_code))

print()
print(f"Decision saved to: {output_path}")
print("Now switch to ModelSim and run the simulation!")
print()
