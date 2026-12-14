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
	late final Translations$app$en app = Translations$app$en._(_root);
	late final Translations$error$en error = Translations$error$en._(_root);
	late final Translations$common$en common = Translations$common$en._(_root);
	late final Translations$notification$en notification = Translations$notification$en._(_root);
	late final Translations$completion$en completion = Translations$completion$en._(_root);
	late final Translations$nav$en nav = Translations$nav$en._(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en._(_root);
	late final Translations$today$en today = Translations$today$en._(_root);
	late final Translations$habitDetail$en habitDetail = Translations$habitDetail$en._(_root);
	late final Translations$rewards$en rewards = Translations$rewards$en._(_root);
	late final Translations$newQuest$en newQuest = Translations$newQuest$en._(_root);
	late final Translations$repeat$en repeat = Translations$repeat$en._(_root);
	late final Translations$newReward$en newReward = Translations$newReward$en._(_root);
	late final Translations$iconPicker$en iconPicker = Translations$iconPicker$en._(_root);
	late final Translations$settings$en settings = Translations$settings$en._(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Questify'
	String get name => 'Questify';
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

	/// en: 'This file is not a readable Questify backup.'
	String get invalidBackup => 'This file is not a readable Questify backup.';

	/// en: 'Notifications are off. Enable them in system settings to get reminders.'
	String get notificationsDenied => 'Notifications are off. Enable them in system settings to get reminders.';

	/// en: 'Something went wrong.'
	String get unknown => 'Something went wrong.';
}

// Path: common
class Translations$common$en {
	Translations$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: '{count} coins'
	String coins({required Object count}) => '${count} coins';

	/// en: '+{count}'
	String plusCoins({required Object count}) => '+${count}';

	/// en: 'one-time'
	String get oneTimeSuffix => 'one-time';

	/// en: 'Enter amount'
	String get enterAmount => 'Enter amount';

	/// en: 'Confirm'
	String get confirm => 'Confirm';
}

// Path: notification
class Translations$notification$en {
	Translations$notification$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Questify reminder'
	String get title => 'Questify reminder';

	/// en: 'Tick off today's quests to keep your streaks alive.'
	String get body => 'Tick off today\'s quests to keep your streaks alive.';
}

// Path: completion
class Translations$completion$en {
	Translations$completion$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Complete quest?'
	String get confirmTitle => 'Complete quest?';

	/// en: 'Complete {title} for +{coins} coins?'
	String confirmBody({required Object title, required Object coins}) => 'Complete ${title} for +${coins} coins?';

	/// en: 'Complete'
	String get confirmAction => 'Complete';
}

// Path: nav
class Translations$nav$en {
	Translations$nav$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Rewards'
	String get rewards => 'Rewards';

	/// en: 'Add quest'
	String get addQuest => 'Add quest';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Show me how'
	String get showMeHow => 'Show me how';

	/// en: 'Almost there'
	String get almostThere => 'Almost there';

	/// en: 'Start exploring'
	String get startNone => 'Start exploring';

	/// en: 'Start with 1 habit'
	String get startOne => 'Start with 1 habit';

	/// en: 'Start with {count} habits'
	String startMany({required Object count}) => 'Start with ${count} habits';

	/// en: 'Turn your day into a quest'
	String get step1Title => 'Turn your day into a quest';

	/// en: 'Tick off habits and tasks, earn coins, and spend them on treats you pick yourself.'
	String get step1Body => 'Tick off habits and tasks, earn coins, and spend them on treats you pick yourself.';

	/// en: 'Reward'
	String get step1Reward => 'Reward';

	/// en: '{count} days'
	String step1Days({required Object count}) => '${count} days';

	/// en: 'Streaks make every check-off worth more'
	String get step2Title => 'Streaks make every check-off worth more';

	/// en: 'Keep a habit going and its reward climbs: 3, 7 and 14 in a row unlock up to ×1.5. Days off never break it.'
	String get step2Body => 'Keep a habit going and its reward climbs: 3, 7 and 14 in a row unlock up to ×1.5. Days off never break it.';

	/// en: 'Start'
	String get ladderStart => 'Start';

	/// en: '3 in a row'
	String get ladder3 => '3 in a row';

	/// en: '7 in a row'
	String get ladder7 => '7 in a row';

	/// en: '14 in a row'
	String get ladder14 => '14 in a row';

	/// en: 'Habits repeat, tasks pay once'
	String get step3Title => 'Habits repeat, tasks pay once';

	/// en: 'Habits come back on your schedule. One-time tasks pay a flat reward. Both fill your coin purse.'
	String get step3Body => 'Habits come back on your schedule. One-time tasks pay a flat reward. Both fill your coin purse.';

	/// en: 'Habit · every day'
	String get step3HabitEveryDay => 'Habit · every day';

	/// en: 'Task · once'
	String get step3TaskOnce => 'Task · once';

	/// en: '+{count} today'
	String step3EarnedToday({required Object count}) => '+${count} today';

	/// en: 'Renew passport'
	String get step3Passport => 'Renew passport';

	/// en: 'Fancy coffee'
	String get step4Coffee => 'Fancy coffee';

	/// en: 'Weekend getaway'
	String get step4Trip => 'Weekend getaway';

	/// en: 'Spend coins on rewards you choose'
	String get step4Title => 'Spend coins on rewards you choose';

	/// en: 'Set your own treats and big goals, from a coffee to a weekend away, and claim them once you've earned them.'
	String get step4Body => 'Set your own treats and big goals, from a coffee to a weekend away, and claim them once you\'ve earned them.';

	/// en: 'Get'
	String get step4Get => 'Get';

	/// en: 'Pick your first habits'
	String get step5Title => 'Pick your first habits';

	/// en: 'Choose a few to start with. You can edit them or add your own any time.'
	String get step5Body => 'Choose a few to start with. You can edit them or add your own any time.';

	/// en: 'Morning run'
	String get starterRun => 'Morning run';

	/// en: 'Drink 2L water'
	String get starterWater => 'Drink 2L water';

	/// en: 'Read 20 pages'
	String get starterRead => 'Read 20 pages';

	/// en: 'Meditate 10 min'
	String get starterMeditate => 'Meditate 10 min';

	/// en: 'In bed by 11'
	String get starterBed => 'In bed by 11';

	/// en: 'Journal'
	String get starterJournal => 'Journal';
}

// Path: today
class Translations$today$en {
	Translations$today$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get title => 'Today';

	/// en: 'Best streak: {count} days'
	String bestStreak({required Object count}) => 'Best streak: ${count} days';

	/// en: 'Habits'
	String get habits => 'Habits';

	/// en: 'Streaks pay up to ×1.5'
	String get habitsTrailing => 'Streaks pay up to ×1.5';

	/// en: 'One-time tasks'
	String get oneTime => 'One-time tasks';

	/// en: 'Flat reward'
	String get oneTimeTrailing => 'Flat reward';

	/// en: 'Nothing due today'
	String get emptyTitle => 'Nothing due today';

	/// en: 'Tap + to add a quest and it will show up here.'
	String get emptyBody => 'Tap + to add a quest and it will show up here.';

	/// en: 'Add a quest'
	String get addFirst => 'Add a quest';

	/// en: '{count} left to go'
	String leftToGo({required Object count}) => '${count} left to go';

	/// en: 'All done. Legend!'
	String get allDone => 'All done. Legend!';

	/// en: 'Let's get going'
	String get getGoing => 'Let\'s get going';

	/// en: '+{count} coins earned today'
	String earnedToday({required Object count}) => '+${count} coins earned today';

	/// en: 'Due {date}'
	String due({required Object date}) => 'Due ${date}';

	/// en: 'Done today'
	String get doneToday => 'Done today';

	/// en: 'No due date'
	String get noDueDate => 'No due date';

	/// en: 'Settings'
	String get settings => 'Settings';
}

// Path: habitDetail
class Translations$habitDetail$en {
	Translations$habitDetail$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{count}-day streak'
	String streakDays({required Object count}) => '${count}-day streak';

	/// en: 'Max bonus unlocked · ×1.5'
	String get maxBonus => 'Max bonus unlocked · ×1.5';

	/// en: 'Streak bonus · ×{multiplier}'
	String bonusActive({required Object multiplier}) => 'Streak bonus · ×${multiplier}';

	/// en: 'Streak multiplier'
	String get multiplierTitle => 'Streak multiplier';

	/// en: 'Day 0'
	String get day0 => 'Day 0';

	/// en: 'Day 3'
	String get day3 => 'Day 3';

	/// en: 'Day 7'
	String get day7 => 'Day 7';

	/// en: 'Day 14'
	String get day14 => 'Day 14';

	/// en: 'base'
	String get base => 'base';

	/// en: 'streak'
	String get streakWord => 'streak';

	/// en: 'coins per run'
	String get coinsPerRun => 'coins per run';

	/// en: 'coins per task'
	String get coinsPerTask => 'coins per task';

	/// en: 'Last 4 weeks'
	String get last4Weeks => 'Last 4 weeks';

	/// en: 'Best: {count} days'
	String best({required Object count}) => 'Best: ${count} days';

	/// en: 'Done today · +{count} coins'
	String doneTodayCoins({required Object count}) => 'Done today · +${count} coins';

	/// en: 'Complete · +{count} coins'
	String completeCoins({required Object count}) => 'Complete · +${count} coins';

	/// en: 'Edit quest'
	String get editQuest => 'Edit quest';

	/// en: 'Back'
	String get back => 'Back';
}

// Path: rewards
class Translations$rewards$en {
	Translations$rewards$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rewards'
	String get title => 'Rewards';

	/// en: 'You have'
	String get youHave => 'You have';

	/// en: 'Treat yourself'
	String get treatYourself => 'Treat yourself';

	/// en: 'Rewards you set'
	String get trailing => 'Rewards you set';

	/// en: 'Add your own reward'
	String get addOwn => 'Add your own reward';

	/// en: 'No rewards yet'
	String get emptyTitle => 'No rewards yet';

	/// en: 'Add a treat worth earning coins for.'
	String get emptyBody => 'Add a treat worth earning coins for.';

	/// en: 'Get'
	String get get => 'Get';
}

// Path: newQuest
class Translations$newQuest$en {
	Translations$newQuest$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New quest'
	String get title => 'New quest';

	/// en: 'Edit quest'
	String get editTitle => 'Edit quest';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Habit'
	String get habit => 'Habit';

	/// en: 'Repeats, builds a streak'
	String get habitHint => 'Repeats, builds a streak';

	/// en: 'One-time task'
	String get oneTime => 'One-time task';

	/// en: 'Do it once, get paid'
	String get oneTimeHint => 'Do it once, get paid';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'e.g. Morning run'
	String get nameHint => 'e.g. Morning run';

	/// en: 'Base reward'
	String get baseReward => 'Base reward';

	/// en: 'Decrease reward'
	String get decreaseReward => 'Decrease reward';

	/// en: 'Increase reward'
	String get increaseReward => 'Increase reward';

	/// en: 'Repeats'
	String get repeats => 'Repeats';

	/// en: 'Daily'
	String get daily => 'Daily';

	/// en: 'Weekdays'
	String get weekdays => 'Weekdays';

	/// en: 'Weekly'
	String get weekly => 'Weekly';

	/// en: 'Custom'
	String get custom => 'Custom';

	/// en: 'Mon–Fri. Weekends never break the streak.'
	String get weekdaysHint => 'Mon–Fri. Weekends never break the streak.';

	/// en: 'Streaks count scheduled days only.'
	String get customHint => 'Streaks count scheduled days only.';

	/// en: 'Due date'
	String get dueDate => 'Due date';

	/// en: 'Pick a due date'
	String get pickDueDate => 'Pick a due date';

	/// en: 'Streak bonus: what this habit pays'
	String get streakBonusTitle => 'Streak bonus: what this habit pays';

	/// en: 'Create habit'
	String get createHabit => 'Create habit';

	/// en: 'Create task'
	String get createTask => 'Create task';

	/// en: 'Save changes'
	String get saveChanges => 'Save changes';

	/// en: 'Give the quest a title.'
	String get titleRequired => 'Give the quest a title.';

	/// en: '14+'
	String get ladder14Plus => '14+';

	/// en: 'Delete quest'
	String get deleteQuest => 'Delete quest';

	/// en: 'Delete this quest? Its history stays in the ledger.'
	String get deleteConfirm => 'Delete this quest? Its history stays in the ledger.';

	/// en: 'Keep'
	String get keep => 'Keep';
}

// Path: repeat
class Translations$repeat$en {
	Translations$repeat$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Repeat'
	String get title => 'Repeat';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Frequency'
	String get frequency => 'Frequency';

	/// en: 'Daily'
	String get daily => 'Daily';

	/// en: 'Weekly'
	String get weekly => 'Weekly';

	/// en: 'Monthly'
	String get monthly => 'Monthly';

	/// en: 'Yearly'
	String get yearly => 'Yearly';

	/// en: 'Every'
	String get every => 'Every';

	/// en: 'day'
	String get unitDayOne => 'day';

	/// en: '{count} days'
	String unitDayMany({required Object count}) => '${count} days';

	/// en: 'week'
	String get unitWeekOne => 'week';

	/// en: '{count} weeks'
	String unitWeekMany({required Object count}) => '${count} weeks';

	/// en: 'month'
	String get unitMonthOne => 'month';

	/// en: '{count} months'
	String unitMonthMany({required Object count}) => '${count} months';

	/// en: 'year'
	String get unitYearOne => 'year';

	/// en: '{count} years'
	String unitYearMany({required Object count}) => '${count} years';

	/// en: 'On these days'
	String get onTheseDays => 'On these days';

	/// en: 'Ends'
	String get ends => 'Ends';

	/// en: 'Never'
	String get never => 'Never';

	/// en: 'On {date}'
	String onDate({required Object date}) => 'On ${date}';

	/// en: 'After {count} times'
	String afterTimes({required Object count}) => 'After ${count} times';

	/// en: 'Every {interval} {unit}'
	String summaryEvery({required Object interval, required Object unit}) => 'Every ${interval} ${unit}';

	/// en: 'on {days}'
	String summaryOnDays({required Object days}) => 'on ${days}';

	/// en: '{count} times'
	String summaryTimes({required Object count}) => '${count} times';

	/// en: 'until {date}'
	String summaryUntil({required Object date}) => 'until ${date}';

	/// en: 'Next:'
	String get nextLabel => 'Next:';

	/// en: 'Streaks count scheduled days only. Days off never break your streak.'
	String get note => 'Streaks count scheduled days only. Days off never break your streak.';

	/// en: 'Decrease interval'
	String get decreaseInterval => 'Decrease interval';

	/// en: 'Increase interval'
	String get increaseInterval => 'Increase interval';

	/// en: 'Decrease count'
	String get decreaseCount => 'Decrease count';

	/// en: 'Increase count'
	String get increaseCount => 'Increase count';
}

// Path: newReward
class Translations$newReward$en {
	Translations$newReward$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New reward'
	String get title => 'New reward';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'PREVIEW'
	String get preview => 'PREVIEW';

	/// en: 'Your reward'
	String get previewName => 'Your reward';

	/// en: '{price} coins · repeatable'
	String previewMetaRepeatable({required Object price}) => '${price} coins · repeatable';

	/// en: '{price} coins · one-time'
	String previewMetaOnce({required Object price}) => '${price} coins · one-time';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'e.g. Fancy coffee'
	String get nameHint => 'e.g. Fancy coffee';

	/// en: 'Icon & color'
	String get iconColor => 'Icon & color';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Price'
	String get price => 'Price';

	/// en: 'Lower price'
	String get decreasePrice => 'Lower price';

	/// en: 'Raise price'
	String get increasePrice => 'Raise price';

	/// en: 'Complete quests to earn coins, then price your treats.'
	String get paceUnknown => 'Complete quests to earn coins, then price your treats.';

	/// en: 'About 1 day of quests at your pace (~{perDay} coins/day)'
	String paceOneDay({required Object perDay}) => 'About 1 day of quests at your pace (~${perDay} coins/day)';

	/// en: 'About {days} days of quests at your pace (~{perDay} coins/day)'
	String paceDays({required Object days, required Object perDay}) => 'About ${days} days of quests at your pace (~${perDay} coins/day)';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Treat'
	String get treat => 'Treat';

	/// en: 'Claim it again and again'
	String get treatHint => 'Claim it again and again';

	/// en: 'Goal'
	String get goal => 'Goal';

	/// en: 'One-time, then archived'
	String get goalHint => 'One-time, then archived';

	/// en: 'Add reward'
	String get addReward => 'Add reward';

	/// en: 'Give the reward a name.'
	String get titleRequired => 'Give the reward a name.';

	/// en: 'Get'
	String get get => 'Get';
}

// Path: iconPicker
class Translations$iconPicker$en {
	Translations$iconPicker$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Choose an icon'
	String get title => 'Choose an icon';

	/// en: 'Search: cake, travel, sleep...'
	String get searchHint => 'Search: cake, travel, sleep...';

	/// en: '{count} icons'
	String iconsCount({required Object count}) => '${count} icons';

	/// en: 'No icons match your search.'
	String get noResults => 'No icons match your search.';

	/// en: 'Close icon picker'
	String get close => 'Close icon picker';
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Theme'
	String get theme => 'Theme';

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';

	/// en: 'System'
	String get system => 'System';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'English'
	String get english => 'English';

	/// en: 'Español'
	String get spanish => 'Español';

	/// en: 'Your data'
	String get yourData => 'Your data';

	/// en: 'Export'
	String get export => 'Export';

	/// en: 'Last export {date}'
	String lastExport({required Object date}) => 'Last export ${date}';

	/// en: 'No exports yet'
	String get neverExported => 'No exports yet';

	/// en: 'One JSON file with your habits, tasks, rewards, coins and full completion history.'
	String get exportBody => 'One JSON file with your habits, tasks, rewards, coins and full completion history.';

	/// en: 'Export JSON backup'
	String get exportButton => 'Export JSON backup';

	/// en: 'Import'
	String get import => 'Import';

	/// en: 'Questify backup (.json)'
	String get importSubtitle => 'Questify backup (.json)';

	/// en: 'Merge'
	String get merge => 'Merge';

	/// en: 'Replace all'
	String get replaceAll => 'Replace all';

	/// en: 'Adds new items, skips duplicates. Coins stay.'
	String get mergeHint => 'Adds new items, skips duplicates. Coins stay.';

	/// en: 'Deletes current data, then restores the backup.'
	String get replaceHint => 'Deletes current data, then restores the backup.';

	/// en: 'Choose file...'
	String get chooseFile => 'Choose file...';

	/// en: 'Backup exported.'
	String get exportDone => 'Backup exported.';

	/// en: 'Export failed. Please try again.'
	String get exportFailed => 'Export failed. Please try again.';

	/// en: 'Imported {count} records.'
	String importDone({required Object count}) => 'Imported ${count} records.';

	/// en: '{count} streak freezes left'
	String freezeCharges({required Object count}) => '${count} streak freezes left';

	/// en: 'Daily reminder'
	String get reminder => 'Daily reminder';

	/// en: 'A daily nudge at {time} to tick off today's quests.'
	String reminderBody({required Object time}) => 'A daily nudge at ${time} to tick off today\'s quests.';

	/// en: 'Time'
	String get reminderTime => 'Time';

	/// en: 'Notification settings'
	String get openNotificationSettings => 'Notification settings';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Questify',
			'error.insufficientBalance' => ({required Object need, required Object have}) => 'Need ${need} coins, only have ${have}.',
			'error.rewardOnCooldown' => ({required Object availableAt}) => 'On cooldown until ${availableAt}.',
			'error.taskAlreadyCompleted' => 'This task has already been completed.',
			'error.habitAlreadyCompletedToday' => 'Habit already completed today.',
			'error.noFreezeCharges' => 'No streak freezes left.',
			'error.invalidBaseReward' => ({required Object min, required Object max}) => 'Task reward must be between ${min} and ${max}.',
			'error.invalidRewardCost' => 'Reward cost must be greater than zero.',
			'error.invalidBackup' => 'This file is not a readable Questify backup.',
			'error.notificationsDenied' => 'Notifications are off. Enable them in system settings to get reminders.',
			'error.unknown' => 'Something went wrong.',
			'common.cancel' => 'Cancel',
			'common.close' => 'Close',
			'common.back' => 'Back',
			'common.done' => 'Done',
			'common.edit' => 'Edit',
			'common.delete' => 'Delete',
			'common.save' => 'Save',
			'common.retry' => 'Retry',
			'common.coins' => ({required Object count}) => '${count} coins',
			'common.plusCoins' => ({required Object count}) => '+${count}',
			'common.oneTimeSuffix' => 'one-time',
			'common.enterAmount' => 'Enter amount',
			'common.confirm' => 'Confirm',
			'notification.title' => 'Questify reminder',
			'notification.body' => 'Tick off today\'s quests to keep your streaks alive.',
			'completion.confirmTitle' => 'Complete quest?',
			'completion.confirmBody' => ({required Object title, required Object coins}) => 'Complete ${title} for +${coins} coins?',
			'completion.confirmAction' => 'Complete',
			'nav.today' => 'Today',
			'nav.rewards' => 'Rewards',
			'nav.addQuest' => 'Add quest',
			'onboarding.skip' => 'Skip',
			'onboarding.next' => 'Next',
			'onboarding.showMeHow' => 'Show me how',
			'onboarding.almostThere' => 'Almost there',
			'onboarding.startNone' => 'Start exploring',
			'onboarding.startOne' => 'Start with 1 habit',
			'onboarding.startMany' => ({required Object count}) => 'Start with ${count} habits',
			'onboarding.step1Title' => 'Turn your day into a quest',
			'onboarding.step1Body' => 'Tick off habits and tasks, earn coins, and spend them on treats you pick yourself.',
			'onboarding.step1Reward' => 'Reward',
			'onboarding.step1Days' => ({required Object count}) => '${count} days',
			'onboarding.step2Title' => 'Streaks make every check-off worth more',
			'onboarding.step2Body' => 'Keep a habit going and its reward climbs: 3, 7 and 14 in a row unlock up to ×1.5. Days off never break it.',
			'onboarding.ladderStart' => 'Start',
			'onboarding.ladder3' => '3 in a row',
			'onboarding.ladder7' => '7 in a row',
			'onboarding.ladder14' => '14 in a row',
			'onboarding.step3Title' => 'Habits repeat, tasks pay once',
			'onboarding.step3Body' => 'Habits come back on your schedule. One-time tasks pay a flat reward. Both fill your coin purse.',
			'onboarding.step3HabitEveryDay' => 'Habit · every day',
			'onboarding.step3TaskOnce' => 'Task · once',
			'onboarding.step3EarnedToday' => ({required Object count}) => '+${count} today',
			'onboarding.step3Passport' => 'Renew passport',
			'onboarding.step4Coffee' => 'Fancy coffee',
			'onboarding.step4Trip' => 'Weekend getaway',
			'onboarding.step4Title' => 'Spend coins on rewards you choose',
			'onboarding.step4Body' => 'Set your own treats and big goals, from a coffee to a weekend away, and claim them once you\'ve earned them.',
			'onboarding.step4Get' => 'Get',
			'onboarding.step5Title' => 'Pick your first habits',
			'onboarding.step5Body' => 'Choose a few to start with. You can edit them or add your own any time.',
			'onboarding.starterRun' => 'Morning run',
			'onboarding.starterWater' => 'Drink 2L water',
			'onboarding.starterRead' => 'Read 20 pages',
			'onboarding.starterMeditate' => 'Meditate 10 min',
			'onboarding.starterBed' => 'In bed by 11',
			'onboarding.starterJournal' => 'Journal',
			'today.title' => 'Today',
			'today.bestStreak' => ({required Object count}) => 'Best streak: ${count} days',
			'today.habits' => 'Habits',
			'today.habitsTrailing' => 'Streaks pay up to ×1.5',
			'today.oneTime' => 'One-time tasks',
			'today.oneTimeTrailing' => 'Flat reward',
			'today.emptyTitle' => 'Nothing due today',
			'today.emptyBody' => 'Tap + to add a quest and it will show up here.',
			'today.addFirst' => 'Add a quest',
			'today.leftToGo' => ({required Object count}) => '${count} left to go',
			'today.allDone' => 'All done. Legend!',
			'today.getGoing' => 'Let\'s get going',
			'today.earnedToday' => ({required Object count}) => '+${count} coins earned today',
			'today.due' => ({required Object date}) => 'Due ${date}',
			'today.doneToday' => 'Done today',
			'today.noDueDate' => 'No due date',
			'today.settings' => 'Settings',
			'habitDetail.streakDays' => ({required Object count}) => '${count}-day streak',
			'habitDetail.maxBonus' => 'Max bonus unlocked · ×1.5',
			'habitDetail.bonusActive' => ({required Object multiplier}) => 'Streak bonus · ×${multiplier}',
			'habitDetail.multiplierTitle' => 'Streak multiplier',
			'habitDetail.day0' => 'Day 0',
			'habitDetail.day3' => 'Day 3',
			'habitDetail.day7' => 'Day 7',
			'habitDetail.day14' => 'Day 14',
			'habitDetail.base' => 'base',
			'habitDetail.streakWord' => 'streak',
			'habitDetail.coinsPerRun' => 'coins per run',
			'habitDetail.coinsPerTask' => 'coins per task',
			'habitDetail.last4Weeks' => 'Last 4 weeks',
			'habitDetail.best' => ({required Object count}) => 'Best: ${count} days',
			'habitDetail.doneTodayCoins' => ({required Object count}) => 'Done today · +${count} coins',
			'habitDetail.completeCoins' => ({required Object count}) => 'Complete · +${count} coins',
			'habitDetail.editQuest' => 'Edit quest',
			'habitDetail.back' => 'Back',
			'rewards.title' => 'Rewards',
			'rewards.youHave' => 'You have',
			'rewards.treatYourself' => 'Treat yourself',
			'rewards.trailing' => 'Rewards you set',
			'rewards.addOwn' => 'Add your own reward',
			'rewards.emptyTitle' => 'No rewards yet',
			'rewards.emptyBody' => 'Add a treat worth earning coins for.',
			'rewards.get' => 'Get',
			'newQuest.title' => 'New quest',
			'newQuest.editTitle' => 'Edit quest',
			'newQuest.close' => 'Close',
			'newQuest.habit' => 'Habit',
			'newQuest.habitHint' => 'Repeats, builds a streak',
			'newQuest.oneTime' => 'One-time task',
			'newQuest.oneTimeHint' => 'Do it once, get paid',
			'newQuest.name' => 'Name',
			'newQuest.nameHint' => 'e.g. Morning run',
			'newQuest.baseReward' => 'Base reward',
			'newQuest.decreaseReward' => 'Decrease reward',
			'newQuest.increaseReward' => 'Increase reward',
			'newQuest.repeats' => 'Repeats',
			'newQuest.daily' => 'Daily',
			'newQuest.weekdays' => 'Weekdays',
			'newQuest.weekly' => 'Weekly',
			'newQuest.custom' => 'Custom',
			'newQuest.weekdaysHint' => 'Mon–Fri. Weekends never break the streak.',
			'newQuest.customHint' => 'Streaks count scheduled days only.',
			'newQuest.dueDate' => 'Due date',
			'newQuest.pickDueDate' => 'Pick a due date',
			'newQuest.streakBonusTitle' => 'Streak bonus: what this habit pays',
			'newQuest.createHabit' => 'Create habit',
			'newQuest.createTask' => 'Create task',
			'newQuest.saveChanges' => 'Save changes',
			'newQuest.titleRequired' => 'Give the quest a title.',
			'newQuest.ladder14Plus' => '14+',
			'newQuest.deleteQuest' => 'Delete quest',
			'newQuest.deleteConfirm' => 'Delete this quest? Its history stays in the ledger.',
			'newQuest.keep' => 'Keep',
			'repeat.title' => 'Repeat',
			'repeat.done' => 'Done',
			'repeat.back' => 'Back',
			'repeat.frequency' => 'Frequency',
			'repeat.daily' => 'Daily',
			'repeat.weekly' => 'Weekly',
			'repeat.monthly' => 'Monthly',
			'repeat.yearly' => 'Yearly',
			'repeat.every' => 'Every',
			'repeat.unitDayOne' => 'day',
			'repeat.unitDayMany' => ({required Object count}) => '${count} days',
			'repeat.unitWeekOne' => 'week',
			'repeat.unitWeekMany' => ({required Object count}) => '${count} weeks',
			'repeat.unitMonthOne' => 'month',
			'repeat.unitMonthMany' => ({required Object count}) => '${count} months',
			'repeat.unitYearOne' => 'year',
			'repeat.unitYearMany' => ({required Object count}) => '${count} years',
			'repeat.onTheseDays' => 'On these days',
			'repeat.ends' => 'Ends',
			'repeat.never' => 'Never',
			'repeat.onDate' => ({required Object date}) => 'On ${date}',
			'repeat.afterTimes' => ({required Object count}) => 'After ${count} times',
			'repeat.summaryEvery' => ({required Object interval, required Object unit}) => 'Every ${interval} ${unit}',
			'repeat.summaryOnDays' => ({required Object days}) => 'on ${days}',
			'repeat.summaryTimes' => ({required Object count}) => '${count} times',
			'repeat.summaryUntil' => ({required Object date}) => 'until ${date}',
			'repeat.nextLabel' => 'Next:',
			'repeat.note' => 'Streaks count scheduled days only. Days off never break your streak.',
			'repeat.decreaseInterval' => 'Decrease interval',
			'repeat.increaseInterval' => 'Increase interval',
			'repeat.decreaseCount' => 'Decrease count',
			'repeat.increaseCount' => 'Increase count',
			'newReward.title' => 'New reward',
			'newReward.close' => 'Close',
			'newReward.preview' => 'PREVIEW',
			'newReward.previewName' => 'Your reward',
			'newReward.previewMetaRepeatable' => ({required Object price}) => '${price} coins · repeatable',
			'newReward.previewMetaOnce' => ({required Object price}) => '${price} coins · one-time',
			'newReward.name' => 'Name',
			'newReward.nameHint' => 'e.g. Fancy coffee',
			'newReward.iconColor' => 'Icon & color',
			'newReward.more' => 'More',
			'newReward.price' => 'Price',
			'newReward.decreasePrice' => 'Lower price',
			'newReward.increasePrice' => 'Raise price',
			'newReward.paceUnknown' => 'Complete quests to earn coins, then price your treats.',
			'newReward.paceOneDay' => ({required Object perDay}) => 'About 1 day of quests at your pace (~${perDay} coins/day)',
			'newReward.paceDays' => ({required Object days, required Object perDay}) => 'About ${days} days of quests at your pace (~${perDay} coins/day)',
			'newReward.type' => 'Type',
			'newReward.treat' => 'Treat',
			'newReward.treatHint' => 'Claim it again and again',
			'newReward.goal' => 'Goal',
			'newReward.goalHint' => 'One-time, then archived',
			'newReward.addReward' => 'Add reward',
			'newReward.titleRequired' => 'Give the reward a name.',
			'newReward.get' => 'Get',
			'iconPicker.title' => 'Choose an icon',
			'iconPicker.searchHint' => 'Search: cake, travel, sleep...',
			'iconPicker.iconsCount' => ({required Object count}) => '${count} icons',
			'iconPicker.noResults' => 'No icons match your search.',
			'iconPicker.close' => 'Close icon picker',
			'settings.title' => 'Settings',
			'settings.back' => 'Back',
			'settings.theme' => 'Theme',
			'settings.light' => 'Light',
			'settings.dark' => 'Dark',
			'settings.system' => 'System',
			'settings.language' => 'Language',
			'settings.english' => 'English',
			'settings.spanish' => 'Español',
			'settings.yourData' => 'Your data',
			'settings.export' => 'Export',
			'settings.lastExport' => ({required Object date}) => 'Last export ${date}',
			'settings.neverExported' => 'No exports yet',
			'settings.exportBody' => 'One JSON file with your habits, tasks, rewards, coins and full completion history.',
			'settings.exportButton' => 'Export JSON backup',
			'settings.import' => 'Import',
			'settings.importSubtitle' => 'Questify backup (.json)',
			'settings.merge' => 'Merge',
			'settings.replaceAll' => 'Replace all',
			'settings.mergeHint' => 'Adds new items, skips duplicates. Coins stay.',
			'settings.replaceHint' => 'Deletes current data, then restores the backup.',
			'settings.chooseFile' => 'Choose file...',
			'settings.exportDone' => 'Backup exported.',
			'settings.exportFailed' => 'Export failed. Please try again.',
			'settings.importDone' => ({required Object count}) => 'Imported ${count} records.',
			'settings.freezeCharges' => ({required Object count}) => '${count} streak freezes left',
			'settings.reminder' => 'Daily reminder',
			'settings.reminderBody' => ({required Object time}) => 'A daily nudge at ${time} to tick off today\'s quests.',
			'settings.reminderTime' => 'Time',
			'settings.openNotificationSettings' => 'Notification settings',
			_ => null,
		};
	}
}
