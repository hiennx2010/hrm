// Expanded(
//                     flex: 5,
//                     child: Column(
//                       children: [
//                         Container(
//                           alignment: Alignment.centerLeft,
//                           child: Text(
//                             'Từ ngày',
//                             style: TextStyle(
//                               fontFamily: 'Arimo',
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 3.h),
//                         GestureDetector(
//                           onTap: () async {
//                             DateTime? pickedDate = await showDatePicker(
//                               context: context,
//                               initialDate: DateTime.now(),
//                               firstDate: DateTime.now(),
//                               lastDate: DateTime(2101),
//                               builder: (BuildContext context, Widget? child) {
//                                 return Theme(
//                                   data: ThemeData.light(),
//                                   child: child!,
//                                 );
//                               },
//                             );

//                             if (pickedDate != null) {
//                               String formattedDate =
//                                   DateFormat('dd/MM/yyyy').format(pickedDate);
//                               setState(() {
//                                 widget.tuNgayController.text = formattedDate;
//                                 if (widget.denNgayController.text.isNotEmpty) {
//                                   DateTime denNgay = DateFormat('dd/MM/yyyy')
//                                       .parse(widget.denNgayController.text);
//                                   if (pickedDate.isAfter(denNgay)) {
//                                     widget.denNgayController.clear();
//                                   }
//                                 }
//                                 _daysList.clear();
//                                 _dropdownData.clear();
//                                 _selectedCaNghiValues.clear();
//                               });
//                             }
//                             if (widget.tuNgayController.text.isNotEmpty &&
//                                 widget.denNgayController.text.isNotEmpty) {
//                               updateDaysList();
//                               handleApiCall(widget.tuNgayController.text,
//                                   widget.denNgayController.text);
//                             }
//                           },
//                           child: Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 12.0.w, vertical: 1.0.h),
//                             decoration: BoxDecoration(
//                               border:
//                                   Border.all(color: Colors.grey, width: 0.5),
//                               borderRadius: BorderRadius.circular(10.0.r),
//                               color: Colors.white,
//                             ),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   flex: 8,
//                                   child: TextField(
//                                     controller: widget.tuNgayController,
//                                     style: const TextStyle(
//                                       fontFamily: 'Arimo',
//                                       color: Colors.black,
//                                       fontWeight: FontWeight.normal,
//                                     ),
//                                     enabled: false,
//                                     decoration: InputDecoration(
//                                       border: InputBorder.none,
//                                       hintStyle: TextStyle(
//                                         color: Colors.grey[600],
//                                         fontFamily: 'Arimo',
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 const Expanded(
//                                   flex: 2,
//                                   child: FaIcon(
//                                     FontAwesomeIcons.calendar,
//                                     color: AppColors.blueVNPT,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const Spacer(),
//                   Expanded(
//                       flex: 5,
//                       child: Column(
//                         children: [
//                           Container(
//                             alignment: Alignment.centerLeft,
//                             child: Text(
//                               'Đến ngày',
//                               style: TextStyle(
//                                 fontFamily: 'Arimo',
//                                 fontSize: 14.sp,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 3.h),
//                           GestureDetector(
//                             onTap: () async {
//                               DateTime? pickedDate = await showDatePicker(
//                                 context: context,
//                                 initialDate: DateTime.now(),
//                                 firstDate: DateTime.now(),
//                                 lastDate: DateTime(2101),
//                                 builder: (BuildContext context, Widget? child) {
//                                   return Theme(
//                                     data: ThemeData.light(),
//                                     child: child!,
//                                   );
//                                 },
//                               );

//                               if (pickedDate != null) {
//                                 String formattedDate =
//                                     DateFormat('dd/MM/yyyy').format(pickedDate);
//                                 setState(() {
//                                   widget.denNgayController.text = formattedDate;
//                                   if (widget.tuNgayController.text.isNotEmpty) {
//                                     DateTime tuNgay = DateFormat('dd/MM/yyyy')
//                                         .parse(widget.tuNgayController.text);
//                                     if (pickedDate.isBefore(tuNgay)) {
//                                       widget.tuNgayController.clear();
//                                     }
//                                   }
//                                 });
//                               }
//                               if (widget.tuNgayController.text.isNotEmpty &&
//                                   widget.denNgayController.text.isNotEmpty) {
//                                 updateDaysList();
//                                 handleApiCall(widget.tuNgayController.text,
//                                     widget.denNgayController.text);
//                               }
//                             },
//                             child: Container(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 12.0.w, vertical: 1.0.h),
//                               decoration: BoxDecoration(
//                                 border:
//                                     Border.all(color: Colors.grey, width: 0.5),
//                                 borderRadius: BorderRadius.circular(10.0),
//                                 color: Colors.white,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Expanded(
//                                     flex: 8,
//                                     child: TextField(
//                                       controller: widget.denNgayController,
//                                       style: const TextStyle(
//                                         fontFamily: 'Arimo',
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.normal,
//                                       ),
//                                       enabled: false,
//                                       decoration: InputDecoration(
//                                         border: InputBorder.none,
//                                         hintStyle: TextStyle(
//                                           color: Colors.grey[600],
//                                           fontFamily: 'Arimo',
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   const Expanded(
//                                     flex: 2,
//                                     child: FaIcon(
//                                       FontAwesomeIcons.calendar,
//                                       color: AppColors.blueVNPT,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ))