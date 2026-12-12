import 'package:flutter/material.dart';

class AdvancedFilterScreen extends StatefulWidget {
  final String initialName;
  final String initialStatus;
  final String initialSpecies;

  const AdvancedFilterScreen({
    super.key,
    this.initialName = '',
    this.initialStatus = '',
    this.initialSpecies = '',
  });

  @override
  State<AdvancedFilterScreen> createState() => _AdvancedFilterScreenState();
}

class _AdvancedFilterScreenState extends State<AdvancedFilterScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _speciesController;
  late String _selectedStatus;

  final _statusOptions = [
    {'value': '', 'label': 'Todos'},
    {'value': 'alive', 'label': 'Vivos (Alive)'},
    {'value': 'dead', 'label': 'Muertos (Dead)'},
    {'value': 'unknown', 'label': 'Desconocido (Unknown)'},
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _speciesController = TextEditingController(text: widget.initialSpecies);
    _selectedStatus = widget.initialStatus;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    super.dispose();
  }

  String? _validateTextField(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null; // Campo opcional si elige otro filtro

    // Regla 1: Longitud mínima de 2 caracteres
    if (trimmed.length < 2) {
      return 'Ingresa al menos 2 caracteres';
    }

    // Regla 2: Solo letras y espacios (sin números ni caracteres especiales)
    final validLetters = RegExp(r'^[a-zA-ZÀ-ÿ\s]+$');
    if (!validLetters.hasMatch(trimmed)) {
      return 'Solo se permiten letras y espacios';
    }

    return null;
  }

  void _applyFilters() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, {
        'name': _nameController.text.trim(),
        'status': _selectedStatus,
        'species': _speciesController.text.trim(),
      });
    }
  }

  void _clearFilters() {
    setState(() {
      _nameController.clear();
      _speciesController.clear();
      _selectedStatus = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filtro Avanzado'),
        actions: [
          TextButton(
            onPressed: _clearFilters,
            child: const Text('Limpiar'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Filtrar personajes por estado y atributos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedStatus,
                    decoration: InputDecoration(
                      labelText: 'Estado del personaje',
                      prefixIcon: const Icon(Icons.monitor_heart),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: _statusOptions.map((option) {
                      return DropdownMenuItem<String>(
                        value: option['value'],
                        child: Text(option['label']!),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedStatus = value ?? '';
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nombre (opcional)',
                      hintText: 'Ej. Rick, Morty, Summer',
                      prefixIcon: const Icon(Icons.person_search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: _validateTextField,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _speciesController,
                    decoration: InputDecoration(
                      labelText: 'Especie (opcional)',
                      hintText: 'Ej. Human, Alien, Robot',
                      prefixIcon: const Icon(Icons.pets),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: _validateTextField,
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _applyFilters,
                    icon: const Icon(Icons.filter_alt),
                    label: const Text('Aplicar Filtros'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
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