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
	@override late final _Translations$app$es app = _Translations$app$es._(_root);
	@override late final _Translations$error$es error = _Translations$error$es._(_root);
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$notification$es notification = _Translations$notification$es._(_root);
	@override late final _Translations$completion$es completion = _Translations$completion$es._(_root);
	@override late final _Translations$nav$es nav = _Translations$nav$es._(_root);
	@override late final _Translations$onboarding$es onboarding = _Translations$onboarding$es._(_root);
	@override late final _Translations$today$es today = _Translations$today$es._(_root);
	@override late final _Translations$habitDetail$es habitDetail = _Translations$habitDetail$es._(_root);
	@override late final _Translations$rewards$es rewards = _Translations$rewards$es._(_root);
	@override late final _Translations$newQuest$es newQuest = _Translations$newQuest$es._(_root);
	@override late final _Translations$repeat$es repeat = _Translations$repeat$es._(_root);
	@override late final _Translations$newReward$es newReward = _Translations$newReward$es._(_root);
	@override late final _Translations$iconPicker$es iconPicker = _Translations$iconPicker$es._(_root);
	@override late final _Translations$settings$es settings = _Translations$settings$es._(_root);
}

// Path: app
class _Translations$app$es implements Translations$app$en {
	_Translations$app$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get name => 'Questify';
}

// Path: error
class _Translations$error$es implements Translations$error$en {
	_Translations$error$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String insufficientBalance({required Object need, required Object have}) => 'Necesitas ${need} monedas, solo tienes ${have}.';
	@override String rewardOnCooldown({required Object availableAt}) => 'En espera hasta ${availableAt}.';
	@override String get taskAlreadyCompleted => 'Esta tarea ya fue completada.';
	@override String get habitAlreadyCompletedToday => 'Este hábito ya se registró hoy.';
	@override String get noFreezeCharges => 'No quedan congelamientos de racha.';
	@override String invalidBaseReward({required Object min, required Object max}) => 'La recompensa debe estar entre ${min} y ${max}.';
	@override String get invalidRewardCost => 'El costo debe ser mayor que cero.';
	@override String get invalidBackup => 'Este archivo no es un respaldo legible de Questify.';
	@override String get notificationsDenied => 'Las notificaciones están desactivadas. Actívalas en los ajustes del sistema para recibir recordatorios.';
	@override String get unknown => 'Algo salió mal.';
}

// Path: common
class _Translations$common$es implements Translations$common$en {
	_Translations$common$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Cancelar';
	@override String get close => 'Cerrar';
	@override String get back => 'Volver';
	@override String get done => 'Listo';
	@override String get edit => 'Editar';
	@override String get delete => 'Eliminar';
	@override String get save => 'Guardar';
	@override String get retry => 'Reintentar';
	@override String coins({required Object count}) => '${count} monedas';
	@override String plusCoins({required Object count}) => '+${count}';
	@override String get oneTimeSuffix => 'única vez';
	@override String get enterAmount => 'Ingresar cantidad';
	@override String get confirm => 'Confirmar';
}

// Path: notification
class _Translations$notification$es implements Translations$notification$en {
	_Translations$notification$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recordatorio de Questify';
	@override String get body => 'Marca tus misiones de hoy para mantener tus rachas.';
}

// Path: completion
class _Translations$completion$es implements Translations$completion$en {
	_Translations$completion$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get confirmTitle => '¿Completar misión?';
	@override String confirmBody({required Object title, required Object coins}) => '¿Completar ${title} por +${coins} monedas?';
	@override String get confirmAction => 'Completar';
}

// Path: nav
class _Translations$nav$es implements Translations$nav$en {
	_Translations$nav$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get today => 'Hoy';
	@override String get rewards => 'Recompensas';
	@override String get addQuest => 'Agregar misión';
}

