///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'slang.g.dart';

// Path: <root>
typedef TranslationsRu = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// ru: 'Игрок'
	String get player => 'Игрок';

	/// ru: 'Начать'
	String get start => 'Начать';

	/// ru: 'Заново'
	String get restart => 'Заново';

	late final Translations$settings$ru settings = Translations$settings$ru._(_root);
	late final Translations$common$ru common = Translations$common$ru._(_root);
	late final Translations$app$ru app = Translations$app$ru._(_root);
	late final Translations$navigation$ru navigation = Translations$navigation$ru._(_root);
	late final Translations$game_modes$ru game_modes = Translations$game_modes$ru._(_root);
	late final Translations$setup$ru setup = Translations$setup$ru._(_root);
	late final Translations$game$ru game = Translations$game$ru._(_root);
	late final Translations$game_over$ru game_over = Translations$game_over$ru._(_root);
	late final Translations$history$ru history = Translations$history$ru._(_root);
}

// Path: settings
class Translations$settings$ru {
	Translations$settings$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Найстройки'
	String get title => 'Найстройки';

	/// ru: 'Выберите режима'
	String get select_mode => 'Выберите режима';

	/// ru: 'Выбранный размер'
	String get selected_size => 'Выбранный размер';

	/// ru: 'Язык'
	String get language => 'Язык';

	late final Translations$settings$theme$ru theme = Translations$settings$theme$ru._(_root);
	late final Translations$settings$audio$ru audio = Translations$settings$audio$ru._(_root);
	late final Translations$settings$about$ru about = Translations$settings$about$ru._(_root);
}

// Path: common
class Translations$common$ru {
	Translations$common$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Да'
	String get yes => 'Да';

	/// ru: 'Нет'
	String get no => 'Нет';
}

// Path: app
class Translations$app$ru {
	Translations$app$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Крестики-нолики'
	String get title => 'Крестики-нолики';

	/// ru: 'Классика и Ультимейт'
	String get subtitle => 'Классика и Ультимейт';

	/// ru: 'Крестики-нолики: Классика и Ультимейт'
	String get full_title => 'Крестики-нолики: Классика и Ультимейт';
}

// Path: navigation
class Translations$navigation$ru {
	Translations$navigation$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Поле'
	String get grid => 'Поле';

	/// ru: 'История'
	String get history => 'История';

	/// ru: 'Настройки'
	String get settings => 'Настройки';
}

// Path: game_modes
class Translations$game_modes$ru {
	Translations$game_modes$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Классический'
	String get classic => 'Классический';

	/// ru: 'Ультимейт'
	String get ultimate => 'Ультимейт';

	/// ru: 'Расширенный'
	String get expanded => 'Расширенный';

	/// ru: 'Три в ряд'
	String get three_in_a_row => 'Три в ряд';
}

// Path: setup
class Translations$setup$ru {
	Translations$setup$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Режим'
	String get mode => 'Режим';

	/// ru: 'Сохранить игру'
	String get save_game => 'Сохранить игру';

	/// ru: 'Игроки'
	String get players => 'Игроки';

	/// ru: 'Игрок X'
	String get player_x => 'Игрок X';

	/// ru: 'Игрок O'
	String get player_o => 'Игрок O';

	/// ru: 'Игрок 1 (X)'
	String get player_1_x => 'Игрок 1 (X)';

	/// ru: 'Игрок 2 (O)'
	String get player_2_o => 'Игрок 2 (O)';

	/// ru: 'Имя игрока'
	String get player_name_hint => 'Имя игрока';

	/// ru: 'Очистить игрока'
	String get clear_player => 'Очистить игрока';

	/// ru: 'Выберите обоих игроков перед началом игры.'
	String get select_both_players => 'Выберите обоих игроков перед началом игры.';
}

// Path: game
class Translations$game$ru {
	Translations$game$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Статус игры'
	String get status => 'Статус игры';

	/// ru: 'Ходит'
	String get current_turn => 'Ходит';

	/// ru: 'Ходов'
	String get moves => 'Ходов';

	/// ru: 'Игровое поле'
	String get board => 'Игровое поле';

	/// ru: 'Начать заново'
	String get restart_game => 'Начать заново';

	/// ru: 'Выйти в меню'
	String get reset_to_menu => 'Выйти в меню';
}

// Path: game_over
class Translations$game_over$ru {
	Translations$game_over$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Победил $player'
	String winner({required Object player}) => 'Победил ${player}';

	/// ru: 'Ничья!'
	String get draw => 'Ничья!';

	/// ru: 'Ходов: $count'
	String moves_count({required Object count}) => 'Ходов: ${count}';
}

