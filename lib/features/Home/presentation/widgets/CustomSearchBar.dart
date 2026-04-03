import 'package:flutter/material.dart';
import 'package:kemetvision/features/search/data/models/placeFilter.dart';
import 'package:kemetvision/core/utils/app_constants.dart';

class Customsearchbar extends StatefulWidget {
  final Function(String query, PlaceFilter? filters)? onSearch;
  const Customsearchbar({super.key, this.onSearch});

  @override
  State<Customsearchbar> createState() => _CustomsearchbarState();
}

class _CustomsearchbarState extends State<Customsearchbar> {
  String _lastQuery = '';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFEDEBE4),
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextField(
       onChanged: (value) {
    _lastQuery = value;

    if (widget.onSearch != null) {
      widget.onSearch!(value, null);
    }
  },

              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Discover Your Place Now!",
                icon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        GestureDetector(
          onTap: () async {
            final filters = await showModalBottomSheet(
              context: context,
                    backgroundColor: const Color(0xfffffef9),

              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (_) => Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SizedBox(
                  height: 480, // Slightly taller to accommodate new UI
                  child: const _FilterSheetContent(),
                ),
              ),
            );

            if (filters != null && widget.onSearch != null) {
              widget.onSearch!(_lastQuery, filters);
            }
          },

          child: Container(
            height: 46,
            width: 46,
            decoration: const BoxDecoration(
              color: Color(0xFFEDEBE4),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.tune, color: Color(0xff75746D)),
          ),
        ),
      ],
    );
  }
}

class _FilterSheetContent extends StatefulWidget {
  const _FilterSheetContent();

  @override
  State<_FilterSheetContent> createState() => _FilterSheetContentState();
}

class _FilterSheetContentState extends State<_FilterSheetContent> {
  String? selectedGovernorate;
  String? selectedCategory;
  bool onlyWithBooking = false;

  void _clearFilters() {
    setState(() {
      selectedGovernorate = null;
      selectedCategory = null;
      onlyWithBooking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag Handle
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha(80),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Header with Clear Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Filters",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: _clearFilters,
                  child: Text(
                    "Clear All",
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Governorate
            DropdownButtonFormField<String>(
              hint: const Text("Governorate"),
              initialValue: selectedGovernorate,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              items: AppConstants.governorates
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (value) => setState(() => selectedGovernorate = value),
            ),
            const SizedBox(height: 16),

            // Category
            DropdownButtonFormField<String>(
              hint: const Text("Category"),
              initialValue: selectedCategory,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              items: AppConstants.categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) => setState(() => selectedCategory = value),
            ),
            const SizedBox(height: 16),

            // Only booking toggle (tappable row)
            InkWell(
              onTap: () => setState(() => onlyWithBooking = !onlyWithBooking),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                child: Row(
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: onlyWithBooking,
                        onChanged: (value) =>
                            setState(() => onlyWithBooking = value ?? false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Only with booking",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Apply Button
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  PlaceFilter(
                    governorate: selectedGovernorate,
                    category: selectedCategory,
                    onlyWithBooking: onlyWithBooking,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5E4A04),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Apply Filters",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
