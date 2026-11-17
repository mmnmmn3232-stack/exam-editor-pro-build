// Flutter Material widgets and painting APIs are required by this template.
import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';

class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({
    super.key,
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Stack(
      fit: StackFit.expand,
      children: [
        Semantics(
          container: true,
          label: [
            ...settings.headerLines,
            settings.gradeLabel,
            settings.subjectLabel,
            settings.dateLabel,
            settings.studentNameLabel,
            settings.examTitle,
            settings.instruction,
            settings.examTime,
            settings.managerName,
            settings.teacherName,
            subject,
            'صفحة $pageNumber من $totalPages',
            if (settings.logoPath != null) 'شعار مخصص',
          ].where((value) => value.trim().isNotEmpty).join('، '),
          child: CustomPaint(
            painter: _ExamPaperPainter(settings, subject, pageNumber, totalPages),
          ),
        ),
        Positioned(
          left: constraints.maxWidth * 270 / 595,
          top: constraints.maxHeight * 22 / 842,
          width: constraints.maxWidth * 55 / 595,
          height: constraints.maxHeight * 55 / 842,
          child: _buildLogo(),
        ),
      ],
    ),
  );

  Widget _buildLogo() {
    final path = settings.logoPath;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      return Image.file(File(path), fit: BoxFit.contain);
    }
    return Image.asset('assets/images/school_logo.jpg', fit: BoxFit.contain);
  }
}

class _ExamPaperPainter extends CustomPainter {
  const _ExamPaperPainter(this.settings, this.subject, this.pageNumber, this.totalPages);

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;

  static const purple = Color(0xFF71358A);
  static const lilac = Color(0xFFB58BC2);
  static const paleBlue = Color(0xFFE8F6FC);
  static const blue = Color(0xFF64B6DC);
  static const ink = Color(0xFF21152A);
  static const red = Color(0xFFB52B32);

  void box(Canvas c, Rect r, {Color fill = Colors.white, Color stroke = purple, double sw = 1, double radius = 4}) {
    final rr = RRect.fromRectAndRadius(r, Radius.circular(radius));
    c.drawRRect(rr, Paint()..color = fill);
    c.drawRRect(rr, Paint()..color = stroke..style = PaintingStyle.stroke..strokeWidth = sw);
  }

  void label(Canvas c, String value, Rect r, {double size = 8, Color color = ink, TextAlign align = TextAlign.right, bool vertical = false}) {
    final p = TextPainter(
      text: TextSpan(text: value, style: TextStyle(color: color, fontSize: size, fontWeight: FontWeight.w700, height: 1.1)),
      textDirection: TextDirection.rtl,
      textAlign: align,
      maxLines: vertical ? 1 : 3,
      ellipsis: '…',
    )..layout(maxWidth: vertical ? r.height : r.width);
    c.save();
    if (vertical) {
      c.translate(r.left, r.bottom);
      c.rotate(-math.pi / 2);
      p.paint(c, Offset((r.height-p.width)/2, (r.width-p.height)/2));
    } else {
      p.paint(c, Offset(r.left+(align==TextAlign.center?(r.width-p.width)/2:3), r.top+(r.height-p.height)/2));
    }
    c.restore();
  }

  void hatch(Canvas c, Rect r) {
    c.save();
    c.clipRect(r);
    final p=Paint()..color=const Color(0xFFE9E0EC)..strokeWidth=.45;
    for(double x=r.left-r.height;x<r.right;x+=7){c.drawLine(Offset(x,r.bottom),Offset(x+r.height,r.top),p);}
    c.restore();
  }

