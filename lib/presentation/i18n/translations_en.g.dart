///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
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
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$error$en error = Translations$error$en._(_root);
	late final Translations$nav$en nav = Translations$nav$en._(_root);
	late final Translations$common$en common = Translations$common$en._(_root);
	late final Translations$header$en header = Translations$header$en._(_root);
	late final Translations$quests$en quests = Translations$quests$en._(_root);
	late final Translations$rewards$en rewards = Translations$rewards$en._(_root);
	late final Translations$calendar$en calendar = Translations$calendar$en._(_root);
	late final Translations$ledger$en ledger = Translations$ledger$en._(_root);
}

// Path: error
class Translations$error$en {
	Translations$error$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Need {need} coins, only have {have}.'
	String insufficientBalance({required Object need, required Object have}) => 'Need ${need} coins, only have ${have}.';

	/// en: 'On cooldown until {availableAt}.'
	String rewardOnCooldown({required Object availableAt}) => 'On cooldown until ${availableAt}.';

	/// en: 'This task has already been completed.'
	String get taskAlreadyCompleted => 'This task has already been completed.';

	/// en: 'Habit already completed today.'
	String get habitAlreadyCompletedToday => 'Habit already completed today.';

	/// en: 'No streak freezes left.'
	String get noFreezeCharges => 'No streak freezes left.';

	/// en: 'Task reward must be between {min} and {max}.'
	String invalidBaseReward({required Object min, required Object max}) => 'Task reward must be between ${min} and ${max}.';

	/// en: 'Reward cost must be greater than zero.'
	String get invalidRewardCost => 'Reward cost must be greater than zero.';

	/// en: 'Something went wrong.'
	String get unknown => 'Something went wrong.';
}

// Path: nav
class Translations$nav$en {
	Translations$nav$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Quests'
	String get quests => 'Quests';

	/// en: 'Rewards'
	String get rewards => 'Rewards';

	/// en: 'Calendar'
	String get calendar => 'Calendar';

	/// en: 'Ledger'
	String get ledger => 'Ledger';
}

// Path: common
class Translations$common$en {
	Translations$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Load more'
	String get loadMore => 'Load more';

	/// en: 'All'
	String get all => 'All';

	/// en: 'coins'
	String get coins => 'coins';

	/// en: 'None'
	String get none => 'None';
}

// Path: header
class Translations$header$en {
	Translations$header$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'COIN BALANCE'
	String get balance => 'COIN BALANCE';

	/// en: 'FREEZES'
	String get freezes => 'FREEZES';

	/// en: 'LAST 7 DAYS'
	String get lastSevenDays => 'LAST 7 DAYS';
}

// Path: quests
class Translations$quests$en {
	Translations$quests$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'FIELD LEDGER'
	String get eyebrow => 'FIELD LEDGER';

	/// en: 'Today's route'
	String get title => 'Today\'s route';

	/// en: 'Log a completion to earn coins.'
	String get subtitle => 'Log a completion to earn coins.';

	/// en: 'No quests on the route yet'
	String get emptyTitle => 'No quests on the route yet';

	/// en: 'Add your first quest to start the ledger.'
	String get emptyBody => 'Add your first quest to start the ledger.';

	/// en: 'Add quest'
	String get add => 'Add quest';

	/// en: 'New quest'
	String get newQuest => 'New quest';

	/// en: 'Edit quest'
	String get editQuest => 'Edit quest';

	/// en: 'Quest title'
	String get titleLabel => 'Quest title';

	/// en: 'Quest type'
	String get typeLabel => 'Quest type';

	/// en: 'Base reward'
	String get rewardLabel => 'Base reward';

	/// en: 'Between 1 and 100 coins'
	String get rewardHint => 'Between 1 and 100 coins';

	/// en: 'Daily habit'
	String get habit => 'Daily habit';

	/// en: 'One-time quest'
	String get oneTime => 'One-time quest';

	/// en: 'Give the quest a title.'
	String get titleRequired => 'Give the quest a title.';

	/// en: 'Delete this quest? Its history stays in the ledger.'
	String get deleteConfirm => 'Delete this quest? Its history stays in the ledger.';

	/// en: '{n} day streak'
	String streak({required Object n}) => '${n} day streak';

	/// en: 'Best {n}'
	String best({required Object n}) => 'Best ${n}';

	/// en: 'LOGGED'
	String get logged => 'LOGGED';

	/// en: 'Log completion'
	String get complete => 'Log completion';

	/// en: '+{n}'
	String earn({required Object n}) => '+${n}';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Habits'
	String get filterHabits => 'Habits';

