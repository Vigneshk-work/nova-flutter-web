
import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  final Function(String selectedItem) onSelected;
  final String selectedItem;
  const CustomDropdown({super.key, required this.onSelected, required this.selectedItem});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  bool _isExpanded = false;
  late String _selectedItem;

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.selectedItem; // ← set default
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header section
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedItem,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A326F),
                      ),
                    ),
                    const SizedBox(width: 20,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child:Icon(
                        _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        size: 20,
                        color: const Color(0xFF0A326F),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Dropdown content
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: _isExpanded ? 150 : 0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
            boxShadow: _isExpanded ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ] : [],
          ),
          margin: EdgeInsets.only(top: _isExpanded ? 2 : 0),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              children: [
                _buildDropdownItem('Blood sugar (HbA1c)'),
                _buildDropdownItem('Weight (kg)'),
                // _buildDropdownItem('Reduction of CVD risk (%)'),
                _buildDropdownItem('All Predictions'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownItem(String title) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedItem = title;
          _isExpanded = false;
        });
        widget.onSelected(title); // ← notify parent
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: _selectedItem == title
                    ? Colors.indigo
                    : const Color(0xFF0A326F),
                fontWeight: _selectedItem == title ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

}