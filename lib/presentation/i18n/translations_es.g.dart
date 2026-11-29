///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsEs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$error$es error = _Translations$error$es._(_root);
}

// Path: error
class _Translations$error$es extends Translations$error$en {
	_Translations$error$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get insufficientBalance => 'Necesitas {need} monedas, solo tienes {have}.';
	@override String get rewardOnCooldown => 'En espera hasta {availableAt}.';
	@override String get taskAlreadyCompleted => 'Esta tarea ya fue completada.';
	@override String get habitAlreadyCompletedToday => 'Hábito ya completado hoy.';
	@override String get noFreezeCharges => 'No quedan congeladores de racha.';
	@override String get invalidBaseReward => 'La recompensa debe estar entre {min} y {max}.';
	@override String get invalidRewardCost => 'El costo de la recompensa debe ser mayor que cero.';
	@override String get unknown => 'Algo salió mal.';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'error.insufficientBalance' => 'Necesitas {need} monedas, solo tienes {have}.',
			'error.rewardOnCooldown' => 'En espera hasta {availableAt}.',
			'error.taskAlreadyCompleted' => 'Esta tarea ya fue completada.',
			'error.habitAlreadyCompletedToday' => 'Hábito ya completado hoy.',
			'error.noFreezeCharges' => 'No quedan congeladores de racha.',
			'error.invalidBaseReward' => 'La recompensa debe estar entre {min} y {max}.',
			'error.invalidRewardCost' => 'El costo de la recompensa debe ser mayor que cero.',
			'error.unknown' => 'Algo salió mal.',
			_ => null,
		};
	}
}