	/// en: 'One-time'
	String get filterOneTime => 'One-time';
}

// Path: rewards
class Translations$rewards$en {
	Translations$rewards$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'EXCHANGE'
	String get eyebrow => 'EXCHANGE';

	/// en: 'Rewards'
	String get title => 'Rewards';

	/// en: 'Spend coins on things you chose on purpose.'
	String get subtitle => 'Spend coins on things you chose on purpose.';

	/// en: 'Nothing to exchange yet'
	String get emptyTitle => 'Nothing to exchange yet';

	/// en: 'Add a reward worth working toward.'
	String get emptyBody => 'Add a reward worth working toward.';

	/// en: 'Add reward'
	String get add => 'Add reward';

	/// en: 'New reward'
	String get newReward => 'New reward';

	/// en: 'Reward name'
	String get titleLabel => 'Reward name';

	/// en: 'Coin cost'
	String get costLabel => 'Coin cost';

	/// en: 'More than zero'
	String get costHint => 'More than zero';

	/// en: 'Cooldown'
	String get cooldownLabel => 'Cooldown';

	/// en: 'Optional, in hours'
	String get cooldownHint => 'Optional, in hours';

	/// en: 'No cooldown'
	String get noCooldown => 'No cooldown';

	/// en: 'Give the reward a name.'
	String get titleRequired => 'Give the reward a name.';

	/// en: 'Delete this reward? Past purchases stay in the ledger.'
	String get deleteConfirm => 'Delete this reward? Past purchases stay in the ledger.';

	/// en: 'Redeem'
	String get buy => 'Redeem';

	/// en: '{n} coins'
	String cost({required Object n}) => '${n} coins';

	/// en: 'Ready {date}'
	String readyAt({required Object date}) => 'Ready ${date}';

	/// en: 'Need {n} more coins'
	String needMore({required Object n}) => 'Need ${n} more coins';
}

// Path: calendar
class Translations$calendar$en {
	Translations$calendar$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'LOG'
	String get eyebrow => 'LOG';

	/// en: 'Completion calendar'
	String get title => 'Completion calendar';

	/// en: 'Every stamped day is a day you showed up.'
	String get subtitle => 'Every stamped day is a day you showed up.';

	/// en: 'No completions recorded this day.'
	String get emptyDay => 'No completions recorded this day.';

	/// en: 'Completed'
	String get legendActive => 'Completed';

	/// en: 'Today'
	String get legendToday => 'Today';

	/// en: '{month} {year}'
	String monthYear({required Object month, required Object year}) => '${month} ${year}';

	/// en: '{n} completed'
	String completions({required Object n}) => '${n} completed';
}

// Path: ledger
class Translations$ledger$en {
	Translations$ledger$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'AUDIT'
	String get eyebrow => 'AUDIT';

	/// en: 'Coin ledger'
	String get title => 'Coin ledger';

	/// en: 'Every coin has a paper trail.'
	String get subtitle => 'Every coin has a paper trail.';

	/// en: 'Earned'
	String get earned => 'Earned';

	/// en: 'Spent'
	String get spent => 'Spent';

	/// en: 'Streak freeze'
	String get freeze => 'Streak freeze';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Earned'
	String get filterEarned => 'Earned';

	/// en: 'Spent'
	String get filterSpent => 'Spent';

	/// en: 'Freezes'
	String get filterFreeze => 'Freezes';

	/// en: 'No entries yet'
	String get emptyTitle => 'No entries yet';

	/// en: 'Complete a quest to make the first entry.'
	String get emptyBody => 'Complete a quest to make the first entry.';

	/// en: 'Balance'
	String get balance => 'Balance';

	/// en: 'Load more entries'
	String get loadMore => 'Load more entries';

