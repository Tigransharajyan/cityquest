/// Every user-facing text of the app in one place.
///
/// Keeping strings here (instead of inside widgets) makes the UI code
/// shorter and lets the team proof-read all Armenian texts in one file.
abstract final class AppStrings {
  // General
  static const appName = 'CityQuest';
  static const cityName = 'Երևան, Հայաստան';
  static const loadingError = 'Չհաջողվեց բեռնել տվյալները';
  static const loadingErrorHint =
      'Փորձիր կրկին։ Եթե սխալը կրկնվի, վերագործարկիր հավելվածը։';
  static const retry = 'Կրկին փորձել';
  static const cancel = 'Չեղարկել';
  static const undo = 'Վերադարձնել';
  static const details = 'Մանրամասներ';
  static const linkError = 'Չհաջողվեց բացել հղումը';

  // Navigation tabs
  static const tabExplore = 'Վայրեր';
  static const tabCategories = 'Կատեգորիաներ';
  static const tabQuests = 'Առաջադրանքներ';
  static const tabFavorites = 'Ընտրյալներ';

  // Home
  static const homeTitle = 'Բացահայտիր\nԵրևանը';
  static const searchHint = 'Որոնել վայր կամ հասցե';
  static const clearSearch = 'Մաքրել որոնումը';
  static const allCategories = 'Բոլորը';
  static const placeOfTheDay = 'Օրվա վայրը';
  static const allPlaces = 'Բոլոր վայրերը';
  static const searchResults = 'Որոնման արդյունքներ';
  static const nothingFound = 'Ոչինչ չի գտնվել';
  static const nothingFoundHint =
      'Փորձիր այլ բառ կամ ընտրիր մեկ ուրիշ կատեգորիա։';
  static const clearFilters = 'Մաքրել ֆիլտրերը';
  static const aboutApp = 'Հավելվածի մասին';

  // Categories
  static const categoriesTitle = 'Կատեգորիաներ';
  static const categoriesSubtitle = 'Ընտրիր, թե ինչ ես ուզում տեսնել այսօր';

  // Place details
  static const yearBuilt = 'Տարեթիվ';
  static const openingHours = 'Աշխատաժամ';
  static const entryFee = 'Մուտք';
  static const address = 'Հասցե';
  static const openInMaps = 'Բացել քարտեզում';
  static const aboutPlace = 'Վայրի մասին';
  static const facts = 'Հետաքրքիր փաստեր';
  static const relatedQuests = 'Առաջադրանքներ այս վայրով';
  static const photoBy = 'Լուսանկար՝';
  static const placeNotFound = 'Վայրը չի գտնվել';

  // Favorites
  static const favoritesTitle = 'Ընտրյալներ';
  static const favoritesEmptyTitle = 'Դեռ ընտրյալներ չկան';
  static const favoritesEmptyText =
      'Սեղմիր սրտիկի նշանը ցանկացած վայրի վրա, և այն կհայտնվի այստեղ։';
  static const explorePlaces = 'Բացահայտել վայրերը';
  static const addToFavorites = 'Ավելացնել ընտրյալներին';
  static const removeFromFavorites = 'Հեռացնել ընտրյալներից';
  static const addedToFavorites = 'Ավելացվեց ընտրյալներին';
  static const removedFromFavorites = 'Հեռացվեց ընտրյալներից';

  // Quests
  static const questsTitle = 'Առաջադրանքներ';
  static const questsSubtitle =
      'Այցելիր վայրերը, պատասխանիր հարցերին և հավաքիր միավորներ';
  static const yourPoints = 'Քո միավորները';
  static const allQuests = 'Բոլոր առաջադրանքները';
  static const maxLevelReached = 'Դու հասել ես ամենաբարձր մակարդակին';
  static const questTip = 'Պատասխանները կգտնես վայրերի նկարագրություններում։';
  static const readAboutPlace = 'Կարդալ վայրի մասին';
  static const correctAnswer = 'Ճիշտ է';
  static const wrongAnswer = 'Սխալ է, փորձիր նորից';
  static const hint = 'Հուշում';
  static const completed = 'Ավարտված';
  static const start = 'Սկսել';
  static const questNotFound = 'Առաջադրանքը չի գտնվել';
  static const questCompletedTitle = 'Շնորհավորում ենք';
  static const questCompletedAction = 'Հիանալի';
  static const restartQuest = 'Սկսել նորից';
  static const restartQuestTitle = 'Սկսե՞լ նորից';
  static const restartQuestText =
      'Այս առաջադրանքի պատասխանները կջնջվեն, իսկ միավորները՝ կհանվեն։';

  // Difficulty
  static const difficultyEasy = 'Հեշտ';
  static const difficultyMedium = 'Միջին';
  static const difficultyHard = 'Բարդ';

  // Explorer levels
  static const levelNovice = 'Սկսնակ';
  static const levelTraveler = 'Ճանապարհորդ';
  static const levelExplorer = 'Հետազոտող';
  static const levelExpert = 'Երևանի գիտակ';

  // About
  static const aboutText =
      'CityQuest-ն օգնում է բացահայտել Երևանի հետաքրքիր վայրերը, '
      'ծանոթանալ դրանց պատմությանը և քաղաքը ճանաչել խաղային '
      'առաջադրանքների միջոցով։';
  static const technologies = 'Տեխնոլոգիաներ և գրադարաններ';
  static const photoCredits = 'Լուսանկարների հեղինակներ';
  static const fontCredits = 'Տառատեսակ';
  static const textSources = 'Տեքստերի աղբյուրներ';
  static const textSourcesText =
      'Վայրերի նկարագրությունները կազմված են Վիքիպեդիայի '
      '(hy.wikipedia.org, en.wikipedia.org) նյութերի հիման վրա։';
  static const teamCredit = 'Խումբ 4 · Մոբայլ տեխնոլոգիաների կիրառում';

  /// Text like "4 վայր".
  ///
  /// @param count number of places
  /// @return formatted label
  static String placesCount(int count) => '$count վայր';

  /// Text like "4 կանգառ" (number of quest stops).
  ///
  /// @param count number of quest steps
  /// @return formatted label
  static String stopsCount(int count) => '$count կանգառ';

  /// Text like "90 րոպե".
  ///
  /// @param minutes estimated duration
  /// @return formatted label
  static String minutes(int minutes) => '$minutes րոպե';

  /// Text like "40 միավոր".
  ///
  /// @param points amount of points
  /// @return formatted label
  static String points(int points) => '$points միավոր';

  /// Text like "Կանգառ 2 / 4".
  ///
  /// @param number 1-based step number
  /// @param total total number of steps
  /// @return formatted label
  static String stepOf(int number, int total) => 'Կանգառ $number / $total';

  /// Text like "2 / 5 առաջադրանք".
  ///
  /// @param done completed quests
  /// @param total all quests
  /// @return formatted label
  static String questsDone(int done, int total) => '$done / $total առաջադրանք';

  /// Text shown under the level progress bar.
  ///
  /// @param pointsLeft points still needed for the next level
  /// @param nextLevel title of the next level
  /// @return formatted label
  static String toNextLevel(int pointsLeft, String nextLevel) =>
      'Եվս $pointsLeft միավոր՝ «$nextLevel» դառնալու համար';

  /// Congratulation text in the "quest completed" sheet.
  ///
  /// @param questTitle title of the finished quest
  /// @return formatted message
  static String questCompletedText(String questTitle) =>
      'Դու ավարտեցիր «$questTitle» առաջադրանքը։';
}
