import 'package:lifevault_app/core/data/mock_vault_data.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/core/widgets/vault_widgets.dart';
import 'package:material_ui/material_ui.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({required this.onUpload, super.key});

  final VoidCallback onUpload;

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final _searchController = TextEditingController();
  String _category = 'All';

  static const _categories = [
    'All',
    'Identity',
    'Insurance',
    'Vehicle',
    'Health'
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.toLowerCase();
    final documents = MockVaultData.documents.where((document) {
      final matchesCategory =
          _category == 'All' || document.category == _category;
      final matchesSearch = document.name.toLowerCase().contains(query) ||
          document.category.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeading(
            title: 'My Documents',
            subtitle: 'A clear, organized home for the records that matter.',
            trailing: FilledButton.icon(
              onPressed: widget.onUpload,
              icon: const Icon(Icons.add),
              label: const Text('Upload'),
            ),
          ),
          const MockNotice(),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Search documents',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final category in _categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      onSelected: (_) => setState(() => _category = category),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Text(
                '${documents.length} documents',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              const Text('Recently updated'),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down, size: 19),
            ],
          ),
          const SizedBox(height: 12),
          if (documents.isEmpty)
            const PanelCard(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No sample documents match your search.'),
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 900) {
                  return GridView.builder(
                    itemCount: documents.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 400,
                      mainAxisExtent: 170,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemBuilder: (context, index) =>
                        _DocumentCard(document: documents[index]),
                  );
                }
                return Column(
                  children: [
                    for (final document in documents)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _DocumentCard(document: document),
                      ),
                  ],
                );
              },
            ),
          const SizedBox(height: 24),
          const MockNotice(),
        ],
      ),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  const _DocumentCard({required this.document});

  final MockDocument document;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      child: Row(
        children: [
          IconSurface(
            icon: document.icon,
            color: document.color,
            size: 48,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  document.name,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${document.category} · ${document.updated}',
                  style: const TextStyle(color: AppTheme.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Document preview is not connected',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content:
                    Text('Document preview is not available in this mockup.'),
              ),
            ),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}

class UploadDocumentScreen extends StatefulWidget {
  const UploadDocumentScreen({required this.onDone, super.key});

  final VoidCallback onDone;

  @override
  State<UploadDocumentScreen> createState() => _UploadDocumentScreenState();
}

class _UploadDocumentScreenState extends State<UploadDocumentScreen> {
  final _formKey = GlobalKey<FormState>();
  String _category = 'Identity';
  bool _sampleAttached = false;

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Preview only: no document was uploaded or saved.'),
      ),
    );
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload document'),
        leading: IconButton(
          tooltip: 'Back to documents',
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PageHeading(
                    title: 'Add a document',
                    subtitle:
                        'Add a title and category to keep a record organized.',
                  ),
                  const MockNotice(),
                  const SizedBox(height: 20),
                  PanelCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(26),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F9FB),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: AppTheme.border,
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.cloud_upload_outlined,
                                size: 38,
                                color: AppTheme.blue,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                _sampleAttached
                                    ? 'sample-document.pdf'
                                    : 'Choose a file to preview',
                                style: const TextStyle(
                                  color: AppTheme.navy,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'File selection and upload are not connected.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppTheme.muted,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 14),
                              OutlinedButton.icon(
                                onPressed: () =>
                                    setState(() => _sampleAttached = true),
                                icon: const Icon(Icons.attach_file),
                                label: Text(
                                  _sampleAttached
                                      ? 'Replace sample'
                                      : 'Choose file',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Document name',
                            hintText: 'e.g. Passport',
                          ),
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                                  ? 'Enter a document name'
                                  : null,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _category,
                          decoration:
                              const InputDecoration(labelText: 'Category'),
                          items: const [
                            'Identity',
                            'Insurance',
                            'Vehicle',
                            'Health',
                            'Home',
                            'Other',
                          ]
                              .map(
                                (category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(category),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _category = value);
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _save,
                            child: const Text('Save preview'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
