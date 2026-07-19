import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/trip_timer_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

class TripTimerCard extends StatelessWidget {
  const TripTimerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<TripTimerProvider>();
    final d = timer.remaining;
    final hh = d.inHours.toString().padLeft(2, '0');
    final mm = (d.inMinutes % 60).toString().padLeft(2, '0');
    final ss = (d.inSeconds % 60).toString().padLeft(2, '0');

    return GestureDetector(
      onTap: () => _openEditor(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppRadii.card),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.timer_outlined, color: AppColors.orange),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    timer.isFinished ? 'Chegamos! 🎉' : '$hh:$mm:$ss restantes',
                    style: AppTextStyles.h3.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${timer.label} · toque para ajustar',
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                timer.isRunning ? timer.pause() : timer.start();
              },
              icon: Icon(
                timer.isRunning ? Icons.pause_circle_filled : Icons.play_circle_fill,
                color: AppColors.orange,
                size: 34,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openEditor(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _TripTimerEditor(),
    );
  }
}

class _TripTimerEditor extends StatefulWidget {
  const _TripTimerEditor();

  @override
  State<_TripTimerEditor> createState() => _TripTimerEditorState();
}

class _TripTimerEditorState extends State<_TripTimerEditor> {
  late int _hours;
  late int _minutes;
  late String _label;

  @override
  void initState() {
    super.initState();
    final timer = context.read<TripTimerProvider>();
    _hours = timer.durationSeconds ~/ 3600;
    _minutes = (timer.durationSeconds % 3600) ~/ 60;
    _label = timer.label;
  }

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<TripTimerProvider>();
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cronômetro da viagem', style: AppTextStyles.h2),
          const SizedBox(height: 16),
          Row(
            children: [
              for (final option in ['Ida', 'Volta'])
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(option),
                    selected: _label == option,
                    onSelected: (_) => setState(() => _label = option),
                    selectedColor: AppColors.orange,
                    labelStyle: TextStyle(
                      color: _label == option ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _NumberField(label: 'Horas', value: _hours, max: 23, onChanged: (v) => setState(() => _hours = v))),
              const SizedBox(width: 16),
              Expanded(child: _NumberField(label: 'Minutos', value: _minutes, max: 59, onChanged: (v) => setState(() => _minutes = v))),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    timer.reset();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Reiniciar'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    timer.setLabel(_label);
                    timer.setDuration(Duration(hours: _hours, minutes: _minutes));
                    timer.start();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Salvar e iniciar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.label,
    required this.value,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(AppRadii.cardSmall),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => onChanged(value <= 0 ? 0 : value - 1),
                icon: const Icon(Icons.remove),
              ),
              Text('$value', style: AppTextStyles.h3),
              IconButton(
                onPressed: () => onChanged(value >= max ? max : value + 1),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
