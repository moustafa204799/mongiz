import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/calendar_service.dart';

// States
class CalendarState {
  final bool isSigningIn;
  final bool isSignedIn;
  final bool isSyncing;
  final int importedCount;
  final String? errorMessage;
  final String? userName;

  CalendarState({
    this.isSigningIn = false,
    this.isSignedIn = false,
    this.isSyncing = false,
    this.importedCount = 0,
    this.errorMessage,
    this.userName,
  });

  CalendarState copyWith({
    bool? isSigningIn,
    bool? isSignedIn,
    bool? isSyncing,
    int? importedCount,
    String? errorMessage,
    String? userName,
  }) {
    return CalendarState(
      isSigningIn: isSigningIn ?? this.isSigningIn,
      isSignedIn: isSignedIn ?? this.isSignedIn,
      isSyncing: isSyncing ?? this.isSyncing,
      importedCount: importedCount ?? this.importedCount,
      errorMessage: errorMessage, // Reset error if not explicitly passed
      userName: userName ?? this.userName,
    );
  }
}

// Cubit
class CalendarCubit extends Cubit<CalendarState> {
  final CalendarService _calendarService = CalendarService();

  CalendarCubit() : super(CalendarState()) {
    checkSignInStatus();
  }

  Future<void> checkSignInStatus() async {
    try {
      final signedIn = await _calendarService.isSignedIn();
      final user = _calendarService.currentUser;
      emit(CalendarState(
        isSignedIn: signedIn,
        userName: user?.displayName,
      ));
    } catch (e) {
      emit(CalendarState(errorMessage: "تعذر التحقق من حالة تسجيل الدخول بجوجل"));
    }
  }

  Future<void> login() async {
    emit(state.copyWith(isSigningIn: true));
    try {
      final account = await _calendarService.signIn();
      if (account != null) {
        emit(CalendarState(
          isSignedIn: true,
          userName: account.displayName,
        ));
      } else {
        emit(state.copyWith(isSigningIn: false));
      }
    } catch (e) {
      emit(CalendarState(
        isSignedIn: false,
        errorMessage: "فشل تسجيل الدخول: $e",
      ));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(isSigningIn: true));
    try {
      await _calendarService.signOut();
      emit(CalendarState(isSignedIn: false));
    } catch (e) {
      emit(state.copyWith(
        isSigningIn: false,
        errorMessage: "فشل تسجيل الخروج: $e",
      ));
    }
  }

  Future<void> syncCalendar({
    required DateTime start,
    required DateTime end,
  }) async {
    emit(state.copyWith(isSyncing: true));
    try {
      final count = await _calendarService.syncCalendarEvents(start, end);
      emit(state.copyWith(
        isSyncing: false,
        importedCount: count,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSyncing: false,
        errorMessage: "فشل مزامنة التقويم: $e",
      ));
    }
  }
}
