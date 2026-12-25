import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _signedIn = false;
  bool _createAccount = false;
  String _name = '';
  String _email = '';
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        children: [
          const Text('Your profile',
              style: TextStyle(
                  color: Color(0xFF222239),
                  fontSize: 25,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 20),
          if (_signedIn) _buildAccount() else _buildSignIn(),
        ],
      );

  Widget _buildSignIn() => Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                  _createAccount
                      ? Icons.person_add_alt_1
                      : Icons.person_outline,
                  size: 42,
                  color: const Color(0xFF7758D8)),
              const SizedBox(height: 12),
              Text(_createAccount ? 'Create your account' : 'Welcome back',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              if (_createAccount) ...[
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 10),
              ],
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _submitAuth,
                child: Text(_createAccount ? 'Register' : 'Sign in'),
              ),
              TextButton(
                onPressed: () =>
                    setState(() => _createAccount = !_createAccount),
                child: Text(_createAccount
                    ? 'Already have an account? Sign in'
                    : 'Create an account'),
              ),
              const Text(
                'Demo account screen. Authentication is not connected to a server.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF85859A), fontSize: 12),
              ),
            ],
          ),
        ),
      );

  Widget _buildAccount() => Card(
        color: Colors.white,
        child: Column(
          children: [
            const SizedBox(height: 22),
            const CircleAvatar(
              radius: 34,
              backgroundColor: Color(0xFFEAE4FF),
              child: Icon(Icons.person, color: Color(0xFF7758D8), size: 34),
            ),
            const SizedBox(height: 12),
            Text(_name.isEmpty ? 'Traveler' : _name,
                style:
                    const TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
            const SizedBox(height: 3),
            Text(_email, style: const TextStyle(color: Color(0xFF85859A))),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.manage_accounts_outlined),
              title: const Text('Manage account'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _editAccount,
            ),
            ListTile(
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Sign out'),
              onTap: () => setState(() => _signedIn = false),
            ),
          ],
        ),
      );

  void _submitAuth() {
    final email = _emailController.text.trim();
    if (!email.contains('@') || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid email and password.')),
      );
      return;
    }
    setState(() {
      _email = email;
      _name = _nameController.text.trim();
      _signedIn = true;
    });
  }

  Future<void> _editAccount() async {
    _nameController.text = _name;
    _emailController.text = _email;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Manage account'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name')),
            TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save')),
        ],
      ),
    );
    if (saved == true) {
      setState(() {
        _name = _nameController.text.trim();
        _email = _emailController.text.trim();
      });
    }
  }
}
