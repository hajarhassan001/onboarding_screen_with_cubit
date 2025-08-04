part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  final int currentimage;
  final int selectedIndex;
  const HomeState({required this.currentimage, required this.selectedIndex});

  @override
  List<Object> get props => [currentimage, selectedIndex];
  // يعني كل الكلاس إللي بتورث من  الكلاس ده لازم تعمل امبلمنتشن للمثود دي
  HomeState copyWith({int? currentimage, int? selectedIndex});
}

final class HomeInitial extends HomeState {
  const HomeInitial({
    required super.currentimage,
    required super.selectedIndex,
  });

  @override
  HomeInitial copyWith({int? currentimage, int? selectedIndex}) {
    return HomeInitial(
      currentimage: currentimage ?? this.currentimage,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
