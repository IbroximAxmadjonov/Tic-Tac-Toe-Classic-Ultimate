///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'slang.g.dart';

// Path: <root>
class TranslationsEn with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override String get player => 'Player';
	@override String get start => 'Start';
	@override String get restart => 'Restart';
	@override late final _Translations$settings$en settings = _Translations$settings$en._(_root);
	@override late final _Translations$common$en common = _Translations$common$en._(_root);
	@override late final _Translations$app$en app = _Translations$app$en._(_root);
	@override late final _Translations$navigation$en navigation = _Translations$navigation$en._(_root);
	@override late final _Translations$game_modes$en game_modes = _Translations$game_modes$en._(_root);
	@override late final _Translations$setup$en setup = _Translations$setup$en._(_root);
	@override late final _Translations$game$en game = _Translations$game$en._(_root);
	@override late final _Translations$game_over$en game_over = _Translations$game_over$en._(_root);
	@override late final _Translations$history$en history = _Translations$history$en._(_root);
}

// Path: settings
class _Translations$settings$en implements Translations$settings$ru {
	_Translations$settings$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Settings';
	@override String get select_mode => 'Select mode';
	@override String get selected_size => 'Selected size';
	@override String get language => 'Language';
	@override late final _Translations$settings$theme$en theme = _Translations$settings$theme$en._(_root);
	@override late final _Translations$settings$audio$en audio = _Translations$settings$audio$en._(_root);
	@override late final _Translations$settings$about$en about = _Translations$settings$about$en._(_root);
}

// Path: common
class _Translations$common$en implements Translations$common$ru {
	_Translations$common$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get yes => 'Yes';
	@override String get no => 'No';
}

// Path: app
class _Translations$app$en implements Translations$app$ru {
	_Translations$app$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tic Tac Toe';
	@override String get subtitle => 'Classic & Ultimate';
	@override String get full_title => 'Tic Tac Toe: Classic & Ultimate';
}

// Path: navigation
class _Translations$navigation$en implements Translations$navigation$ru {
	_Translations$navigation$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get grid => 'Grid';
	@override String get history => 'History';
	@override String get settings => 'Settings';
}

// Path: game_modes
class _Translations$game_modes$en implements Translations$game_modes$ru {
	_Translations$game_modes$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get classic => 'Classic';
	@override String get ultimate => 'Ultimate';
	@override String get expanded => 'Expanded';
	@override String get three_in_a_row => 'Three in a row';
}

// Path: setup
class _Translations$setup$en implements Translations$setup$ru {
	_Translations$setup$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get mode => 'Mode';
	@override String get save_game => 'Save Game';
	@override String get players => 'Players';
	@override String get player_x => 'Player X';
	@override String get player_o => 'Player O';
	@override String get player_1_x => 'Player 1 (X)';
	@override String get player_2_o => 'Player 2 (O)';
	@override String get player_name_hint => 'Player name';
	@override String get clear_player => 'Clear player';
	@override String get select_both_players => 'Select both players before starting the game.';
}

// Path: game
class _Translations$game$en implements Translations$game$ru {
	_Translations$game$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get status => 'Game Status';
	@override String get current_turn => 'Turn';
	@override String get moves => 'Moves';
	@override String get board => 'Game Board';
	@override String get restart_game => 'Restart Game';
	@override String get reset_to_menu => 'Reset to Menu';
}

// Path: game_over
class _Translations$game_over$en implements Translations$game_over$ru {
	_Translations$game_over$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String winner({required Object player}) => '${player} won!';
	@override String get draw => 'Draw!';
	@override String moves_count({required Object count}) => 'Moves: ${count}';
}

// Path: history
class _Translations$history$en implements Translations$history$ru {
	_Translations$history$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'History Page';
	@override String get result => 'Result';
	@override String get draw => 'Draw';
}

// Path: settings.theme
class _Translations$settings$theme$en implements Translations$settings$theme$ru {
	_Translations$settings$theme$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Theme';
	@override String get system => 'Auto';
	@override String get light => 'Light';
	@override String get dark => 'Dark';
}

// Path: settings.audio
class _Translations$settings$audio$en implements Translations$settings$audio$ru {
	_Translations$settings$audio$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sound & Haptics';
	@override late final _Translations$settings$audio$sound$en sound = _Translations$settings$audio$sound$en._(_root);
	@override late final _Translations$settings$audio$vibration$en vibration = _Translations$settings$audio$vibration$en._(_root);
}

// Path: settings.about
class _Translations$settings$about$en implements Translations$settings$about$ru {
	_Translations$settings$about$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'About';
	@override String get version => 'Version 1.0.0';
}

// Path: settings.audio.sound
class _Translations$settings$audio$sound$en implements Translations$settings$audio$sound$ru {
	_Translations$settings$audio$sound$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sound Effects';
	@override String get subtitle => 'Move and victory sounds';
}

// Path: settings.audio.vibration
class _Translations$settings$audio$vibration$en implements Translations$settings$audio$vibration$ru {
	_Translations$settings$audio$vibration$en._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibration';
	@override String get subtitle => 'Haptic feedback on tap';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'player' => 'Player',
			'start' => 'Start',
			'restart' => 'Restart',
			'settings.title' => 'Settings',
			'settings.select_mode' => 'Select mode',
			'settings.selected_size' => 'Selected size',
			'settings.language' => 'Language',
			'settings.theme.title' => 'Theme',
			'settings.theme.system' => 'Auto',
			'settings.theme.light' => 'Light',
			'settings.theme.dark' => 'Dark',
			'settings.audio.title' => 'Sound & Haptics',
			'settings.audio.sound.title' => 'Sound Effects',
			'settings.audio.sound.subtitle' => 'Move and victory sounds',
			'settings.audio.vibration.title' => 'Vibration',
			'settings.audio.vibration.subtitle' => 'Haptic feedback on tap',
			'settings.about.title' => 'About',
			'settings.about.version' => 'Version 1.0.0',
			'common.yes' => 'Yes',
			'common.no' => 'No',
			'app.title' => 'Tic Tac Toe',
			'app.subtitle' => 'Classic & Ultimate',
			'app.full_title' => 'Tic Tac Toe: Classic & Ultimate',
			'navigation.grid' => 'Grid',
			'navigation.history' => 'History',
			'navigation.settings' => 'Settings',
			'game_modes.classic' => 'Classic',
			'game_modes.ultimate' => 'Ultimate',
			'game_modes.expanded' => 'Expanded',
			'game_modes.three_in_a_row' => 'Three in a row',
			'setup.mode' => 'Mode',
			'setup.save_game' => 'Save Game',
			'setup.players' => 'Players',
			'setup.player_x' => 'Player X',
			'setup.player_o' => 'Player O',
			'setup.player_1_x' => 'Player 1 (X)',
			'setup.player_2_o' => 'Player 2 (O)',
			'setup.player_name_hint' => 'Player name',
			'setup.clear_player' => 'Clear player',
			'setup.select_both_players' => 'Select both players before starting the game.',
			'game.status' => 'Game Status',
			'game.current_turn' => 'Turn',
			'game.moves' => 'Moves',
			'game.board' => 'Game Board',
			'game.restart_game' => 'Restart Game',
			'game.reset_to_menu' => 'Reset to Menu',
			'game_over.winner' => ({required Object player}) => '${player} won!',
			'game_over.draw' => 'Draw!',
			'game_over.moves_count' => ({required Object count}) => 'Moves: ${count}',
			'history.title' => 'History Page',
			'history.result' => 'Result',
			'history.draw' => 'Draw',
			_ => null,
		};
	}
}