// Path: onboarding
class _Translations$onboarding$es implements Translations$onboarding$en {
	_Translations$onboarding$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Saltar';
	@override String get next => 'Siguiente';
	@override String get showMeHow => 'Muéstrame cómo';
	@override String get almostThere => 'Ya casi';
	@override String get startNone => 'Empezar a explorar';
	@override String get startOne => 'Empezar con 1 hábito';
	@override String startMany({required Object count}) => 'Empezar con ${count} hábitos';
	@override String get step1Title => 'Convierte tu día en una misión';
	@override String get step1Body => 'Marca hábitos y tareas, gana monedas y gástalas en gustos que tú eliges.';
	@override String get step1Reward => 'Recompensa';
	@override String step1Days({required Object count}) => '${count} días';
	@override String get step2Title => 'Las rachas hacen que cada marca valga más';
	@override String get step2Body => 'Mantén un hábito y su recompensa sube: 3, 7 y 14 en racha desbloquean hasta ×1.5. Los días libres nunca la rompen.';
	@override String get ladderStart => 'Inicio';
	@override String get ladder3 => '3 en racha';
	@override String get ladder7 => '7 en racha';
	@override String get ladder14 => '14 en racha';
	@override String get step3Title => 'Los hábitos se repiten, las tareas pagan una vez';
	@override String get step3Body => 'Los hábitos vuelven a tu horario. Las tareas únicas pagan una recompensa fija. Ambas llenan tu monedero.';
	@override String get step3HabitEveryDay => 'Hábito · diario';
	@override String get step3TaskOnce => 'Tarea · única';
	@override String step3EarnedToday({required Object count}) => '+${count} hoy';
	@override String get step3Passport => 'Renovar pasaporte';
	@override String get step4Coffee => 'Café especial';
	@override String get step4Trip => 'Escapada de fin de semana';
	@override String get step4Title => 'Gasta monedas en recompensas que tú eliges';
	@override String get step4Body => 'Define tus gustos y grandes metas, desde un café hasta una escapada, y reclámalos cuando los hayas ganado.';
	@override String get step4Get => 'Obtener';
	@override String get step5Title => 'Elige tus primeros hábitos';
	@override String get step5Body => 'Elige algunos para empezar. Puedes editarlos o agregar los tuyos cuando quieras.';
	@override String get starterRun => 'Correr en la mañana';
	@override String get starterWater => 'Beber 2L de agua';
	@override String get starterRead => 'Leer 20 páginas';
	@override String get starterMeditate => 'Meditar 10 min';
	@override String get starterBed => 'En la cama a las 11';
	@override String get starterJournal => 'Diario';
}

// Path: today
class _Translations$today$es implements Translations$today$en {
	_Translations$today$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hoy';
	@override String bestStreak({required Object count}) => 'Mejor racha: ${count} días';
	@override String get habits => 'Hábitos';
	@override String get habitsTrailing => 'Las rachas pagan hasta ×1.5';
	@override String get oneTime => 'Tareas únicas';
	@override String get oneTimeTrailing => 'Recompensa fija';
	@override String get emptyTitle => 'Nada para hoy';
	@override String get emptyBody => 'Toca + para agregar una misión y aparecerá aquí.';
	@override String get addFirst => 'Agregar una misión';
	@override String leftToGo({required Object count}) => 'Faltan ${count}';
	@override String get allDone => '¡Todo listo. Leyenda!';
	@override String get getGoing => 'A empezar';
	@override String earnedToday({required Object count}) => '+${count} monedas hoy';
	@override String due({required Object date}) => 'Vence ${date}';
	@override String get doneToday => 'Hecho hoy';
	@override String get noDueDate => 'Sin fecha límite';
	@override String get settings => 'Ajustes';
}

