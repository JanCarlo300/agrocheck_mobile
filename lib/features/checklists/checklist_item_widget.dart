import 'package:flutter/material.dart';
import '../../models/checklist_item.dart';
import 'package:image_picker/image_picker.dart';

class ChecklistItemWidget extends StatefulWidget {
  final ChecklistItem item;
  final dynamic initialAnswer;
  final ValueChanged<dynamic> onChanged;
  final ValueChanged<String?> onPhotoTaken;

  const ChecklistItemWidget({
    super.key,
    required this.item,
    this.initialAnswer,
    required this.onChanged,
    required this.onPhotoTaken,
  });

  @override
  State<ChecklistItemWidget> createState() => _ChecklistItemWidgetState();
}

class _ChecklistItemWidgetState extends State<ChecklistItemWidget> {
  String? status;
  String? text;
  double? number;
  String? photoPath;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // initialAnswer may be null or a value; we keep simple
  }

  Future<void> _takePhoto() async {
    final XFile? img = await _picker.pickImage(source: ImageSource.camera, imageQuality: 75);
    if (img != null) {
      setState(() => photoPath = img.path);
      widget.onPhotoTaken(img.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final i = widget.item;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(i.label, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (i.type == ItemType.status) Wrap(
            spacing: 8,
            children: ['OK', 'Atenção', 'Crítico'].map((s) => ChoiceChip(
              label: Text(s),
              selected: status == s,
              onSelected: (_) {
                setState(() => status = s);
                widget.onChanged(s);
              },
            )).toList(),
          ),
          if (i.type == ItemType.text) TextField(onChanged: (v) { text = v; widget.onChanged(v); }, decoration: const InputDecoration(hintText: 'Observações')),
          if (i.type == ItemType.number) TextField(onChanged: (v) { number = double.tryParse(v); widget.onChanged(number); }, keyboardType: TextInputType.number),
          if (i.type == ItemType.photo || i.photoRequired) Row(children: [
            ElevatedButton.icon(onPressed: _takePhoto, icon: const Icon(Icons.camera_alt), label: const Text('Anexar foto')),
            const SizedBox(width: 12),
            if (photoPath != null) const Icon(Icons.check_circle, color: Colors.green)
          ]),
        ]),
      ),
    );
  }
}
