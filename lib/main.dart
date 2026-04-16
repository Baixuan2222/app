import 'package:flutter/material.dart';
import 'package:date_time_picker/date_time_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '我的行事曆',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '我的行事曆'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _itemNameController = TextEditingController();
  String? _selectedCategory;
  String _selectedDate = DateTime.now().toString().split(' ').first;
  final Set<String> _selectedDepartments = {};
  final List<Map<String, String>> _submittedItems = [];

  @override
  void dispose() {
    _itemNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _itemNameController,
              decoration: const InputDecoration(
                labelText: '項目名稱',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              hint: const Text('類型'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: '會議', child: Text('會議')),
                DropdownMenuItem(value: '專案討論', child: Text('專案討論')),
                DropdownMenuItem(value: '聯絡客戶', child: Text('聯絡客戶')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 12),
            DateTimePicker(
              type: DateTimePickerType.date,
              initialValue: _selectedDate,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
              dateLabelText: '日期',
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _selectedDate = value;
                });
              },
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: '相關部門',
                border: OutlineInputBorder(),
              ),
              child: Column(
                children: [
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('研發部'),
                    value: _selectedDepartments.contains('研發部'),
                    onChanged: (checked) {
                      setState(() {
                        if (checked ?? false) {
                          _selectedDepartments.add('研發部');
                        } else {
                          _selectedDepartments.remove('研發部');
                        }
                      });
                    },
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('銷售部'),
                    value: _selectedDepartments.contains('銷售部'),
                    onChanged: (checked) {
                      setState(() {
                        if (checked ?? false) {
                          _selectedDepartments.add('銷售部');
                        } else {
                          _selectedDepartments.remove('銷售部');
                        }
                      });
                    },
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('財務部'),
                    value: _selectedDepartments.contains('財務部'),
                    onChanged: (checked) {
                      setState(() {
                        if (checked ?? false) {
                          _selectedDepartments.add('財務部');
                        } else {
                          _selectedDepartments.remove('財務部');
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final departmentsText = _selectedDepartments.isEmpty
                    ? '未選擇'
                    : _selectedDepartments.join('、');
                setState(() {
                  _submittedItems.add({
                    '項目名稱': _itemNameController.text.trim().isEmpty
                        ? '未填寫'
                        : _itemNameController.text.trim(),
                    '類型': _selectedCategory ?? '未選擇',
                    '日期': _selectedDate,
                    '相關部門': departmentsText,
                  });
                });
              },
              child: const Text('確定'),
            ),
            const SizedBox(height: 12),
            ..._submittedItems.map(
              (item) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('項目名稱：${item['項目名稱']}'),
                      Text('類型：${item['類型']}'),
                      Text('日期：${item['日期']}'),
                      Text('相關部門：${item['相關部門']}'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