// Path: habitDetail
class _Translations$habitDetail$es implements Translations$habitDetail$en {
	_Translations$habitDetail$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String streakDays({required Object count}) => 'Racha de ${count} días';
	@override String get maxBonus => 'Bono máximo desbloqueado · ×1.5';
	@override String bonusActive({required Object multiplier}) => 'Bono de racha · ×${multiplier}';
	@override String get multiplierTitle => 'Multiplicador de racha';
	@override String get day0 => 'Día 0';
	@override String get day3 => 'Día 3';
	@override String get day7 => 'Día 7';
	@override String get day14 => 'Día 14';
	@override String get base => 'base';
	@override String get streakWord => 'racha';
	@override String get coinsPerRun => 'monedas por vez';
	@override String get coinsPerTask => 'monedas por tarea';
	@override String get last4Weeks => 'Últimas 4 semanas';
	@override String best({required Object count}) => 'Mejor: ${count} días';
	@override String doneTodayCoins({required Object count}) => 'Hecho hoy · +${count} monedas';
	@override String completeCoins({required Object count}) => 'Completar · +${count} monedas';
	@override String get editQuest => 'Editar misión';
	@override String get back => 'Volver';
}

// Path: rewards
class _Translations$rewards$es implements Translations$rewards$en {
	_Translations$rewards$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recompensas';
	@override String get youHave => 'Tienes';
	@override String get treatYourself => 'Date un gusto';
	@override String get trailing => 'Recompensas que definiste';
	@override String get addOwn => 'Agregar tu recompensa';
	@override String get emptyTitle => 'Aún no hay recompensas';
	@override String get emptyBody => 'Agrega un gusto por el que valga la pena ganar monedas.';
	@override String get get => 'Obtener';
}

// Path: newQuest
class _Translations$newQuest$es implements Translations$newQuest$en {
	_Translations$newQuest$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nueva misión';
	@override String get editTitle => 'Editar misión';
	@override String get close => 'Cerrar';
	@override String get habit => 'Hábito';
	@override String get habitHint => 'Se repite, crea una racha';
	@override String get oneTime => 'Tarea única';
	@override String get oneTimeHint => 'Hazla una vez, cobra';
	@override String get name => 'Nombre';
	@override String get nameHint => 'ej. Correr en la mañana';
	@override String get baseReward => 'Recompensa base';
	@override String get decreaseReward => 'Bajar recompensa';
	@override String get increaseReward => 'Subir recompensa';
	@override String get repeats => 'Se repite';
	@override String get daily => 'Diario';
	@override String get weekdays => 'Días de semana';
	@override String get weekly => 'Semanal';
	@override String get custom => 'Personalizado';
	@override String get weekdaysHint => 'Lun–Vie. Los fines de semana nunca rompen la racha.';
	@override String get customHint => 'Las rachas cuentan solo días programados.';
	@override String get dueDate => 'Fecha límite';
	@override String get pickDueDate => 'Elige una fecha límite';
	@override String get streakBonusTitle => 'Bono de racha: lo que paga este hábito';
	@override String get createHabit => 'Crear hábito';
	@override String get createTask => 'Crear tarea';
	@override String get saveChanges => 'Guardar cambios';
	@override String get titleRequired => 'Dale un título a la misión.';
	@override String get ladder14Plus => '14+';
	@override String get deleteQuest => 'Eliminar misión';
	@override String get deleteConfirm => '¿Eliminar esta misión? Su historial queda en el libro.';
	@override String get keep => 'Conservar';
}

// Path: repeat
class _Translations$repeat$es implements Translations$repeat$en {
	_Translations$repeat$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Repetir';
	@override String get done => 'Listo';
	@override String get back => 'Volver';
	@override String get frequency => 'Frecuencia';
	@override String get daily => 'Diario';
	@override String get weekly => 'Semanal';
	@override String get monthly => 'Mensual';
	@override String get yearly => 'Anual';
	@override String get every => 'Cada';
	@override String get unitDayOne => 'día';
	@override String unitDayMany({required Object count}) => '${count} días';
	@override String get unitWeekOne => 'semana';
	@override String unitWeekMany({required Object count}) => '${count} semanas';
	@override String get unitMonthOne => 'mes';
	@override String unitMonthMany({required Object count}) => '${count} meses';
	@override String get unitYearOne => 'año';
	@override String unitYearMany({required Object count}) => '${count} años';
	@override String get onTheseDays => 'En estos días';
	@override String get ends => 'Termina';
	@override String get never => 'Nunca';
	@override String onDate({required Object date}) => 'El ${date}';
	@override String afterTimes({required Object count}) => 'Después de ${count} veces';
	@override String summaryEvery({required Object interval, required Object unit}) => 'Cada ${interval} ${unit}';
	@override String summaryOnDays({required Object days}) => 'los ${days}';
	@override String summaryTimes({required Object count}) => '${count} veces';
	@override String summaryUntil({required Object date}) => 'hasta ${date}';
	@override String get nextLabel => 'Siguiente:';
	@override String get note => 'Las rachas cuentan solo días programados. Los días libres nunca rompen tu racha.';
	@override String get decreaseInterval => 'Bajar intervalo';
	@override String get increaseInterval => 'Subir intervalo';
	@override String get decreaseCount => 'Bajar cantidad';
	@override String get increaseCount => 'Subir cantidad';
}

