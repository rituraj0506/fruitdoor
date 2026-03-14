import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/location_cubit.dart';
import 'cubits/location_state.dart';

class ServiceAvailableScreen extends StatefulWidget {
  const ServiceAvailableScreen({super.key});

  @override
  State<ServiceAvailableScreen> createState() =>
      _ServiceAvailableScreenState();
}

class _ServiceAvailableScreenState extends State<ServiceAvailableScreen> {
  final TextEditingController societyController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  final FocusNode societyFocus = FocusNode();
  final FocusNode pincodeFocus = FocusNode();

  /// 🔥 Tracks if user confirmed detected location
  bool locationConfirmed = false;

  @override
  void dispose() {
    societyController.dispose();
    pincodeController.dispose();
    societyFocus.dispose();
    pincodeFocus.dispose();
    super.dispose();
  }

  /// 🏆 Apply detected location safely
  void applyDetectedLocation(String address, String pincode) {
    setState(() => locationConfirmed = true);

    societyController.text = address;
    pincodeController.text = pincode;

    societyController.selection = TextSelection.fromPosition(
      TextPosition(offset: societyController.text.length),
    );

    Future.delayed(const Duration(milliseconds: 100), () {
      societyFocus.requestFocus();
    });
  }

  /// 🔄 Allow manual editing again
  void enableManualEdit() {
    setState(() => locationConfirmed = false);

    Future.delayed(const Duration(milliseconds: 100), () {
      societyFocus.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        title: const Text("Service Availability"),
      ),
      resizeToAvoidBottomInset: true,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// 🌿 Header Icon
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: theme.secondary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.location_on,
                  size: 50, color: theme.inversePrimary),
            ),

            const SizedBox(height: 20),

            Text(
              "Check Service Availability",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.inversePrimary,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Enter society and pincode\nor use your location",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: theme.inversePrimary.withOpacity(0.7),
              ),
            ),

            const SizedBox(height: 30),

            /// 📦 FORM CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: theme.primary.withOpacity(0.1),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Column(
                children: [

                  /// 🏢 Society Field
                  TextField(
                    controller: societyController,
                    focusNode: societyFocus,
                    decoration: InputDecoration(
                      labelText: "Society / Area",
                      prefixIcon:
                      Icon(Icons.home_outlined, color: theme.primary),
                      filled: true,
                      fillColor: theme.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 🔢 Pincode Field
                  TextField(
                    controller: pincodeController,
                    focusNode: pincodeFocus,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: InputDecoration(
                      labelText: "Pincode",
                      prefixIcon: Icon(Icons.pin_drop_outlined,
                          color: theme.primary),
                      counterText: "",
                      filled: true,
                      fillColor: theme.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 📍 Use My Location
                  OutlinedButton.icon(
                    onPressed: () {
                      context.read<LocationCubit>().fetchLocation();
                    },
                    icon: const Icon(Icons.my_location),
                    label: const Text("Use My Location"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.primary,
                      side: BorderSide(color: theme.primary),
                      minimumSize: const Size(double.infinity, 52),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// 📍 LOCATION CONFIRMATION CARD
                  BlocBuilder<LocationCubit, LocationState>(
                    builder: (context, state) {

                      if (state is LocationLoaded && !locationConfirmed) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.background,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: theme.primary.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [
                                  Icon(Icons.location_on,
                                      color: theme.primary),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Detected Location",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: theme.inversePrimary,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              Text(state.location.address),

                              const SizedBox(height: 6),

                              Text(
                                "Pincode: ${state.location.pincode}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: theme.primary,
                                ),
                              ),

                              const SizedBox(height: 14),

                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () =>
                                          applyDetectedLocation(
                                            state.location.address,
                                            state.location.pincode,
                                          ),
                                      child: const Text("Use This"),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: enableManualEdit,
                                      child:
                                      const Text("Edit Manually"),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }

                      if (state is LocationLoading) {
                        return const CircularProgressIndicator();
                      }

                      if (state is LocationError) {
                        return Text(state.message,
                            style:
                            const TextStyle(color: Colors.red));
                      }

                      return const SizedBox();
                    },
                  ),

                  /// 🏆 SELECTED LOCATION BANNER (Mistake Recovery)
                  if (locationConfirmed)
                    Container(
                      margin: const EdgeInsets.only(top: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.secondary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [

                          Icon(Icons.check_circle,
                              color: theme.primary),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "Using detected location",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: theme.inversePrimary,
                              ),
                            ),
                          ),

                          TextButton(
                            onPressed: enableManualEdit,
                            child: const Text("Change"),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 20),

                  /// ✅ Check Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        /// TODO: availability logic
                      },
                      child: const Text("Check Availability"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Opacity(
              opacity: 0.25,
              child: Icon(Icons.eco,
                  size: 110, color: theme.primary),
            ),
          ],
        ),
      ),
    );
  }
}


