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
class TranslationsUz with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsUz({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.uz,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <uz>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsUz _root = this; // ignore: unused_field

	@override 
	TranslationsUz $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUz(meta: meta ?? this.$meta);

	// Translations
	@override String get player => 'O\'yinchi';
	@override String get start => 'Boshlash';
	@override String get restart => 'Qayta boshlash';
	@override late final _Translations$settings$uz settings = _Translations$settings$uz._(_root);
	@override late final _Translations$common$uz common = _Translations$common$uz._(_root);
	@override late final _Translations$app$uz app = _Translations$app$uz._(_root);
	@override late final _Translations$navigation$uz navigation = _Translations$navigation$uz._(_root);
	@override late final _Translations$game_modes$uz game_modes = _Translations$game_modes$uz._(_root);
	@override late final _Translations$setup$uz setup = _Translations$setup$uz._(_root);
	@override late final _Translations$game$uz game = _Translations$game$uz._(_root);
	@override late final _Translations$game_over$uz game_over = _Translations$game_over$uz._(_root);
	@override late final _Translations$history$uz history = _Translations$history$uz._(_root);
}

// Path: settings
class _Translations$settings$uz implements Translations$settings$ru {
	_Translations$settings$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sozlamalar';
	@override String get select_mode => 'Rejimni tanlang';
	@override String get selected_size => 'Tanlangan o\'lcham';
	@override String get language => 'Til';
	@override late final _Translations$settings$theme$uz theme = _Translations$settings$theme$uz._(_root);
	@override late final _Translations$settings$audio$uz audio = _Translations$settings$audio$uz._(_root);
	@override late final _Translations$settings$about$uz about = _Translations$settings$about$uz._(_root);
}

// Path: common
class _Translations$common$uz implements Translations$common$ru {
	_Translations$common$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get yes => 'Ha';
	@override String get no => 'Yo\'q';
}

// Path: app
class _Translations$app$uz implements Translations$app$ru {
	_Translations$app$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'X va O';
	@override String get subtitle => 'Klassik va Ultimate';
	@override String get full_title => 'X va O: Klassik va Ultimate';
}

// Path: navigation
class _Translations$navigation$uz implements Translations$navigation$ru {
	_Translations$navigation$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get grid => 'Maydon';
	@override String get history => 'Tarix';
	@override String get settings => 'Sozlamalar';
}

// Path: game_modes
class _Translations$game_modes$uz implements Translations$game_modes$ru {
	_Translations$game_modes$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get classic => 'Klassik';
	@override String get ultimate => 'Ultimate';
	@override String get expanded => 'Kengaytirilgan';
	@override String get three_in_a_row => 'Uchta bir qatorda';
}

// Path: setup
class _Translations$setup$uz implements Translations$setup$ru {
	_Translations$setup$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get mode => 'Rejim';
	@override String get save_game => 'O\'yinni saqlash';
	@override String get players => 'O\'yinchilar';
	@override String get player_x => 'O\'yinchi X';
	@override String get player_o => 'O\'yinchi O';
	@override String get player_1_x => '1-o\'yinchi (X)';
	@override String get player_2_o => '2-o\'yinchi (O)';
	@override String get player_name_hint => 'O\'yinchi ismi';
	@override String get clear_player => 'O\'yinchini tozalash';
	@override String get select_both_players => 'O\'yinni boshlashdan oldin ikkala o\'yinchini ham tanlang.';
}

// Path: game
class _Translations$game$uz implements Translations$game$ru {
	_Translations$game$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get status => 'O\'yin holati';
	@override String get current_turn => 'Navbat';
	@override String get moves => 'Yurishlar';
	@override String get board => 'O\'yin maydoni';
	@override String get restart_game => 'O\'yinni qayta boshlash';
	@override String get reset_to_menu => 'Menyuga qaytish';
}

// Path: game_over
class _Translations$game_over$uz implements Translations$game_over$ru {
	_Translations$game_over$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String winner({required Object player}) => '${player} g\'alaba qozondi!';
	@override String get draw => 'Durang!';
	@override String moves_count({required Object count}) => 'Yurishlar: ${count}';
}

// Path: history
class _Translations$history$uz implements Translations$history$ru {
	_Translations$history$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'O\'yinlar tarixi';
	@override String get result => 'Natija';
	@override String get draw => 'Durang';
}

// Path: settings.theme
class _Translations$settings$theme$uz implements Translations$settings$theme$ru {
	_Translations$settings$theme$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mavzu';
	@override String get system => 'Avto';
	@override String get light => 'Yorug\'';
	@override String get dark => 'Qorong\'i';
}

// Path: settings.audio
class _Translations$settings$audio$uz implements Translations$settings$audio$ru {
	_Translations$settings$audio$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ovoz va tebranish';
	@override late final _Translations$settings$audio$sound$uz sound = _Translations$settings$audio$sound$uz._(_root);
	@override late final _Translations$settings$audio$vibration$uz vibration = _Translations$settings$audio$vibration$uz._(_root);
}

// Path: settings.about
class _Translations$settings$about$uz implements Translations$settings$about$ru {
	_Translations$settings$about$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'O\'yin haqida';
	@override String get version => 'Versiya 1.0.0';
}

// Path: settings.audio.sound
class _Translations$settings$audio$sound$uz implements Translations$settings$audio$sound$ru {
	_Translations$settings$audio$sound$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ovoz effektlari';
	@override String get subtitle => 'Yurish va g\'alaba tovushlari';
}

// Path: settings.audio.vibration
class _Translations$settings$audio$vibration$uz implements Translations$settings$audio$vibration$ru {
	_Translations$settings$audio$vibration$uz._(this._root);

	final TranslationsUz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tebranish';
	@override String get subtitle => 'Bosganda tebranish signali';
}

/// The flat map containing all translations for locale <uz>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsUz {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'player' => 'O\'yinchi',
			'start' => 'Boshlash',
			'restart' => 'Qayta boshlash',
			'settings.title' => 'Sozlamalar',
			'settings.select_mode' => 'Rejimni tanlang',
			'settings.selected_size' => 'Tanlangan o\'lcham',
			'settings.language' => 'Til',
			'settings.theme.title' => 'Mavzu',
			'settings.theme.system' => 'Avto',
			'settings.theme.light' => 'Yorug\'',
			'settings.theme.dark' => 'Qorong\'i',
			'settings.audio.title' => 'Ovoz va tebranish',
			'settings.audio.sound.title' => 'Ovoz effektlari',
			'settings.audio.sound.subtitle' => 'Yurish va g\'alaba tovushlari',
			'settings.audio.vibration.title' => 'Tebranish',
			'settings.audio.vibration.subtitle' => 'Bosganda tebranish signali',
			'settings.about.title' => 'O\'yin haqida',
			'settings.about.version' => 'Versiya 1.0.0',
			'common.yes' => 'Ha',
			'common.no' => 'Yo\'q',
			'app.title' => 'X va O',
			'app.subtitle' => 'Klassik va Ultimate',
			'app.full_title' => 'X va O: Klassik va Ultimate',
			'navigation.grid' => 'Maydon',
			'navigation.history' => 'Tarix',
			'navigation.settings' => 'Sozlamalar',
			'game_modes.classic' => 'Klassik',
			'game_modes.ultimate' => 'Ultimate',
			'game_modes.expanded' => 'Kengaytirilgan',
			'game_modes.three_in_a_row' => 'Uchta bir qatorda',
			'setup.mode' => 'Rejim',
			'setup.save_game' => 'O\'yinni saqlash',
			'setup.players' => 'O\'yinchilar',
			'setup.player_x' => 'O\'yinchi X',
			'setup.player_o' => 'O\'yinchi O',
			'setup.player_1_x' => '1-o\'yinchi (X)',
			'setup.player_2_o' => '2-o\'yinchi (O)',
			'setup.player_name_hint' => 'O\'yinchi ismi',
			'setup.clear_player' => 'O\'yinchini tozalash',
			'setup.select_both_players' => 'O\'yinni boshlashdan oldin ikkala o\'yinchini ham tanlang.',
			'game.status' => 'O\'yin holati',
			'game.current_turn' => 'Navbat',
			'game.moves' => 'Yurishlar',
			'game.board' => 'O\'yin maydoni',
			'game.restart_game' => 'O\'yinni qayta boshlash',
			'game.reset_to_menu' => 'Menyuga qaytish',
			'game_over.winner' => ({required Object player}) => '${player} g\'alaba qozondi!',
			'game_over.draw' => 'Durang!',
			'game_over.moves_count' => ({required Object count}) => 'Yurishlar: ${count}',
			'history.title' => 'O\'yinlar tarixi',
			'history.result' => 'Natija',
			'history.draw' => 'Durang',
			_ => null,
		};
	}
}
