// lib/features/passwords/password_list.dart
class PasswordListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final passwordManager = Provider.of<PasswordManager>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Saved Passwords")),
      body: FutureBuilder(
        future: passwordManager.getAllPasswords(),
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (_, index) => PasswordTile(snapshot.data![index]),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}