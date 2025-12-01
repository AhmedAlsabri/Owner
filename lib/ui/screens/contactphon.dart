
// import 'package:flutter/material.dart';
// import "package:contacts_service/contacts_service.dart";
// import 'package:permission_handler/permission_handler.dart';
// import 'package:owner/core/services/contact_api.dart';

// class ContactListScreen extends StatefulWidget {
//   @override
//   _ContactListScreenState createState() => _ContactListScreenState();
// }

// class _ContactListScreenState extends State<ContactListScreen> {
//   List<Contact> _contacts = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchContacts();

//   }
//    addcon() async{
//  for(int i=0;i<=5;i++){
//         addcontact(_contacts[i].displayName, _contacts[i].phones!.first.value ?? '' );
//     }
   
//   }

//   Future<void> _fetchContacts() async {
//     final permissionStatus = await Permission.contacts.request();
//         // final permissionStatus1 = await Permission.contacts.isGranted;

//     if (permissionStatus.isGranted) {
//       Iterable<Contact> contacts = await ContactsService.getContacts();
//       setState(() {
//         _contacts = contacts.toList();

//       });
//     } else {
//       // Handle permission denied
//       print('Permission denied');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

// appBar: AppBar(
//           title: Text('فرصة ' + 'مرحبا بك يا'),
//           centerTitle: false,
//           actions: [
//             IconButton(onPressed: (){ addcon();}, icon: Icon(Icons.account_circle))
//           ],
          
//         ),
//       body: _contacts.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: _contacts.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(_contacts[index].displayName ?? ''),
//                   subtitle: Text(_contacts[index].phones?.isNotEmpty == true
//                       ? _contacts[index].phones!.first.value ?? ''
//                       : ''),
//                 );
//               },    \\\\
//     ),
//     );
//   }
// }