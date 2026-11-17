import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:path/path.dart' as p;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;
import '../models/exam_document.dart';

/// Produces searchable, vector-first A4 pages and embeds a portable project.
class ExamPdfExporter {
  ExamPdfExporter({required Uint8List arabicFontBytes, required Uint8List defaultLogoBytes})
      : _fontBytes = arabicFontBytes, _defaultLogoBytes = defaultLogoBytes;
  final Uint8List _fontBytes;
  final Uint8List _defaultLogoBytes;

  Future<Uint8List> export(ExamDocument document) async {
    if (document.pages.isEmpty) throw StateError('لا يمكن تصدير امتحان بلا صفحات.');
    final pdf = sfpdf.PdfDocument();
    try {
      pdf.pageSettings..size = sfpdf.PdfPageSize.a4..margins.all = 0;
      for (var i = 0; i < document.pages.length; i++) {
        final modelPage = document.pages[i];
        final page = pdf.pages.add();
        final g = page.graphics;
        g.drawRectangle(brush: _brush(255, 255, 255), bounds: const Rect.fromLTWH(0, 0, 595, 842));
        if (!modelPage.isImportedPdf) {
          await _drawTemplate(g, document, pageNumber: i + 1, totalPages: document.pages.length);
        }
        for (final element in modelPage.elements) {
          await _drawElement(g, element);
        }
      }
      final payload = await buildProjectPayload(document);
      pdf.attachments.add(sfpdf.PdfAttachment('exam_editor_project.json', utf8.encode(payload),
          description: 'Editable Exam Editor project archive', mimeType: 'application/json'));
      final bytes = await pdf.save();
      final check = sfpdf.PdfDocument(inputBytes: bytes);
      try {
        if (check.pages.count != document.pages.length) throw StateError('عدد صفحات PDF لا يطابق عدد صفحات المشروع.');
        final attached = List<bool>.generate(check.attachments.count,
            (i) => check.attachments[i].fileName == 'exam_editor_project.json').any((v) => v);
        if (!attached) throw StateError('لم يتم تضمين بيانات المشروع داخل PDF.');
      } finally {
        check.dispose();
      }
      return Uint8List.fromList(bytes);
    } finally {
      pdf.dispose();
    }
  }