// Path: newReward
class _Translations$newReward$es implements Translations$newReward$en {
	_Translations$newReward$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nueva recompensa';
	@override String get close => 'Cerrar';
	@override String get preview => 'VISTA PREVIA';
	@override String get previewName => 'Tu recompensa';
	@override String previewMetaRepeatable({required Object price}) => '${price} monedas · repetible';
	@override String previewMetaOnce({required Object price}) => '${price} monedas · única vez';
	@override String get name => 'Nombre';
	@override String get nameHint => 'ej. Café especial';
	@override String get iconColor => 'Ícono y color';
	@override String get more => 'Más';
	@override String get price => 'Precio';
	@override String get decreasePrice => 'Bajar precio';
	@override String get increasePrice => 'Subir precio';
	@override String get paceUnknown => 'Completa misiones para ganar monedas y luego ponle precio a tus gustos.';
	@override String paceOneDay({required Object perDay}) => 'Cerca de 1 día de misiones a tu ritmo (~${perDay} monedas/día)';
	@override String paceDays({required Object days, required Object perDay}) => 'Cerca de ${days} días de misiones a tu ritmo (~${perDay} monedas/día)';
	@override String get type => 'Tipo';
	@override String get treat => 'Gusto';
	@override String get treatHint => 'Reclámalo una y otra vez';
	@override String get goal => 'Meta';
	@override String get goalHint => 'Una sola vez, luego se archiva';
	@override String get addReward => 'Agregar recompensa';
	@override String get titleRequired => 'Dale un nombre a la recompensa.';
	@override String get get => 'Obtener';
}

// Path: iconPicker
class _Translations$iconPicker$es implements Translations$iconPicker$en {
	_Translations$iconPicker$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Elige un ícono';
	@override String get searchHint => 'Buscar: pastel, viaje, dormir...';
	@override String iconsCount({required Object count}) => '${count} íconos';
	@override String get noResults => 'Ningún ícono coincide con tu búsqueda.';
	@override String get close => 'Cerrar selector de íconos';
}

