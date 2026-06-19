import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/shift_cubit.dart';
import '../cubits/places/places_cubit.dart';
import '../models/shift_settings.dart';


class ShiftSettingsPage extends StatefulWidget {
  const ShiftSettingsPage({super.key});

  @override
  State<ShiftSettingsPage> createState() => _ShiftSettingsPageState();
}

class _ShiftSettingsPageState extends State<ShiftSettingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ShiftCubit>().loadShifts();
    context.read<PlacesCubit>().loadPlaces();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الشفتات'),
      ),
      body: BlocBuilder<ShiftCubit, ShiftState>(
        builder: (context, state) {
          if (state.isLoading) return const Center(child: CircularProgressIndicator());
          
          if (state.shifts.isEmpty) {
            return const Center(
              child: Text(
                'لم تقم بإضافة أي شفتات بعد.\nاضغط على + لإضافة شفت جديد.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.shifts.length,
            itemBuilder: (context, index) {
              final shift = state.shifts[index];
              return _buildShiftCard(shift);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditShiftDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildShiftCard(ShiftSettings shift) {
    return BlocBuilder<PlacesCubit, PlacesState>(
      builder: (context, placesState) {
        final place = placesState.places.where((p) => p.uuid == shift.placeId).firstOrNull;
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: place != null ? Color(place.colorValue) : Colors.grey,
              child: const Icon(Icons.access_time, color: Colors.white),
            ),
            title: Text('${shift.title} (${place?.name ?? 'مكان محذوف'})', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('طريقة الحساب: ${_getMethodName(shift.calculationMethod)}\nأيام العمل: ${_getDaysNames(shift.scheduledDays)}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _showAddEditShiftDialog(shift: shift)),
                IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _confirmDelete(shift)),
              ],
            ),
          ),
        );
      }
    );
  }

  String _getMethodName(CalculationMethod method) {
    switch (method) {
      case CalculationMethod.fixed: return 'مبلغ ثابت';
      case CalculationMethod.perHour: return 'بالساعة';
      case CalculationMethod.perCase: return 'بالحالة';
    }
  }

  String _getDaysNames(List<int> days) {
    if (days.isEmpty) return 'غير محدد';
    final names = ['إ', 'ث', 'أ', 'خ', 'ج', 'س', 'ح']; // 1=Mon, 7=Sun
    return days.map((d) {
      if(d >= 1 && d <= 7) return names[d - 1];
      return '';
    }).join('، ');
  }

  void _showAddEditShiftDialog({ShiftSettings? shift}) {
    final titleController = TextEditingController(text: shift?.title ?? '');
    final baseRateController = TextEditingController(text: shift?.baseRate.toString() ?? '0');
    final ratePerCaseController = TextEditingController(text: shift?.ratePerCase.toString() ?? '0');
    final defaultHoursController = TextEditingController(text: shift?.defaultHours.toString() ?? '8.0');
    
    String? selectedPlaceId = shift?.placeId;
    CalculationMethod selectedMethod = shift?.calculationMethod ?? CalculationMethod.perHour;
    List<int> selectedDays = List.from(shift?.scheduledDays ?? []);

    final placesCubit = context.read<PlacesCubit>();
    if (placesCubit.state.places.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يجب إضافة مكان واحد على الأقل أولاً')));
      return;
    }
    
    if (selectedPlaceId == null) {
      selectedPlaceId = placesCubit.state.places.first.uuid;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(shift == null ? 'إضافة شفت جديد' : 'تعديل الشفت'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedPlaceId,
                      decoration: const InputDecoration(labelText: 'المكان'),
                      items: placesCubit.state.places.map((p) {
                        return DropdownMenuItem(value: p.uuid, child: Text(p.name));
                      }).toList(),
                      onChanged: (val) => setState(() => selectedPlaceId = val),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'اسم الشفت (مثال: شفت صباحي)'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<CalculationMethod>(
                      value: selectedMethod,
                      decoration: const InputDecoration(labelText: 'طريقة الحساب'),
                      items: CalculationMethod.values.map((m) {
                        return DropdownMenuItem(value: m, child: Text(_getMethodName(m)));
                      }).toList(),
                      onChanged: (val) => setState(() => selectedMethod = val!),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: baseRateController,
                      decoration: InputDecoration(labelText: selectedMethod == CalculationMethod.fixed ? 'قيمة الشفت' : (selectedMethod == CalculationMethod.perHour ? 'أجر الساعة' : 'أجر ثابت إضافي')),
                      keyboardType: TextInputType.number,
                    ),
                    if (selectedMethod == CalculationMethod.perCase) ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: ratePerCaseController,
                        decoration: const InputDecoration(labelText: 'سعر الحالة الواحدة'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextField(
                      controller: defaultHoursController,
                      decoration: const InputDecoration(labelText: 'ساعات العمل الافتراضية'),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    const Text('أيام العمل المجدولة:'),
                    Wrap(
                      spacing: 4,
                      children: List.generate(7, (index) {
                        final dayValue = index + 1; // 1 = Monday, 7 = Sunday
                        final isSelected = selectedDays.contains(dayValue);
                        return FilterChip(
                          label: Text(['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'][index]),
                          selected: isSelected,
                          onSelected: (val) {
                            setState(() {
                              if (val) selectedDays.add(dayValue);
                              else selectedDays.remove(dayValue);
                            });
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
                ElevatedButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    if (title.isEmpty || selectedPlaceId == null) return;

                    final baseRate = double.tryParse(baseRateController.text) ?? 0;
                    final ratePerCase = double.tryParse(ratePerCaseController.text) ?? 0;
                    final defaultHours = double.tryParse(defaultHoursController.text) ?? 8;

                    if (shift == null) {
                      context.read<ShiftCubit>().addShift(
                        placeId: selectedPlaceId!,
                        title: title,
                        baseRate: baseRate,
                        ratePerCase: ratePerCase,
                        calculationMethod: selectedMethod,
                        scheduledDays: selectedDays,
                        defaultHours: defaultHours,
                      );
                    } else {
                      shift.placeId = selectedPlaceId!;
                      shift.title = title;
                      shift.baseRate = baseRate;
                      shift.ratePerCase = ratePerCase;
                      shift.calculationMethod = selectedMethod;
                      shift.scheduledDays = selectedDays;
                      shift.defaultHours = defaultHours;
                      context.read<ShiftCubit>().updateShift(shift);
                    }
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('حفظ'),
                ),
              ],
            );
          }
        );
      },
    );
  }

  void _confirmDelete(ShiftSettings shift) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الشفت'),
        content: Text('هل أنت متأكد من حذف ${shift.title}؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<ShiftCubit>().deleteShift(shift.uuid);
              Navigator.pop(ctx);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