  Future<void> _drawTemplate(sfpdf.PdfGraphics g, ExamDocument doc,
      {required int pageNumber, required int totalPages}) async {
    const purple = [113, 53, 138], lilac = [181, 139, 194];
    const blue = [100, 182, 220], paleBlue = [232, 246, 252];
    final s = doc.sheetSettings;
    final logo = await _logoBytes(s.logoPath);
    if (s.showWatermark) {
      final state = g.save();
      g.setTransparency(s.watermarkOpacity.clamp(0.015, 0.18));
      final side = 205 * s.watermarkScale.clamp(0.4, 1.2);
      g.drawImage(sfpdf.PdfBitmap(logo), Rect.fromLTWH((595-side)/2, (842-side)/2, side, side));
      g.restore(state);
    }
    _rect(g, const Rect.fromLTWH(5, 5, 585, 832), purple, 2);
    _rect(g, const Rect.fromLTWH(9, 9, 577, 824), purple, 1);
    _rect(g, const Rect.fromLTWH(402, 15, 178, 102), lilac, 1.3, fill: [252,251,253]);
    _rect(g, const Rect.fromLTWH(205, 15, 194, 102), lilac, 1.3, fill: [252,251,253]);
    _rect(g, const Rect.fromLTWH(15, 15, 184, 102), lilac, 1.3, fill: [252,251,253]);
    final lines = s.headerLines.isEmpty ? const ['الجمهورية اليمنية','وزارة التربية والتعليم','اسم المدرسة'] : s.headerLines;
    for (var i=0; i<lines.length && i<4; i++) {
      _text(g, lines[i], Rect.fromLTWH(410,25+i*19,160,17), size: i==0?10:8,
          color: i==0?[0,0,0]:[48,36,94]);
    }
    g.drawImage(sfpdf.PdfBitmap(logo), const Rect.fromLTWH(270,22,55,55));
    _text(g, s.examTitle.isEmpty ? 'اختبار مادة \${doc.subject}' : s.examTitle,
        const Rect.fromLTWH(210,78,184,25), size: 9.5, color: [57,128,74], align: sfpdf.PdfTextAlignment.center);
    _text(g, '\${s.gradeLabel} ................', const Rect.fromLTWH(22,20,166,15), size:7.5,color:[48,36,94]);
    _text(g, '\${s.subjectLabel} \${doc.subject}', const Rect.fromLTWH(22,36,166,15), size:7.5,color:[48,36,94]);
    _text(g, '\${s.dateLabel} ................', const Rect.fromLTWH(22,52,166,15), size:7.5,color:[48,36,94]);
    _text(g, '\${s.studentNameLabel} ................', const Rect.fromLTWH(22,68,166,15), size:7.2,color:[48,36,94]);
    _text(g, 'الزمن: \${s.examTime}', const Rect.fromLTWH(22,84,166,15), size:7.5,color:[48,36,94]);
    _text(g, 'الدرجة: ................', const Rect.fromLTWH(22,100,166,13), size:7,color:[48,36,94]);
    _rect(g, const Rect.fromLTWH(12,121,571,3), purple, 0, fill:purple);
    const table = Rect.fromLTWH(15,130,565,54);
    _rect(g, table, purple, 1);
    const heads = ['السؤال','الأول','الثاني','الثالث','الرابع','الخامس','السادس','السابع','المجموع'];
    final cw = table.width/9;
    for (var col=0; col<9; col++) {
      for (var row=0; row<3; row++) {
        final cell=Rect.fromLTWH(table.left+col*cw+1,table.top+row*18,cw-2,17);
        _rect(g,cell,lilac,.7,fill:[255,252,255]);
        final value=row==0?heads[col]:row==1?(col==0?'الدرجة':col==8?'٣٠ درجة':'درجات'):'';
        if(value.isNotEmpty) _text(g,value,cell,size:6.2,align:sfpdf.PdfTextAlignment.center);
      }
    }
    _rect(g,const Rect.fromLTWH(15,190,565,27),purple,1.2,fill:[255,252,255]);
    _text(g,s.instruction,const Rect.fromLTWH(25,193,545,21),size:10,align:sfpdf.PdfTextAlignment.center);
    _rect(g,const Rect.fromLTWH(15,221,565,365),purple,1.3);
    _rect(g,const Rect.fromLTWH(17,223,25,361),blue,1.2,fill:paleBlue);
    _rect(g,const Rect.fromLTWH(553,223,25,361),blue,1.2,fill:paleBlue);
    final rowHeights = [28.0,28.0,28.0,28.0,44.0,44.0,28.0,44.0,44.0,28.0];
    var rowY = 225.0;
    for (final rowHeight in rowHeights) {
      _rect(g,Rect.fromLTWH(45,rowY,508,rowHeight),lilac,.8);
      _rect(g,Rect.fromLTWH(510,rowY,32,rowHeight),lilac,.8,fill:[255,252,255]);
      _rect(g,Rect.fromLTWH(543,rowY,10,rowHeight),lilac,.8,fill:[255,252,255]);
      rowY += rowHeight;
    }
    _rect(g,const Rect.fromLTWH(15,592,565,82),purple,1.3);
    _rect(g,const Rect.fromLTWH(17,594,25,78),blue,1.1,fill:paleBlue);
    _rect(g,const Rect.fromLTWH(553,594,25,78),blue,1.1,fill:paleBlue);
    _rect(g,const Rect.fromLTWH(15,680,565,72),purple,1.3);
    _rect(g,const Rect.fromLTWH(17,682,25,68),blue,1.1,fill:paleBlue);
    _rect(g,const Rect.fromLTWH(553,682,25,68),blue,1.1,fill:paleBlue);
    _rect(g,const Rect.fromLTWH(15,758,565,47),purple,1.1);
    _text(g,'مدير المدرسة: \${s.managerName}',const Rect.fromLTWH(28,770,260,18),size:7,color:[155,106,50],align:sfpdf.PdfTextAlignment.center);
    _text(g,'المعلم: \${s.teacherName.isEmpty ? '................' : s.teacherName}',const Rect.fromLTWH(300,770,265,18),size:7,color:[155,106,50],align:sfpdf.PdfTextAlignment.center);
    _rect(g,const Rect.fromLTWH(15,809,565,3),purple,0,fill:purple);
    _rect(g,const Rect.fromLTWH(15,815,565,18),purple,1,fill:[255,252,255]);
    _text(g,'للأسئلة بقية في الورقة التالية',const Rect.fromLTWH(25,815,350,17),size:7,align:sfpdf.PdfTextAlignment.center);
    _text(g,'صفحة \${pageNumber} من \${totalPages}',const Rect.fromLTWH(400,815,165,17),size:6.5,align:sfpdf.PdfTextAlignment.center);
  }