// Path: settings
class _Translations$settings$es implements Translations$settings$en {
	_Translations$settings$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes';
	@override String get back => 'Volver';
	@override String get theme => 'Tema';
	@override String get light => 'Claro';
	@override String get dark => 'Oscuro';
	@override String get system => 'Sistema';
	@override String get language => 'Idioma';
	@override String get english => 'English';
	@override String get spanish => 'Español';
	@override String get yourData => 'Tus datos';
	@override String get export => 'Exportar';
	@override String lastExport({required Object date}) => 'Última exportación ${date}';
	@override String get neverExported => 'Sin exportaciones aún';
	@override String get exportBody => 'Un archivo JSON con tus hábitos, tareas, recompensas, monedas e historial completo.';
	@override String get exportButton => 'Exportar respaldo JSON';
	@override String get import => 'Importar';
	@override String get importSubtitle => 'Respaldo de Questify (.json)';
	@override String get merge => 'Combinar';
	@override String get replaceAll => 'Reemplazar todo';
	@override String get mergeHint => 'Agrega ítems nuevos, salta duplicados. Las monedas quedan.';
	@override String get replaceHint => 'Borra los datos actuales y restaura el respaldo.';
	@override String get chooseFile => 'Elegir archivo...';
	@override String get exportDone => 'Respaldo exportado.';
	@override String get exportFailed => 'La exportación falló. Inténtalo de nuevo.';
	@override String importDone({required Object count}) => 'Se importaron ${count} registros.';
	@override String freezeCharges({required Object count}) => 'Quedan ${count} congelamientos de racha';
	@override String get reminder => 'Recordatorio diario';
	@override String reminderBody({required Object time}) => 'Un empujón diario a las ${time} para marcar tus misiones de hoy.';
	@override String get reminderTime => 'Hora';
	@override String get openNotificationSettings => 'Ajustes de notificaciones';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Questify',
			'error.insufficientBalance' => ({required Object need, required Object have}) => 'Necesitas ${need} monedas, solo tienes ${have}.',
			'error.rewardOnCooldown' => ({required Object availableAt}) => 'En espera hasta ${availableAt}.',
			'error.taskAlreadyCompleted' => 'Esta tarea ya fue completada.',
			'error.habitAlreadyCompletedToday' => 'Este hábito ya se registró hoy.',
			'error.noFreezeCharges' => 'No quedan congelamientos de racha.',
			'error.invalidBaseReward' => ({required Object min, required Object max}) => 'La recompensa debe estar entre ${min} y ${max}.',
			'error.invalidRewardCost' => 'El costo debe ser mayor que cero.',
			'error.invalidBackup' => 'Este archivo no es un respaldo legible de Questify.',
			'error.notificationsDenied' => 'Las notificaciones están desactivadas. Actívalas en los ajustes del sistema para recibir recordatorios.',
			'error.unknown' => 'Algo salió mal.',
			'common.cancel' => 'Cancelar',
			'common.close' => 'Cerrar',
			'common.back' => 'Volver',
			'common.done' => 'Listo',
			'common.edit' => 'Editar',
			'common.delete' => 'Eliminar',
			'common.save' => 'Guardar',
			'common.retry' => 'Reintentar',
			'common.coins' => ({required Object count}) => '${count} monedas',
			'common.plusCoins' => ({required Object count}) => '+${count}',
			'common.oneTimeSuffix' => 'única vez',
			'common.enterAmount' => 'Ingresar cantidad',
			'common.confirm' => 'Confirmar',
			'notification.title' => 'Recordatorio de Questify',
			'notification.body' => 'Marca tus misiones de hoy para mantener tus rachas.',
			'completion.confirmTitle' => '¿Completar misión?',
			'completion.confirmBody' => ({required Object title, required Object coins}) => '¿Completar ${title} por +${coins} monedas?',
			'completion.confirmAction' => 'Completar',
			'nav.today' => 'Hoy',
			'nav.rewards' => 'Recompensas',
			'nav.addQuest' => 'Agregar misión',
			'onboarding.skip' => 'Saltar',
			'onboarding.next' => 'Siguiente',
			'onboarding.showMeHow' => 'Muéstrame cómo',
			'onboarding.almostThere' => 'Ya casi',
			'onboarding.startNone' => 'Empezar a explorar',
			'onboarding.startOne' => 'Empezar con 1 hábito',
			'onboarding.startMany' => ({required Object count}) => 'Empezar con ${count} hábitos',
			'onboarding.step1Title' => 'Convierte tu día en una misión',
			'onboarding.step1Body' => 'Marca hábitos y tareas, gana monedas y gástalas en gustos que tú eliges.',
			'onboarding.step1Reward' => 'Recompensa',
			'onboarding.step1Days' => ({required Object count}) => '${count} días',
			'onboarding.step2Title' => 'Las rachas hacen que cada marca valga más',
			'onboarding.step2Body' => 'Mantén un hábito y su recompensa sube: 3, 7 y 14 en racha desbloquean hasta ×1.5. Los días libres nunca la rompen.',
			'onboarding.ladderStart' => 'Inicio',
			'onboarding.ladder3' => '3 en racha',
			'onboarding.ladder7' => '7 en racha',
			'onboarding.ladder14' => '14 en racha',
			'onboarding.step3Title' => 'Los hábitos se repiten, las tareas pagan una vez',
			'onboarding.step3Body' => 'Los hábitos vuelven a tu horario. Las tareas únicas pagan una recompensa fija. Ambas llenan tu monedero.',
			'onboarding.step3HabitEveryDay' => 'Hábito · diario',
			'onboarding.step3TaskOnce' => 'Tarea · única',
			'onboarding.step3EarnedToday' => ({required Object count}) => '+${count} hoy',
			'onboarding.step3Passport' => 'Renovar pasaporte',
			'onboarding.step4Coffee' => 'Café especial',
			'onboarding.step4Trip' => 'Escapada de fin de semana',
			'onboarding.step4Title' => 'Gasta monedas en recompensas que tú eliges',
			'onboarding.step4Body' => 'Define tus gustos y grandes metas, desde un café hasta una escapada, y reclámalos cuando los hayas ganado.',
			'onboarding.step4Get' => 'Obtener',
			'onboarding.step5Title' => 'Elige tus primeros hábitos',
			'onboarding.step5Body' => 'Elige algunos para empezar. Puedes editarlos o agregar los tuyos cuando quieras.',
			'onboarding.starterRun' => 'Correr en la mañana',
			'onboarding.starterWater' => 'Beber 2L de agua',
			'onboarding.starterRead' => 'Leer 20 páginas',
			'onboarding.starterMeditate' => 'Meditar 10 min',
			'onboarding.starterBed' => 'En la cama a las 11',
			'onboarding.starterJournal' => 'Diario',
			'today.title' => 'Hoy',
			'today.bestStreak' => ({required Object count}) => 'Mejor racha: ${count} días',
			'today.habits' => 'Hábitos',
			'today.habitsTrailing' => 'Las rachas pagan hasta ×1.5',
			'today.oneTime' => 'Tareas únicas',
			'today.oneTimeTrailing' => 'Recompensa fija',
			'today.emptyTitle' => 'Nada para hoy',
			'today.emptyBody' => 'Toca + para agregar una misión y aparecerá aquí.',
			'today.addFirst' => 'Agregar una misión',
			'today.leftToGo' => ({required Object count}) => 'Faltan ${count}',
			'today.allDone' => '¡Todo listo. Leyenda!',
			'today.getGoing' => 'A empezar',
			'today.earnedToday' => ({required Object count}) => '+${count} monedas hoy',
			'today.due' => ({required Object date}) => 'Vence ${date}',
			'today.doneToday' => 'Hecho hoy',
			'today.noDueDate' => 'Sin fecha límite',
			'today.settings' => 'Ajustes',
			'habitDetail.streakDays' => ({required Object count}) => 'Racha de ${count} días',
			'habitDetail.maxBonus' => 'Bono máximo desbloqueado · ×1.5',
			'habitDetail.bonusActive' => ({required Object multiplier}) => 'Bono de racha · ×${multiplier}',
			'habitDetail.multiplierTitle' => 'Multiplicador de racha',
			'habitDetail.day0' => 'Día 0',
			'habitDetail.day3' => 'Día 3',
			'habitDetail.day7' => 'Día 7',
			'habitDetail.day14' => 'Día 14',
			'habitDetail.base' => 'base',
			'habitDetail.streakWord' => 'racha',
			'habitDetail.coinsPerRun' => 'monedas por vez',
			'habitDetail.coinsPerTask' => 'monedas por tarea',
			'habitDetail.last4Weeks' => 'Últimas 4 semanas',
			'habitDetail.best' => ({required Object count}) => 'Mejor: ${count} días',
			'habitDetail.doneTodayCoins' => ({required Object count}) => 'Hecho hoy · +${count} monedas',
			'habitDetail.completeCoins' => ({required Object count}) => 'Completar · +${count} monedas',
			'habitDetail.editQuest' => 'Editar misión',
			'habitDetail.back' => 'Volver',
			'rewards.title' => 'Recompensas',
			'rewards.youHave' => 'Tienes',
			'rewards.treatYourself' => 'Date un gusto',
			'rewards.trailing' => 'Recompensas que definiste',
			'rewards.addOwn' => 'Agregar tu recompensa',
			'rewards.emptyTitle' => 'Aún no hay recompensas',
			'rewards.emptyBody' => 'Agrega un gusto por el que valga la pena ganar monedas.',
			'rewards.get' => 'Obtener',
			'newQuest.title' => 'Nueva misión',
			'newQuest.editTitle' => 'Editar misión',
			'newQuest.close' => 'Cerrar',
			'newQuest.habit' => 'Hábito',
			'newQuest.habitHint' => 'Se repite, crea una racha',
			'newQuest.oneTime' => 'Tarea única',
			'newQuest.oneTimeHint' => 'Hazla una vez, cobra',
			'newQuest.name' => 'Nombre',
			'newQuest.nameHint' => 'ej. Correr en la mañana',
			'newQuest.baseReward' => 'Recompensa base',
			'newQuest.decreaseReward' => 'Bajar recompensa',
			'newQuest.increaseReward' => 'Subir recompensa',
			'newQuest.repeats' => 'Se repite',
			'newQuest.daily' => 'Diario',
			'newQuest.weekdays' => 'Días de semana',
			'newQuest.weekly' => 'Semanal',
			'newQuest.custom' => 'Personalizado',
			'newQuest.weekdaysHint' => 'Lun–Vie. Los fines de semana nunca rompen la racha.',
			'newQuest.customHint' => 'Las rachas cuentan solo días programados.',
			'newQuest.dueDate' => 'Fecha límite',
			'newQuest.pickDueDate' => 'Elige una fecha límite',
			'newQuest.streakBonusTitle' => 'Bono de racha: lo que paga este hábito',
			'newQuest.createHabit' => 'Crear hábito',
			'newQuest.createTask' => 'Crear tarea',
			'newQuest.saveChanges' => 'Guardar cambios',
			'newQuest.titleRequired' => 'Dale un título a la misión.',
			'newQuest.ladder14Plus' => '14+',
			'newQuest.deleteQuest' => 'Eliminar misión',
			'newQuest.deleteConfirm' => '¿Eliminar esta misión? Su historial queda en el libro.',
			'newQuest.keep' => 'Conservar',
			'repeat.title' => 'Repetir',
			'repeat.done' => 'Listo',
			'repeat.back' => 'Volver',
			'repeat.frequency' => 'Frecuencia',
			'repeat.daily' => 'Diario',
			'repeat.weekly' => 'Semanal',
			'repeat.monthly' => 'Mensual',
			'repeat.yearly' => 'Anual',
			'repeat.every' => 'Cada',
			'repeat.unitDayOne' => 'día',
			'repeat.unitDayMany' => ({required Object count}) => '${count} días',
			'repeat.unitWeekOne' => 'semana',
			'repeat.unitWeekMany' => ({required Object count}) => '${count} semanas',
			'repeat.unitMonthOne' => 'mes',
			'repeat.unitMonthMany' => ({required Object count}) => '${count} meses',
			'repeat.unitYearOne' => 'año',
			'repeat.unitYearMany' => ({required Object count}) => '${count} años',
			'repeat.onTheseDays' => 'En estos días',
			'repeat.ends' => 'Termina',
			'repeat.never' => 'Nunca',
			'repeat.onDate' => ({required Object date}) => 'El ${date}',
			'repeat.afterTimes' => ({required Object count}) => 'Después de ${count} veces',
			'repeat.summaryEvery' => ({required Object interval, required Object unit}) => 'Cada ${interval} ${unit}',
			'repeat.summaryOnDays' => ({required Object days}) => 'los ${days}',
			'repeat.summaryTimes' => ({required Object count}) => '${count} veces',
			'repeat.summaryUntil' => ({required Object date}) => 'hasta ${date}',
			'repeat.nextLabel' => 'Siguiente:',
			'repeat.note' => 'Las rachas cuentan solo días programados. Los días libres nunca rompen tu racha.',
			'repeat.decreaseInterval' => 'Bajar intervalo',
			'repeat.increaseInterval' => 'Subir intervalo',
			'repeat.decreaseCount' => 'Bajar cantidad',
			'repeat.increaseCount' => 'Subir cantidad',
			'newReward.title' => 'Nueva recompensa',
			'newReward.close' => 'Cerrar',
			'newReward.preview' => 'VISTA PREVIA',
			'newReward.previewName' => 'Tu recompensa',
			'newReward.previewMetaRepeatable' => ({required Object price}) => '${price} monedas · repetible',
			'newReward.previewMetaOnce' => ({required Object price}) => '${price} monedas · única vez',
			'newReward.name' => 'Nombre',
			'newReward.nameHint' => 'ej. Café especial',
			'newReward.iconColor' => 'Ícono y color',
			'newReward.more' => 'Más',
			'newReward.price' => 'Precio',
			'newReward.decreasePrice' => 'Bajar precio',
			'newReward.increasePrice' => 'Subir precio',
			'newReward.paceUnknown' => 'Completa misiones para ganar monedas y luego ponle precio a tus gustos.',
			'newReward.paceOneDay' => ({required Object perDay}) => 'Cerca de 1 día de misiones a tu ritmo (~${perDay} monedas/día)',
			'newReward.paceDays' => ({required Object days, required Object perDay}) => 'Cerca de ${days} días de misiones a tu ritmo (~${perDay} monedas/día)',
			'newReward.type' => 'Tipo',
			'newReward.treat' => 'Gusto',
			'newReward.treatHint' => 'Reclámalo una y otra vez',
			'newReward.goal' => 'Meta',
			'newReward.goalHint' => 'Una sola vez, luego se archiva',
			'newReward.addReward' => 'Agregar recompensa',
			'newReward.titleRequired' => 'Dale un nombre a la recompensa.',
			'newReward.get' => 'Obtener',
			'iconPicker.title' => 'Elige un ícono',
			'iconPicker.searchHint' => 'Buscar: pastel, viaje, dormir...',
			'iconPicker.iconsCount' => ({required Object count}) => '${count} íconos',
			'iconPicker.noResults' => 'Ningún ícono coincide con tu búsqueda.',
			'iconPicker.close' => 'Cerrar selector de íconos',
			'settings.title' => 'Ajustes',
			'settings.back' => 'Volver',
			'settings.theme' => 'Tema',
			'settings.light' => 'Claro',
			'settings.dark' => 'Oscuro',
			'settings.system' => 'Sistema',
			'settings.language' => 'Idioma',
			'settings.english' => 'English',
			'settings.spanish' => 'Español',
			'settings.yourData' => 'Tus datos',
			'settings.export' => 'Exportar',
			'settings.lastExport' => ({required Object date}) => 'Última exportación ${date}',
			'settings.neverExported' => 'Sin exportaciones aún',
			'settings.exportBody' => 'Un archivo JSON con tus hábitos, tareas, recompensas, monedas e historial completo.',
			'settings.exportButton' => 'Exportar respaldo JSON',
			'settings.import' => 'Importar',
			'settings.importSubtitle' => 'Respaldo de Questify (.json)',
			'settings.merge' => 'Combinar',
			'settings.replaceAll' => 'Reemplazar todo',
			'settings.mergeHint' => 'Agrega ítems nuevos, salta duplicados. Las monedas quedan.',
			'settings.replaceHint' => 'Borra los datos actuales y restaura el respaldo.',
			'settings.chooseFile' => 'Elegir archivo...',
			'settings.exportDone' => 'Respaldo exportado.',
			'settings.exportFailed' => 'La exportación falló. Inténtalo de nuevo.',
			'settings.importDone' => ({required Object count}) => 'Se importaron ${count} registros.',
			'settings.freezeCharges' => ({required Object count}) => 'Quedan ${count} congelamientos de racha',
			'settings.reminder' => 'Recordatorio diario',
			'settings.reminderBody' => ({required Object time}) => 'Un empujón diario a las ${time} para marcar tus misiones de hoy.',
			'settings.reminderTime' => 'Hora',
			'settings.openNotificationSettings' => 'Ajustes de notificaciones',
			_ => null,
		};
	}
}