// Path: history
class Translations$history$ru {
	Translations$history$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'История игр'
	String get title => 'История игр';

	/// ru: 'Результат'
	String get result => 'Результат';

	/// ru: 'Ничья'
	String get draw => 'Ничья';
}

// Path: settings.theme
class Translations$settings$theme$ru {
	Translations$settings$theme$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Тема оформления'
	String get title => 'Тема оформления';

	/// ru: 'Авто'
	String get system => 'Авто';

	/// ru: 'Светлая'
	String get light => 'Светлая';

	/// ru: 'Тёмная'
	String get dark => 'Тёмная';
}

// Path: settings.audio
class Translations$settings$audio$ru {
	Translations$settings$audio$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Звук и вибрация'
	String get title => 'Звук и вибрация';

	late final Translations$settings$audio$sound$ru sound = Translations$settings$audio$sound$ru._(_root);
	late final Translations$settings$audio$vibration$ru vibration = Translations$settings$audio$vibration$ru._(_root);
}

// Path: settings.about
class Translations$settings$about$ru {
	Translations$settings$about$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Об игре'
	String get title => 'Об игре';

	/// ru: 'Версия 1.0.0'
	String get version => 'Версия 1.0.0';
}

// Path: settings.audio.sound
class Translations$settings$audio$sound$ru {
	Translations$settings$audio$sound$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Звуковые эффекты'
	String get title => 'Звуковые эффекты';

	/// ru: 'Звуки ходов и победы'
	String get subtitle => 'Звуки ходов и победы';
}

// Path: settings.audio.vibration
class Translations$settings$audio$vibration$ru {
	Translations$settings$audio$vibration$ru._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Вибрация'
	String get title => 'Вибрация';

	/// ru: 'Тактильный отклик при нажатиях'
	String get subtitle => 'Тактильный отклик при нажатиях';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'player' => 'Игрок',
			'start' => 'Начать',
			'restart' => 'Заново',
			'settings.title' => 'Найстройки',
			'settings.select_mode' => 'Выберите режима',
			'settings.selected_size' => 'Выбранный размер',
			'settings.language' => 'Язык',
			'settings.theme.title' => 'Тема оформления',
			'settings.theme.system' => 'Авто',
			'settings.theme.light' => 'Светлая',
			'settings.theme.dark' => 'Тёмная',
			'settings.audio.title' => 'Звук и вибрация',
			'settings.audio.sound.title' => 'Звуковые эффекты',
			'settings.audio.sound.subtitle' => 'Звуки ходов и победы',
			'settings.audio.vibration.title' => 'Вибрация',
			'settings.audio.vibration.subtitle' => 'Тактильный отклик при нажатиях',
			'settings.about.title' => 'Об игре',
			'settings.about.version' => 'Версия 1.0.0',
			'common.yes' => 'Да',
			'common.no' => 'Нет',
			'app.title' => 'Крестики-нолики',
			'app.subtitle' => 'Классика и Ультимейт',
			'app.full_title' => 'Крестики-нолики: Классика и Ультимейт',
			'navigation.grid' => 'Поле',
			'navigation.history' => 'История',
			'navigation.settings' => 'Настройки',
			'game_modes.classic' => 'Классический',
			'game_modes.ultimate' => 'Ультимейт',
			'game_modes.expanded' => 'Расширенный',
			'game_modes.three_in_a_row' => 'Три в ряд',
			'setup.mode' => 'Режим',
			'setup.save_game' => 'Сохранить игру',
			'setup.players' => 'Игроки',
			'setup.player_x' => 'Игрок X',
			'setup.player_o' => 'Игрок O',
			'setup.player_1_x' => 'Игрок 1 (X)',
			'setup.player_2_o' => 'Игрок 2 (O)',
			'setup.player_name_hint' => 'Имя игрока',
			'setup.clear_player' => 'Очистить игрока',
			'setup.select_both_players' => 'Выберите обоих игроков перед началом игры.',
			'game.status' => 'Статус игры',
			'game.current_turn' => 'Ходит',
			'game.moves' => 'Ходов',
			'game.board' => 'Игровое поле',
			'game.restart_game' => 'Начать заново',
			'game.reset_to_menu' => 'Выйти в меню',
			'game_over.winner' => ({required Object player}) => 'Победил ${player}',
			'game_over.draw' => 'Ничья!',
			'game_over.moves_count' => ({required Object count}) => 'Ходов: ${count}',
			'history.title' => 'История игр',
			'history.result' => 'Результат',
			'history.draw' => 'Ничья',
			_ => null,
		};
	}
}
