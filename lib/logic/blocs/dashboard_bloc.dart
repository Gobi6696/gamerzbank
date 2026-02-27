import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/dashboard_models.dart';

// ─── Events ───────────────────────────────────────────────
abstract class DashboardEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class DashboardLoaded extends DashboardEvent {}

class TabChanged extends DashboardEvent {
  final int tabIndex;
  TabChanged(this.tabIndex);
  @override
  List<Object> get props => [tabIndex];
}

class BottomNavChanged extends DashboardEvent {
  final int index;
  BottomNavChanged(this.index);
  @override
  List<Object> get props => [index];
}

// ─── States ───────────────────────────────────────────────
abstract class DashboardState extends Equatable {
  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardReady extends DashboardState {
  final List<GameCategory> categories;
  final List<GameItem> worldOfGbGames;
  final List<FantasyLeague> leagues;
  final List<MatchCard> ongoingMatches;
  final List<MatchCard> upcomingMatches;
  final List<GameItem> pureLuckGames;
  final int selectedLeagueIndex;
  final int selectedMatchTab; // 0=Ongoing, 1=Upcoming
  final int selectedBottomNav;

  DashboardReady({
    required this.categories,
    required this.worldOfGbGames,
    required this.leagues,
    required this.ongoingMatches,
    required this.upcomingMatches,
    required this.pureLuckGames,
    this.selectedLeagueIndex = 0,
    this.selectedMatchTab = 0,
    this.selectedBottomNav = 0,
  });

  DashboardReady copyWith({
    int? selectedLeagueIndex,
    int? selectedMatchTab,
    int? selectedBottomNav,
  }) {
    return DashboardReady(
      categories: categories,
      worldOfGbGames: worldOfGbGames,
      leagues: leagues,
      ongoingMatches: ongoingMatches,
      upcomingMatches: upcomingMatches,
      pureLuckGames: pureLuckGames,
      selectedLeagueIndex: selectedLeagueIndex ?? this.selectedLeagueIndex,
      selectedMatchTab: selectedMatchTab ?? this.selectedMatchTab,
      selectedBottomNav: selectedBottomNav ?? this.selectedBottomNav,
    );
  }

  @override
  List<Object> get props => [
    selectedLeagueIndex,
    selectedMatchTab,
    selectedBottomNav,
  ];
}

// ─── BLoC ─────────────────────────────────────────────────
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<DashboardLoaded>(_onLoaded);
    on<TabChanged>(_onTabChanged);
    on<BottomNavChanged>(_onBottomNavChanged);
  }

  static const _categories = [
    GameCategory(name: 'Card', icon: '🃏', color: 'FF6B6B'),
    GameCategory(name: 'Sports', icon: '⚽', color: '4ECDC4'),
    GameCategory(name: 'Lottery', icon: '🎰', color: 'FFE66D'),
    GameCategory(name: 'Casino', icon: '🎲', color: 'A8E6CF'),
    GameCategory(name: 'Horse', icon: '🐎', color: 'FF8B94'),
  ];

  static const _worldOfGbGames = [
    GameItem(id: 'g1', name: 'Rummy', category: 'card', label: 'Rummy'),
    GameItem(
      id: 'g2',
      name: 'Cricket Games',
      category: 'sports',
      label: 'Cricket',
    ),
    GameItem(id: 'g3', name: 'Lottery', category: 'lottery', label: 'Lottery'),
  ];

  static const _leagues = [
    FantasyLeague(name: 'T20 World Cup', isActive: true),
    FantasyLeague(name: 'IPL'),
    FantasyLeague(name: 'Pro Kabaddi'),
  ];

  static const _ongoingMatches = [
    MatchCard(
      team1Name: 'Mumbai Indians',
      team1Short: 'MI',
      team2Name: 'Chennai Super Kings',
      team2Short: 'CSK',
      date: 'Monday 13 Dec',
      countdown: '08h : 38m',
      isOngoing: true,
    ),
  ];

  static const _upcomingMatches = [
    MatchCard(
      team1Name: 'Royal Challengers',
      team1Short: 'RCB',
      team2Name: 'Kolkata Knight Riders',
      team2Short: 'KKR',
      date: 'Tuesday 14 Dec',
      countdown: '14h : 20m',
      isOngoing: false,
    ),
  ];

  static const _pureLuckGames = [
    GameItem(id: 'pl1', name: 'More Slots', category: 'luck', label: 'Game 01'),
    GameItem(id: 'pl2', name: 'Z-Gaming', category: 'luck', label: 'Game 02'),
    GameItem(
      id: 'pl3',
      name: 'Marbles Lord',
      category: 'luck',
      label: 'Game 03',
    ),
    GameItem(id: 'pl4', name: 'Play Now', category: 'luck', label: 'Game 04'),
    GameItem(id: 'pl5', name: 'Winfinity', category: 'luck', label: 'Game 05'),
    GameItem(
      id: 'pl6',
      name: 'Rich Gaming',
      category: 'luck',
      label: 'Game 06',
    ),
    GameItem(id: 'pl7', name: 'Ezugi', category: 'luck', label: 'Game 07'),
    GameItem(
      id: 'pl8',
      name: 'Vivo Gaming',
      category: 'luck',
      label: 'Game 08',
    ),
  ];

  void _onLoaded(DashboardLoaded event, Emitter<DashboardState> emit) {
    emit(
      DashboardReady(
        categories: _categories,
        worldOfGbGames: _worldOfGbGames,
        leagues: _leagues,
        ongoingMatches: _ongoingMatches,
        upcomingMatches: _upcomingMatches,
        pureLuckGames: _pureLuckGames,
      ),
    );
  }

  void _onTabChanged(TabChanged event, Emitter<DashboardState> emit) {
    if (state is DashboardReady) {
      emit(
        (state as DashboardReady).copyWith(selectedMatchTab: event.tabIndex),
      );
    }
  }

  void _onBottomNavChanged(
    BottomNavChanged event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardReady) {
      emit((state as DashboardReady).copyWith(selectedBottomNav: event.index));
    }
  }
}
