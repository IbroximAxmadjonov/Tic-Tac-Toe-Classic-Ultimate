import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tic_tac_toe/domain/entities/entities.dart';

class SessionEditorWidget extends StatefulWidget {
  const SessionEditorWidget({
    super.key,
    required this.session,
    required this.onDelete,
    required this.onSave,
  });

  final GameSessionEntity session;
  final VoidCallback onDelete;
  final ValueChanged<GameSessionEntity> onSave;

  @override
  State<SessionEditorWidget> createState() => _SessionEditorWidgetState();
}

class _SessionEditorWidgetState extends State<SessionEditorWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _sessionNameController;
  late final TextEditingController _playerXController;
  late final TextEditingController _playerOController;

  @override
  void initState() {
    super.initState();
    _sessionNameController = TextEditingController(
      text: widget.session.sessionName,
    );
    _playerXController = TextEditingController(text: widget.session.playerX);
    _playerOController = TextEditingController(text: widget.session.playerO);
  }

  @override
  void dispose() {
    _sessionNameController.dispose();
    _playerXController.dispose();
    _playerOController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value, String errorMessage) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage;
    }
    return null;
  }

  void _handleSave() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final updatedSession = GameSessionEntity(
      id: widget.session.id,
      sessionName: _sessionNameController.text.trim(),
      playerX: _playerXController.text.trim(),
      playerO: _playerOController.text.trim(),
      gameMode: widget.session.gameMode,
      result: widget.session.result,
      playedAt: widget.session.playedAt,
    );

    widget.onSave(updatedSession);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 400.w),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _sessionNameController,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  labelText: 'Название сессии',
                  hintText: 'Название сессии',
                ),
                validator: (value) =>
                    _validateRequired(value, 'Введите название сессии'),
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: _playerXController,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  labelText: 'Игрок X',
                  hintText: 'Игрок X',
                ),
                validator: (value) =>
                    _validateRequired(value, 'Введите имя игрока X'),
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: _playerOController,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  labelText: 'Игрок O',
                  hintText: 'Игрок O',
                ),
                validator: (value) =>
                    _validateRequired(value, 'Введите имя игрока O'),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: widget.onDelete,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.error,
                        foregroundColor: colorScheme.onError,
                      ),
                      child: const Text('Удалить'),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleSave,
                      child: const Text('Сохранить'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
