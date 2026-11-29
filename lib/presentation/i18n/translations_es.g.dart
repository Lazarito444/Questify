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
class TranslationsEs with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$error$es error = _Translations$error$es._(_root);
	@override late final _Translations$nav$es nav = _Translations$nav$es._(_root);
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$header$es header = _Translations$header$es._(_root);
	@override late final _Translations$quests$es quests = _Translations$quests$es._(_root);
	@override late final _Translations$rewards$es rewards = _Translations$rewards$es._(_root);
	@override late final _Translations$calendar$es calendar = _Translations$calendar$es._(_root);
	@override late final _Translations$ledger$es ledger = _Translations$ledger$es._(_root);
}

// Path: error
class _Translations$error$es implements Translations$error$en {
	_Translations$error$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String insufficientBalance({required Object need, required Object have}) => 'Necesitas ${need} monedas, solo tienes ${have}.';
	@override String rewardOnCooldown({required Object availableAt}) => 'En espera hasta ${availableAt}.';
	@override String get taskAlreadyCompleted => 'Esta tarea ya fue completada.';
	@override String get habitAlreadyCompletedToday => 'Hábito ya completado hoy.';
	@override String get noFreezeCharges => 'No quedan congeladores de racha.';
	@override String invalidBaseReward({required Object min, required Object max}) => 'La recompensa debe estar entre ${min} y ${max}.';
	@override String get invalidRewardCost => 'El costo de la recompensa debe ser mayor que cero.';
	@override String get unknown => 'Algo salió mal.';
}

// Path: nav
class _Translations$nav$es implements Translations$nav$en {
	_Translations$nav$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get quests => 'Misiones';
	@override String get rewards => 'Recompensas';
	@override String get calendar => 'Calendario';
	@override String get ledger => 'Registro';
}

// Path: common
class _Translations$common$es implements Translations$common$en {
	_Translations$common$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Cancelar';
	@override String get save => 'Guardar';
	@override String get delete => 'Eliminar';
	@override String get edit => 'Editar';
	@override String get close => 'Cerrar';
	@override String get retry => 'Reintentar';
	@override String get loadMore => 'Cargar más';
	@override String get all => 'Todas';
	@override String get coins => 'monedas';
	@override String get none => 'Ninguna';
}

// Path: header
class _Translations$header$es implements Translations$header$en {
	_Translations$header$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get balance => 'SALDO DE MONEDAS';
	@override String get freezes => 'CONGELADORES';
	@override String get lastSevenDays => 'ÚLTIMOS 7 DÍAS';
}

// Path: quests
class _Translations$quests$es implements Translations$quests$en {
	_Translations$quests$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get eyebrow => 'REGISTRO DE CAMPO';
	@override String get title => 'Ruta de hoy';
	@override String get subtitle => 'Registra una completación para ganar monedas.';
	@override String get emptyTitle => 'Aún no hay misiones en la ruta';
	@override String get emptyBody => 'Agrega tu primera misión para iniciar el registro.';
	@override String get add => 'Agregar misión';
	@override String get newQuest => 'Nueva misión';
	@override String get editQuest => 'Editar misión';
	@override String get titleLabel => 'Título de la misión';
	@override String get typeLabel => 'Tipo de misión';
	@override String get rewardLabel => 'Recompensa base';
	@override String get rewardHint => 'Entre 1 y 100 monedas';
	@override String get habit => 'Hábito diario';
	@override String get oneTime => 'Misión única';
	@override String get titleRequired => 'Ponle un título a la misión.';
	@override String get deleteConfirm => '¿Eliminar esta misión? Su historial permanece en el registro.';
	@override String streak({required Object n}) => 'Racha de ${n} días';
	@override String best({required Object n}) => 'Mejor ${n}';
	@override String get logged => 'REGISTRADA';
	@override String get complete => 'Registrar completación';
	@override String earn({required Object n}) => '+${n}';
	@override String get filterAll => 'Todas';
	@override String get filterHabits => 'Hábitos';
	@override String get filterOneTime => 'Únicas';
}

