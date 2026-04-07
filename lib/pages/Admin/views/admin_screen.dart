import 'dart:typed_data';
import 'package:compliance/pages/Admin/blocs/admin_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart'; // Import this

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminBloc()..add(LoadAdminData(DateTime.now())),
      child: const _AdminView(),
    );
  }
}

class _AdminView extends StatefulWidget {
  const _AdminView();

  @override
  State<_AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<_AdminView> {
  DateTime _selectedDate = DateTime.now();
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  void _pickDate(BuildContext context) async {
    final newDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2025),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(primary: Colors.black),
        ),
        child: child!,
      ),
    );

    if (newDate != null && mounted) {
      setState(() => _selectedDate = newDate);
      context.read<AdminBloc>().add(LoadAdminData(newDate));
    }
  }

  void _showAddDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<AdminBloc>(),
        child: const _AddDetailDialog(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AdminBloc, AdminState>(
      listener: (context, state) {
        if (state is AdminItemSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green));
        } else if (state is AdminItemError) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red));
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: Padding(
          padding: const EdgeInsets.all(20.0), // Reduced Padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildControls(context),
              const SizedBox(height: 15),
              _buildTableHeader(),
              const SizedBox(height: 8),
              Expanded(child: _buildTableBody()),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddDetailsDialog(context),
          backgroundColor: Colors.black,
          icon: const Icon(Icons.add, size: 20 , color: Colors.white,),
          label: const Text("Add Item", style: TextStyle(fontSize: 13 , color: Colors.white)),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8), // Smaller icon box
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),
          child: const Icon(Icons.admin_panel_settings, size: 24),
        ),
        const SizedBox(width: 15),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Compliance Dashboard",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Daily Employee Hygiene Reports",
                style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ],
    );
  }

  Widget _buildControls(BuildContext context) {
    return SizedBox(
      height: 40, // Compact height
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _searchQuery = val.toLowerCase()),
              style: const TextStyle(fontSize: 13),
              decoration: InputDecoration(
                hintText: "Search...",
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 15),
          InkWell(
            onTap: () => _pickDate(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300)),
              child: Center(
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Colors.black54),
                    const SizedBox(width: 8),
                    Text(DateFormat('MMM dd').format(_selectedDate),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () => context.read<AdminBloc>().add(LoadAdminData(_selectedDate)),
            icon: const Icon(Icons.refresh, size: 20),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
          color: Colors.black87, borderRadius: BorderRadius.circular(10)),
      child: const Row(
        children: [
          Expanded(flex: 1, child: _HeaderCell("ID")),
          Expanded(flex: 2, child: _HeaderCell("Employee")),
          Expanded(flex: 1, child: _HeaderCell("Time")),
          Expanded(flex: 3, child: _HeaderCell("Report")),
          Expanded(flex: 1, child: _HeaderCell("Status")),
        ],
      ),
    );
  }

  Widget _buildTableBody() {
    return BlocBuilder<AdminBloc, AdminState>(
      builder: (context, state) {
        if (state is AdminLoading) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        } else if (state is AdminLoaded) {
          final filtered = state.inspections.where((item) {
            final name = (item['employee_name'] ?? '').toString().toLowerCase();
            final id = (item['employee_id'] ?? '').toString().toLowerCase();
            return name.contains(_searchQuery) || id.contains(_searchQuery);
          }).toList();

          if (filtered.isEmpty) return const Center(child: Text("No data."));

          return ListView.separated(
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              // Wrap in Animation
              return _AnimatedRow(
                index: index,
                child: _buildDataRow(filtered[index]),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildDataRow(Map<String, dynamic> record) {
    // FIX: Parse JSONB safely
    final Map<String, dynamic> checklistData =
        (record['checklist_data'] as Map<String, dynamic>?) ?? {};

    List<String> violations = [];
    checklistData.forEach((key, value) {
      if (value == false) violations.add(key);
    });

    bool isPassed = violations.isEmpty;
    String timeStr = "";
    if (record['created_at'] != null) {
      timeStr = DateFormat('hh:mm a')
          .format(DateTime.parse(record['created_at'].toString()).toLocal());
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15), // Compact padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 5,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: Text((record['employee_id'] ?? "-").toString(),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                      fontSize: 12))),
          Expanded(
              flex: 2,
              child: Text((record['employee_name'] ?? "Unknown").toString(),
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
          Expanded(
              flex: 1,
              child: Text(timeStr,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12))),

          Expanded(
            flex: 3,
            child: isPassed
                ? Row(children: [
              Icon(Icons.check_circle, size: 14, color: Colors.green.shade600),
              const SizedBox(width: 5),
              Text("Standards Met",
                  style: TextStyle(
                      color: Colors.green.shade700,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ])
                : Wrap(
              spacing: 4,
              runSpacing: 4,
              children: violations.map((v) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.red.shade100)),
                  child: Text(v,
                      style: TextStyle(
                          color: Colors.red.shade800,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                );
              }).toList(),
            ),
          ),

          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isPassed ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(isPassed ? "PASS" : "FLAG",
                    style: TextStyle(
                        color: isPassed ? Colors.green.shade700 : Colors.red.shade700,
                        fontSize: 10,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(),
        style: const TextStyle(
            color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold));
  }
}

// --- RESTORED ANIMATION ---
class _AnimatedRow extends StatefulWidget {
  final int index;
  final Widget child;
  const _AnimatedRow({required this.index, required this.child});
  @override
  State<_AnimatedRow> createState() => _AnimatedRowState();
}

class _AnimatedRowState extends State<_AnimatedRow> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _offset = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutQuart));

    // Stagger effect
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _ctrl, child: SlideTransition(position: _offset, child: widget.child));
  }
}

// --- COMPACT ADD DIALOG WITH IMAGE PICKER ---
class _AddDetailDialog extends StatefulWidget {
  const _AddDetailDialog();
  @override
  State<_AddDetailDialog> createState() => _AddDetailDialogState();
}

class _AddDetailDialogState extends State<_AddDetailDialog> {
  final _formKey = GlobalKey<FormState>();
  final _siCtrl = TextEditingController();
  final _enCtrl = TextEditingController();
  final _lblCtrl = TextEditingController();
  String _category = 'health';

  // Image State
  Uint8List? _imageBytes;
  String? _imageName;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _imageBytes = bytes;
        _imageName = image.name;
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_imageBytes == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please select an image")));
        return;
      }

      context.read<AdminBloc>().add(AddChecklistItem(
        englishText: _enCtrl.text,
        sinhalaText: _siCtrl.text,
        label: _lblCtrl.text,
        category: _category,
        imageBytes: _imageBytes!, // Send bytes
        imageName: _imageName!,   // Send name
      ));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 400, // Compact Width
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Add New Standard", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              Row(children: [
                Expanded(child: _field("English", _enCtrl)),
                const SizedBox(width: 10),
                Expanded(child: _field("Sinhala", _siCtrl)),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(child: _field("Label Key", _lblCtrl)),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField(
                    value: _category,
                    decoration: _dec("Category"),
                    items: const [
                      DropdownMenuItem(value: 'health', child: Text("Health", style: TextStyle(fontSize: 12))),
                      DropdownMenuItem(value: 'dress_code', child: Text("Dress", style: TextStyle(fontSize: 12))),
                    ],
                    onChanged: (v) => setState(() => _category = v!),
                  ),
                ),
              ]),
              const SizedBox(height: 15),

              // IMAGE PICKER BUTTON
              InkWell(
                onTap: _pickImage,
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image, size: 18, color: _imageBytes != null ? Colors.green : Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        _imageName ?? "Click to Upload Image",
                        style: TextStyle(
                            color: _imageBytes != null ? Colors.green.shade700 : Colors.grey.shade600,
                            fontSize: 12,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: 13))),
                  const SizedBox(width: 5),
                  ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    child: const Text("Save", style: TextStyle(fontSize: 13, color: Colors.white)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl) {
    return TextFormField(
      controller: ctrl,
      validator: (v) => v!.isEmpty ? "Req" : null,
      style: const TextStyle(fontSize: 12),
      decoration: _dec(label),
    );
  }

  InputDecoration _dec(String label) {
    return InputDecoration(
      labelText: label,
      isDense: true,
      contentPadding: const EdgeInsets.all(12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}