  @override
  void paint(Canvas c, Size size) {
    c.save();
    c.scale(size.width/595,size.height/842);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(5,5,585,832),const Radius.circular(13)),Paint()..color=purple..style=PaintingStyle.stroke..strokeWidth=2);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(9,9,577,824),const Radius.circular(10)),Paint()..color=purple..style=PaintingStyle.stroke..strokeWidth=1);

    const heads=[Rect.fromLTWH(402,15,178,102),Rect.fromLTWH(205,15,194,102),Rect.fromLTWH(15,15,184,102)];
    for(final r in heads){box(c,r,fill:const Color(0xFFFCFBFD),sw:1.3,radius:13);hatch(c,r);}

    final lines=settings.headerLines.isEmpty
      ? const ['الجمهورية اليمنية','وزارة التربية والتعليم','اسم المدرسة']
      : settings.headerLines;
    for(int i=0;i<lines.length&&i<4;i++){
      label(c,lines[i],Rect.fromLTWH(410,25+i*19,160,17),size:i==0?10:8,color:i==0?Colors.black:const Color(0xFF30245E));
    }
    label(c,settings.examTitle.isEmpty?'اختبار مادة $subject':settings.examTitle,const Rect.fromLTWH(210,78,184,25),size:9.5,color:const Color(0xFF39804A),align:TextAlign.center);

    label(c,'${settings.gradeLabel} ................',const Rect.fromLTWH(22,20,166,15),size:7.5,color:const Color(0xFF30245E));
    label(c,'${settings.subjectLabel} $subject',const Rect.fromLTWH(22,36,166,15),size:7.5,color:const Color(0xFF30245E));
    label(c,'${settings.dateLabel} ................',const Rect.fromLTWH(22,52,166,15),size:7.5,color:const Color(0xFF30245E));
    label(c,'${settings.studentNameLabel} ................',const Rect.fromLTWH(22,68,166,15),size:7.2,color:const Color(0xFF30245E));
    label(c,'الزمن: ${settings.examTime}',const Rect.fromLTWH(22,84,166,15),size:7.5,color:const Color(0xFF30245E));
    label(c,'الدرجة: ................',const Rect.fromLTWH(22,100,166,13),size:7,color:const Color(0xFF30245E));

    c.drawRect(const Rect.fromLTWH(12,121,571,3),Paint()..color=purple);
    const table=Rect.fromLTWH(15,130,565,54);
    box(c,table,radius:5);
    const heads2=['السؤال','الأول','الثاني','الثالث','الرابع','الخامس','السادس','السابع','المجموع'];
    final cw=table.width/9;
    for(int col=0;col<9;col++){for(int row=0;row<3;row++){
      final r=Rect.fromLTWH(table.left+col*cw+1,table.top+row*18,cw-2,17);
      box(c,r,fill:const Color(0xFFFFFCFF),stroke:lilac,sw:.7,radius:3);
      final value=row==0?heads2[col]:row==1?(col==0?'الدرجة':col==8?'٣٠ درجة':'درجات'):'';
      label(c,value,r,size:6.2,align:TextAlign.center);
    }}
    box(c,const Rect.fromLTWH(15,190,565,27),fill:const Color(0xFFFFFCFF),sw:1.2,radius:7);
    label(c,settings.instruction,const Rect.fromLTWH(25,193,545,21),size:10,align:TextAlign.center);

    box(c,const Rect.fromLTWH(15,221,565,365),sw:1.3,radius:8);
    box(c,const Rect.fromLTWH(17,223,25,361),fill:paleBlue,stroke:blue,sw:1.2,radius:8);
    box(c,const Rect.fromLTWH(553,223,25,361),fill:paleBlue,stroke:blue,sw:1.2,radius:8);
    label(c,'السؤال الأول',const Rect.fromLTWH(554,320,23,160),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    label(c,'١٠ درجات',const Rect.fromLTWH(18,330,22,150),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    const heights=[28.0,28.0,28.0,28.0,44.0,44.0,28.0,44.0,44.0,28.0];
    double y=225;
    for(int i=0;i<heights.length;i++){final h=heights[i];
      box(c,Rect.fromLTWH(45,y,508,h),stroke:lilac,sw:.8,radius:3);
      box(c,Rect.fromLTWH(510,y,32,h),fill:const Color(0xFFFFFCFF),stroke:lilac,sw:.8,radius:2);
      box(c,Rect.fromLTWH(543,y,10,h),fill:const Color(0xFFFFFCFF),stroke:lilac,sw:.8,radius:2);
      label(c,(i+1).toString(),Rect.fromLTWH(544,y,8,h),size:6,align:TextAlign.center);
      y+=h;
    }

    box(c,const Rect.fromLTWH(15,592,565,82),sw:1.3,radius:8);
    box(c,const Rect.fromLTWH(17,594,25,78),fill:paleBlue,stroke:blue,sw:1.1,radius:8);
    box(c,const Rect.fromLTWH(553,594,25,78),fill:paleBlue,stroke:blue,sw:1.1,radius:8);
    label(c,'السؤال الثاني',const Rect.fromLTWH(554,603,23,58),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    label(c,'درجتان',const Rect.fromLTWH(18,603,22,58),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    label(c,'أوجد الناتج',const Rect.fromLTWH(48,598,495,18),size:9.5,color:red);
    box(c,const Rect.fromLTWH(15,680,565,72),sw:1.3,radius:8);
    box(c,const Rect.fromLTWH(17,682,25,68),fill:paleBlue,stroke:blue,sw:1.1,radius:8);
    box(c,const Rect.fromLTWH(553,682,25,68),fill:paleBlue,stroke:blue,sw:1.1,radius:8);
    label(c,'السؤال الثالث',const Rect.fromLTWH(554,687,23,58),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    label(c,'درجتان',const Rect.fromLTWH(18,687,22,58),size:7,color:const Color(0xFF34718C),align:TextAlign.center,vertical:true);
    label(c,'أوجد اللوغاريتم التالي',const Rect.fromLTWH(48,686,495,18),size:9.5,color:red);

    box(c,const Rect.fromLTWH(15,758,565,47),sw:1.1,radius:5);
    label(c,'مدير المدرسة: ${settings.managerName}',const Rect.fromLTWH(28,770,260,18),size:7,color:const Color(0xFF9B6A32),align:TextAlign.center);
    label(c,'المعلم: ${settings.teacherName.isEmpty?'................':settings.teacherName}',const Rect.fromLTWH(300,770,265,18),size:7,color:const Color(0xFF9B6A32),align:TextAlign.center);
    c.drawRect(const Rect.fromLTWH(15,809,565,3),Paint()..color=purple);
    box(c,const Rect.fromLTWH(15,815,565,18),fill:const Color(0xFFFFFCFF),sw:1,radius:5);
    label(c,'للأسئلة بقية في الورقة التالية (الثانية)',const Rect.fromLTWH(25,815,350,17),size:7,align:TextAlign.center);
    label(c,'صفحة $pageNumber من $totalPages',const Rect.fromLTWH(400,815,165,17),size:6.5,align:TextAlign.center);
    c.restore();
  }

  @override
  bool shouldRepaint(covariant _ExamPaperPainter old) =>
    old.settings!=settings || old.subject!=subject ||
    old.pageNumber!=pageNumber || old.totalPages!=totalPages;
}