// Path: rewards
class _Translations$rewards$es implements Translations$rewards$en {
	_Translations$rewards$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get eyebrow => 'INTERCAMBIO';
	@override String get title => 'Recompensas';
	@override String get subtitle => 'Gasta monedas en cosas que elegiste a propósito.';
	@override String get emptyTitle => 'Aún no hay recompensas';
	@override String get emptyBody => 'Agrega una recompensa que valga la pena alcanzar.';
	@override String get add => 'Agregar recompensa';
	@override String get newReward => 'Nueva recompensa';
	@override String get titleLabel => 'Nombre de la recompensa';
	@override String get costLabel => 'Costo en monedas';
	@override String get costHint => 'Mayor que cero';
	@override String get cooldownLabel => 'Espera';
	@override String get cooldownHint => 'Opcional, en horas';
	@override String get noCooldown => 'Sin espera';
	@override String get titleRequired => 'Ponle un nombre a la recompensa.';
	@override String get deleteConfirm => '¿Eliminar esta recompensa? Las compras anteriores siguen en el registro.';
	@override String get buy => 'Canjear';
	@override String cost({required Object n}) => '${n} monedas';
	@override String readyAt({required Object date}) => 'Lista el ${date}';
	@override String needMore({required Object n}) => 'Faltan ${n} monedas';
}

// Path: calendar
class _Translations$calendar$es implements Translations$calendar$en {
	_Translations$calendar$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get eyebrow => 'REGISTRO';
	@override String get title => 'Calendario de completaciones';
	@override String get subtitle => 'Cada día marcado es un día en que apareciste.';
	@override String get emptyDay => 'No hay completaciones registradas este día.';
	@override String get legendActive => 'Completado';
	@override String get legendToday => 'Hoy';
	@override String monthYear({required Object month, required Object year}) => '${month} ${year}';
	@override String completions({required Object n}) => '${n} completadas';
}

