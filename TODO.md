
2# TODO: Add Cow Details Section with Hardware Components

## Plan Summary
Add a cow details section that includes hardware components (e.g., sensors) attached to each cow. This involves updating the model, UI, and provider.

## Steps
1. **Update Cow Model (cow.dart):** Add `List<HardwareComponent> hardwareComponents` to Cow class and create `HardwareComponent` model.
2. **Update Cow Detail Screen (cow_detail_screen.dart):** Add a new section to display hardware components below vitals.
3. **Update Cow Provider (cow_provider.dart):** Add methods to load and manage hardware components, integrate with BLE.
4. **Test and Verify:** Test the new section and BLE integration.

## Progress
- [x] Step 1: Update Cow Model
- [x] Step 2: Update Cow Detail Screen
- [x] Step 3: Update Cow Provider
- [x] Step 4: Test and Verify