  Future<void> _drawElement(sfpdf.PdfGraphics g, ExamElement e) async {
    final bounds=Rect.fromLTWH(e.x,e.y,e.width,e.height);
    switch(e.type) {
      case 'image':
      case 'pdf_background':
        final file=File(e.content);
        if(!await file.exists()) throw StateError('الصورة المرتبطة بالعنصر غير موجودة: '+e.content);
        g.drawImage(sfpdf.PdfBitmap(await file.readAsBytes()),bounds);
        return;
      case 'geometry': _drawGeometry(g,e); return;
      case 'matrix': _drawMatrix(g,e); return;
      case 'chemistry': _drawChemistry(g,e); return;
      case 'math':
        _text(g,e.content,bounds,size:e.fontSize??15,direction:sfpdf.PdfTextDirection.leftToRight,align:sfpdf.PdfTextAlignment.left);
        return;
      default:
        _text(g,e.content,bounds,size:e.fontSize??(e.type=='question'?13:12));
    }
  }

  void _drawGeometry(sfpdf.PdfGraphics g, ExamElement e) {
    final data=jsonDecode(e.content) as Map<String,dynamic>;
    final sw=(data['canvas_width'] as num?)?.toDouble()??400;
    final sh=(data['canvas_height'] as num?)?.toDouble()??260;
    final sx=e.width/sw, sy=e.height/sh;
    final pen=sfpdf.PdfPen(sfpdf.PdfColor(0,0,0),width:1.2);
    for(final raw in data['shapes'] as List<dynamic>? ?? const []) {
      final item=raw as Map<String,dynamic>;
      final rect=Rect.fromLTWH(e.x+(item['left'] as num).toDouble()*sx,
        e.y+(item['top'] as num).toDouble()*sy,
        (item['width'] as num).toDouble()*sx,(item['height'] as num).toDouble()*sy);
      switch(item['kind']?.toString()) {
        case 'line': g.drawLine(pen,rect.topLeft,rect.bottomRight); break;
        case 'circle': g.drawEllipse(rect,pen:pen); break;
        case 'triangle':
          g.drawLine(pen, Offset(rect.center.dx,rect.top), Offset(rect.right,rect.bottom));
          g.drawLine(pen, Offset(rect.right,rect.bottom), Offset(rect.left,rect.bottom));
          g.drawLine(pen, Offset(rect.left,rect.bottom), Offset(rect.center.dx,rect.top));
          break;
        default: g.drawRectangle(pen:pen,bounds:rect);
      }
    }
  }

  void _drawMatrix(sfpdf.PdfGraphics g, ExamElement e) {
    final data=jsonDecode(e.content) as Map<String,dynamic>;
    final rows=data['rows'] as int, cols=data['columns'] as int;
    final cells=data['cells'] as List<dynamic>;
    if(rows<=0||cols<=0||cells.length!=rows*cols) throw const FormatException('بيانات المصفوفة غير مكتملة.');
    final cw=(e.width-28)/cols, ch=e.height/rows;
    _text(g,'[',Rect.fromLTWH(e.x,e.y,14,e.height),size:32,direction:sfpdf.PdfTextDirection.leftToRight,align:sfpdf.PdfTextAlignment.center);
    _text(g,']',Rect.fromLTWH(e.x+e.width-14,e.y,14,e.height),size:32,direction:sfpdf.PdfTextDirection.leftToRight,align:sfpdf.PdfTextAlignment.center);
    for(var r=0;r<rows;r++) {
      for(var c=0;c<cols;c++) {
      _text(g,cells[r*cols+c].toString(),Rect.fromLTWH(e.x+14+c*cw,e.y+r*ch,cw,ch),
        size:12,direction:sfpdf.PdfTextDirection.leftToRight,align:sfpdf.PdfTextAlignment.center);
      }
    }
  }

  void _drawChemistry(sfpdf.PdfGraphics g, ExamElement e) {
    final data=jsonDecode(e.content) as Map<String,dynamic>;
    final left=(data['reactants'] as List<dynamic>? ?? const []).map((v)=>v as Map<String,dynamic>);
    final right=(data['products'] as List<dynamic>? ?? const []).map((v)=>v as Map<String,dynamic>);
    final arrowValue=data['arrow']?.toString()??'';
    final arrow=arrowValue.contains('rightleftharpoons')?'⇌':arrowValue.contains('longrightarrow')?'⟶':'→';
    String part(Map<String,dynamic> v) {
      final coefficient=v['coefficient']?.toString()??'';
      return '\${coefficient=='1'?'':coefficient}\${v['formula']?.toString()??''}';
    }
    final value=left.map(part).join(' + ')+' '+arrow+' '+right.map(part).join(' + ');
    _text(g,value,Rect.fromLTWH(e.x,e.y,e.width,e.height),size:14,
      direction:sfpdf.PdfTextDirection.leftToRight,align:sfpdf.PdfTextAlignment.center);
  }

  Future<Uint8List> _logoBytes(String? customPath) async {
    if(customPath!=null&&customPath.isNotEmpty) {
      final file=File(customPath);
      if(await file.exists()) return Uint8List.fromList(await file.readAsBytes());
    }
    return _defaultLogoBytes;
  }