// Path: ledger
class _Translations$ledger$es implements Translations$ledger$en {
	_Translations$ledger$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get eyebrow => 'AUDITORÍA';
	@override String get title => 'Registro de monedas';
	@override String get subtitle => 'Cada moneda tiene un rastro documentado.';
	@override String get earned => 'Ganado';
	@override String get spent => 'Gastado';
	@override String get freeze => 'Congelador de racha';
	@override String get filterAll => 'Todo';
	@override String get filterEarned => 'Ganado';
	@override String get filterSpent => 'Gastado';
	@override String get filterFreeze => 'Congeladores';
	@override String get emptyTitle => 'Aún no hay entradas';
	@override String get emptyBody => 'Completa una misión para crear la primera entrada.';
	@override String get balance => 'Saldo';
	@override String get loadMore => 'Cargar más entradas';
	@override String multiplier({required Object m}) => 'x${m}';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'error.insufficientBalance' => ({required Object need, required Object have}) => 'Necesitas ${need} monedas, solo tienes ${have}.',
			'error.rewardOnCooldown' => ({required Object availableAt}) => 'En espera hasta ${availableAt}.',
			'error.taskAlreadyCompleted' => 'Esta tarea ya fue completada.',
			'error.habitAlreadyCompletedToday' => 'Hábito ya completado hoy.',
			'error.noFreezeCharges' => 'No quedan congeladores de racha.',
			'error.invalidBaseReward' => ({required Object min, required Object max}) => 'La recompensa debe estar entre ${min} y ${max}.',
			'error.invalidRewardCost' => 'El costo de la recompensa debe ser mayor que cero.',
			'error.unknown' => 'Algo salió mal.',
			'nav.quests' => 'Misiones',
			'nav.rewards' => 'Recompensas',
			'nav.calendar' => 'Calendario',
			'nav.ledger' => 'Registro',
			'common.cancel' => 'Cancelar',
			'common.save' => 'Guardar',
			'common.delete' => 'Eliminar',
			'common.edit' => 'Editar',
			'common.close' => 'Cerrar',
			'common.retry' => 'Reintentar',
			'common.loadMore' => 'Cargar más',
			'common.all' => 'Todas',
			'common.coins' => 'monedas',
			'common.none' => 'Ninguna',
			'header.balance' => 'SALDO DE MONEDAS',
			'header.freezes' => 'CONGELADORES',
			'header.lastSevenDays' => 'ÚLTIMOS 7 DÍAS',
			'quests.eyebrow' => 'REGISTRO DE CAMPO',
			'quests.title' => 'Ruta de hoy',
			'quests.subtitle' => 'Registra una completación para ganar monedas.',
			'quests.emptyTitle' => 'Aún no hay misiones en la ruta',
			'quests.emptyBody' => 'Agrega tu primera misión para iniciar el registro.',
			'quests.add' => 'Agregar misión',
			'quests.newQuest' => 'Nueva misión',
			'quests.editQuest' => 'Editar misión',
			'quests.titleLabel' => 'Título de la misión',
			'quests.typeLabel' => 'Tipo de misión',
			'quests.rewardLabel' => 'Recompensa base',
			'quests.rewardHint' => 'Entre 1 y 100 monedas',
			'quests.habit' => 'Hábito diario',
			'quests.oneTime' => 'Misión única',
			'quests.titleRequired' => 'Ponle un título a la misión.',
			'quests.deleteConfirm' => '¿Eliminar esta misión? Su historial permanece en el registro.',
			'quests.streak' => ({required Object n}) => 'Racha de ${n} días',
			'quests.best' => ({required Object n}) => 'Mejor ${n}',
			'quests.logged' => 'REGISTRADA',
			'quests.complete' => 'Registrar completación',
			'quests.earn' => ({required Object n}) => '+${n}',
			'quests.filterAll' => 'Todas',
			'quests.filterHabits' => 'Hábitos',
			'quests.filterOneTime' => 'Únicas',
			'rewards.eyebrow' => 'INTERCAMBIO',
			'rewards.title' => 'Recompensas',
			'rewards.subtitle' => 'Gasta monedas en cosas que elegiste a propósito.',
			'rewards.emptyTitle' => 'Aún no hay recompensas',
			'rewards.emptyBody' => 'Agrega una recompensa que valga la pena alcanzar.',
			'rewards.add' => 'Agregar recompensa',
			'rewards.newReward' => 'Nueva recompensa',
			'rewards.titleLabel' => 'Nombre de la recompensa',
			'rewards.costLabel' => 'Costo en monedas',
			'rewards.costHint' => 'Mayor que cero',
			'rewards.cooldownLabel' => 'Espera',
			'rewards.cooldownHint' => 'Opcional, en horas',
			'rewards.noCooldown' => 'Sin espera',
			'rewards.titleRequired' => 'Ponle un nombre a la recompensa.',
			'rewards.deleteConfirm' => '¿Eliminar esta recompensa? Las compras anteriores siguen en el registro.',
			'rewards.buy' => 'Canjear',
			'rewards.cost' => ({required Object n}) => '${n} monedas',
			'rewards.readyAt' => ({required Object date}) => 'Lista el ${date}',
			'rewards.needMore' => ({required Object n}) => 'Faltan ${n} monedas',
			'calendar.eyebrow' => 'REGISTRO',
			'calendar.title' => 'Calendario de completaciones',
			'calendar.subtitle' => 'Cada día marcado es un día en que apareciste.',
			'calendar.emptyDay' => 'No hay completaciones registradas este día.',
			'calendar.legendActive' => 'Completado',
			'calendar.legendToday' => 'Hoy',
			'calendar.monthYear' => ({required Object month, required Object year}) => '${month} ${year}',
			'calendar.completions' => ({required Object n}) => '${n} completadas',
			'ledger.eyebrow' => 'AUDITORÍA',
			'ledger.title' => 'Registro de monedas',
			'ledger.subtitle' => 'Cada moneda tiene un rastro documentado.',
			'ledger.earned' => 'Ganado',
			'ledger.spent' => 'Gastado',
			'ledger.freeze' => 'Congelador de racha',
			'ledger.filterAll' => 'Todo',
			'ledger.filterEarned' => 'Ganado',
			'ledger.filterSpent' => 'Gastado',
			'ledger.filterFreeze' => 'Congeladores',
			'ledger.emptyTitle' => 'Aún no hay entradas',
			'ledger.emptyBody' => 'Completa una misión para crear la primera entrada.',
			'ledger.balance' => 'Saldo',
			'ledger.loadMore' => 'Cargar más entradas',
			'ledger.multiplier' => ({required Object m}) => 'x${m}',
			_ => null,
		};
	}
}
