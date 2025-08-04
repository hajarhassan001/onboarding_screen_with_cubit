/*الـ Entity هي أبسط تمثيل للبيانات في الـ Domain Layer،
 بتمثل كائنات العمل الأساسية (Business Objects)
  اللي التطبيق بيتعامل معاها بشكل منطقي،
   وبتحتوي فقط على الخصائص الضرورية من غير أي منطق خاص بالعرض أو بالتخزين أو بالتفاعل. 
   - عبارة عن كلاس بعرف فيه البيانات بس إللي هعرضها
   */


class OnboardingEntity {
  final String image;
  final String title;
  final String description;

  const OnboardingEntity({
    required this.image,
    required this.title,
    required this.description,
  });
}