	/// en: 'x{m}'
	String multiplier({required Object m}) => 'x${m}';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'error.insufficientBalance' => ({required Object need, required Object have}) => 'Need ${need} coins, only have ${have}.',
			'error.rewardOnCooldown' => ({required Object availableAt}) => 'On cooldown until ${availableAt}.',
			'error.taskAlreadyCompleted' => 'This task has already been completed.',
			'error.habitAlreadyCompletedToday' => 'Habit already completed today.',
			'error.noFreezeCharges' => 'No streak freezes left.',
			'error.invalidBaseReward' => ({required Object min, required Object max}) => 'Task reward must be between ${min} and ${max}.',
			'error.invalidRewardCost' => 'Reward cost must be greater than zero.',
			'error.unknown' => 'Something went wrong.',
			'nav.quests' => 'Quests',
			'nav.rewards' => 'Rewards',
			'nav.calendar' => 'Calendar',
			'nav.ledger' => 'Ledger',
			'common.cancel' => 'Cancel',
			'common.save' => 'Save',
			'common.delete' => 'Delete',
			'common.edit' => 'Edit',
			'common.close' => 'Close',
			'common.retry' => 'Retry',
			'common.loadMore' => 'Load more',
			'common.all' => 'All',
			'common.coins' => 'coins',
			'common.none' => 'None',
			'header.balance' => 'COIN BALANCE',
			'header.freezes' => 'FREEZES',
			'header.lastSevenDays' => 'LAST 7 DAYS',
			'quests.eyebrow' => 'FIELD LEDGER',
			'quests.title' => 'Today\'s route',
			'quests.subtitle' => 'Log a completion to earn coins.',
			'quests.emptyTitle' => 'No quests on the route yet',
			'quests.emptyBody' => 'Add your first quest to start the ledger.',
			'quests.add' => 'Add quest',
			'quests.newQuest' => 'New quest',
			'quests.editQuest' => 'Edit quest',
			'quests.titleLabel' => 'Quest title',
			'quests.typeLabel' => 'Quest type',
			'quests.rewardLabel' => 'Base reward',
			'quests.rewardHint' => 'Between 1 and 100 coins',
			'quests.habit' => 'Daily habit',
			'quests.oneTime' => 'One-time quest',
			'quests.titleRequired' => 'Give the quest a title.',
			'quests.deleteConfirm' => 'Delete this quest? Its history stays in the ledger.',
			'quests.streak' => ({required Object n}) => '${n} day streak',
			'quests.best' => ({required Object n}) => 'Best ${n}',
			'quests.logged' => 'LOGGED',
			'quests.complete' => 'Log completion',
			'quests.earn' => ({required Object n}) => '+${n}',
			'quests.filterAll' => 'All',
			'quests.filterHabits' => 'Habits',
			'quests.filterOneTime' => 'One-time',
			'rewards.eyebrow' => 'EXCHANGE',
			'rewards.title' => 'Rewards',
			'rewards.subtitle' => 'Spend coins on things you chose on purpose.',
			'rewards.emptyTitle' => 'Nothing to exchange yet',
			'rewards.emptyBody' => 'Add a reward worth working toward.',
			'rewards.add' => 'Add reward',
			'rewards.newReward' => 'New reward',
			'rewards.titleLabel' => 'Reward name',
			'rewards.costLabel' => 'Coin cost',
			'rewards.costHint' => 'More than zero',
			'rewards.cooldownLabel' => 'Cooldown',
			'rewards.cooldownHint' => 'Optional, in hours',
			'rewards.noCooldown' => 'No cooldown',
			'rewards.titleRequired' => 'Give the reward a name.',
			'rewards.deleteConfirm' => 'Delete this reward? Past purchases stay in the ledger.',
			'rewards.buy' => 'Redeem',
			'rewards.cost' => ({required Object n}) => '${n} coins',
			'rewards.readyAt' => ({required Object date}) => 'Ready ${date}',
			'rewards.needMore' => ({required Object n}) => 'Need ${n} more coins',
			'calendar.eyebrow' => 'LOG',
			'calendar.title' => 'Completion calendar',
			'calendar.subtitle' => 'Every stamped day is a day you showed up.',
			'calendar.emptyDay' => 'No completions recorded this day.',
			'calendar.legendActive' => 'Completed',
			'calendar.legendToday' => 'Today',
			'calendar.monthYear' => ({required Object month, required Object year}) => '${month} ${year}',
			'calendar.completions' => ({required Object n}) => '${n} completed',
			'ledger.eyebrow' => 'AUDIT',
			'ledger.title' => 'Coin ledger',
			'ledger.subtitle' => 'Every coin has a paper trail.',
			'ledger.earned' => 'Earned',
			'ledger.spent' => 'Spent',
			'ledger.freeze' => 'Streak freeze',
			'ledger.filterAll' => 'All',
			'ledger.filterEarned' => 'Earned',
			'ledger.filterSpent' => 'Spent',
			'ledger.filterFreeze' => 'Freezes',
			'ledger.emptyTitle' => 'No entries yet',
			'ledger.emptyBody' => 'Complete a quest to make the first entry.',
			'ledger.balance' => 'Balance',
			'ledger.loadMore' => 'Load more entries',
			'ledger.multiplier' => ({required Object m}) => 'x${m}',
			_ => null,
		};
	}
}