  void _text(sfpdf.PdfGraphics g,String value,Rect bounds,{double size=10,
    List<int> color=const[33,21,42],
    sfpdf.PdfTextDirection direction=sfpdf.PdfTextDirection.rightToLeft,
    sfpdf.PdfTextAlignment align=sfpdf.PdfTextAlignment.right}) {
    g.drawString(value,sfpdf.PdfTrueTypeFont(_fontBytes,size),
      brush:_brush(color[0],color[1],color[2]),bounds:bounds,
      format:sfpdf.PdfStringFormat(textDirection:direction,alignment:align,
        lineAlignment:sfpdf.PdfVerticalAlignment.middle,wordWrap:sfpdf.PdfWordWrapType.word));
  }

  static Future<String> buildProjectPayload(ExamDocument document) async {
    final map=document.toMap();
    final json=jsonDecode(map['document_json']! as String) as Map<String,dynamic>;
    final assets=<String,String>{};
    Future<void> addAsset(String path) async {
      if(path.isEmpty||assets.containsKey(path)) return;
      final file=File(path);
      if(!await file.exists()) throw StateError('تعذر تضمين ملف المشروع المفقود: \${path}');
      assets[path]=base64Encode(await file.readAsBytes());
    }
    for(final rawPage in json['pages'] as List<dynamic>? ?? const []) {
      final page=rawPage as Map<String,dynamic>;
      for(final raw in page['elements'] as List<dynamic>? ?? const []) {
        final e=raw as Map<String,dynamic>;
        if(e['type']=='image'||e['type']=='pdf_background') await addAsset(e['content']?.toString()??'');
      }
    }
    final logo=document.sheetSettings.logoPath;
    if(logo!=null&&logo.isNotEmpty) await addAsset(logo);
    return jsonEncode({'format':'exam-editor-project','version':1,'document':map,'assets':assets});
  }

  static Future<ExamDocument?> restoreProjectAttachment(List<int> pdfBytes,Directory assetDirectory) async {
    final source=sfpdf.PdfDocument(inputBytes:pdfBytes);
    try {
      sfpdf.PdfAttachment? project;
      for(var i=0;i<source.attachments.count;i++) {
        final item=source.attachments[i];
        if(item.fileName=='exam_editor_project.json'){project=item;break;}
      }
      if(project==null) return null;
      final payload=jsonDecode(utf8.decode(project.data)) as Map<String,dynamic>;
      if(payload['format']!='exam-editor-project'||payload['version']!=1) throw const FormatException('إصدار أرشيف المشروع غير مدعوم.');
      final map=Map<String,Object?>.from(payload['document'] as Map);
      final json=jsonDecode(map['document_json']! as String) as Map<String,dynamic>;
      final assets=Map<String,dynamic>.from(payload['assets'] as Map? ?? const{});
      await assetDirectory.create(recursive:true);
      var index=0;
      Future<String> restoreAsset(String oldPath) async {
        final encoded=assets[oldPath];
        if(encoded is! String) throw StateError('ملف مرفق غير موجود في أرشيف المشروع: \${oldPath}');
        final ext=p.extension(oldPath);
        final safe=RegExp(r'^\.[a-zA-Z0-9]{1,8}$').hasMatch(ext)?ext:'.bin';
        final output=File(p.join(assetDirectory.path,'asset_\${index++}\${safe}'));
        await output.writeAsBytes(base64Decode(encoded),flush:true);
        return output.path;
      }
      for(final rawPage in json['pages'] as List<dynamic>? ?? const []) {
        final page=rawPage as Map<String,dynamic>;
        for(final raw in page['elements'] as List<dynamic>? ?? const []) {
          final e=raw as Map<String,dynamic>;
          if(e['type']=='image'||e['type']=='pdf_background') e['content']=await restoreAsset(e['content']?.toString()??'');
        }
      }
      final settings=json['sheet_settings'] as Map<String,dynamic>?;
      final oldLogo=settings?['logo_path']?.toString();
      if(settings!=null&&oldLogo!=null&&oldLogo.isNotEmpty) settings['logo_path']=await restoreAsset(oldLogo);
      map['document_json']=jsonEncode(json);
      return ExamDocument.fromMap(map);
    } finally { source.dispose(); }
  }

  static void _rect(sfpdf.PdfGraphics g,Rect bounds,List<int> color,double width,{List<int>? fill}) {
    g.drawRectangle(pen:width<=0?null:sfpdf.PdfPen(sfpdf.PdfColor(color[0],color[1],color[2]),width:width),
      brush:fill==null?null:_brush(fill[0],fill[1],fill[2]),bounds:bounds);
  }
  static sfpdf.PdfSolidBrush _brush(int r,int g,int b)=>sfpdf.PdfSolidBrush(sfpdf.PdfColor(r,g,b));
}
