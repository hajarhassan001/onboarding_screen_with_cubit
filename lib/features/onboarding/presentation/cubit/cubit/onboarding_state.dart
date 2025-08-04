part of 'onboarding_cubit.dart';

@immutable //الكلاس ده غير قابل للتغيير بعد ما يتبني ده معناها
/* sealed  الكلاس ده "مغلق" على مجموعة محددة من الكلاسات المسموح ترث منه
ومفيش كود برة الملف ده يقدر يورث منه.
*/
/*
 النوعين الرئيسيين من تعريف الحالة في Cubit/Bloc
✳️ النوع الأول: State Object واحد فيه البيانات
ده معناه:
الحالة عبارة عن "كائن واحد" فيه كل البيانات المطلوبة، وكل مرة بتتغير قيمة، بنعمل نسخة جديدة منه.
🔹 بنستخدم copyWith
🔹 بنستخدم Equatable للمقارنة
🔹 مفيش أنواع مختلفة للحالة (مفيش loading أو error بشكل منفصل)


 النوع الثاني: عدة حالات (States) كل واحدة بكلاس منفصل
 في النوع ده:

كل حالة بتمثل "وضع معين" للتطبيق، وبيكون ليها كلاس لوحدها.

 */
/*sealed class CounterState معناها إني بحدد نوع مشترك لكل الحالات الممكنة في شاشة الـ CounterState (زي التحميل، النجاح، الخطأ). 
بنستخدمها علشان Dart يعرف كل الحالات المحتملة،
 ونقدر نتحكم في كل حالة بشكل منفصل في الـ UI باستخدام if أو switch. 
 وده مهم لأن الكيوبت أو البلوك لازم يرجّع نوع واحد في emit()، 
 وبالتالي لازم كل الحالات ترث من نفس الكلاس الأب CounterState.
 */
/*
 هنا مش هنستخدم sealed
  Equatable هنستخدم 
 طيب من غير Equatable كان هيحصل إيه؟
لو ما استخدمناش Equatable:

Flutter هيشوف إن كل emit() هو تغيير حتى لو القيم زي ما هي.

وممكن يعيد بناء الواجهة على الفاضي.

أو الأسوأ: مايلاحظش التغيير أصلًا لو Dart ما فهمش إن state اتغيرت فعليًا.


 ليه استخدمناها هنا بالذات؟
لأننا بنعتمد على:

currentPage في المؤشر

وعندنا BlocBuilder بيبني الواجهة حسب القيمة

فلو Equatable مش موجودة، ممكن ما يتغيرش المؤشر في الواجهة لما المستخدم يغير الصفحة.
 */
class OnboardingState extends Equatable {
  final List<OnboardingEntity> pages;
  final int currentPage;

  const OnboardingState({required this.pages, required this.currentPage});

  /*
copyWith 
دي دالة بتعمل نسخة جديدة من OnboardingState مع تغييرات بسيطة.

لو بعتت قيمة جديدة، هتتغير.

لو ما بعتش، هتفضل القديمة.

📌 ليه بنحتاج الدالة دي؟
علشان نلتزم بمبدأ immutability (ما نعدّلش على الكائن نفسه)

نرجّع نسخة جديدة بالتعديل اللي إحنا محتاجينه بس

دا اللي بنستخدمه دايمًا في emit(...) داخل الكيوبت
copyWith دالة بترجع نسخة جديدة من OnboardingState، 
تسمح بتعديل جزء من الحالة (زي الصفحة الحالية) مع الحفاظ على باقي القيم بدون تغيير.
 */

  OnboardingState copyWith({List<OnboardingEntity>? pages, int? currentPage}) {
    return OnboardingState(
      pages: this.pages,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  /*

بنقول لـ Equatable: "لو الصفحتين نفس الـ pages و نفس الـ currentPage → اعتبرهم نفس الحالة"

🎯 ليه استخدمناه؟
علشان Bloc يقدر يقارن الحالات ويعرف لو في تغيير فعلي.

من غير السطر ده، Flutter ممكن يتصرف بشكل غير متوقع (يعيد بناء UI أو لا).

دي دالة مطلوبة من Equatable، بترجع قائمة بكل الخصائص اللي هنقارن بيها.
 */

  @override
  List<Object?> get props => [currentPage];
}
