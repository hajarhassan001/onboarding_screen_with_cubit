import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial(currentimage: 0, selectedIndex: 0));

  void changeImagePage(int index) {
    emit(state.copyWith(currentimage: index));
  }

  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
