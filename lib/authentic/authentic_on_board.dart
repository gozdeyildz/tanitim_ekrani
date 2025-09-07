import 'package:flutter/material.dart';
import 'package:tanitim_ekrani/authentic/authentic_board.dart';

class _ImagePath {
  static final bambi = 'bambi';
}

extension on String {
  String get png => 'assets/img/$this.png';
}

class AuthenticView extends StatefulWidget {
  const AuthenticView({super.key});

  @override
  State<AuthenticView> createState() => _AuthenticViewState();
}

class _AuthenticViewState extends State<AuthenticView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(flex: 2, child: _BodyHeader()),
          Expanded(
            flex: 1,
            child: _BodySubView(AuthenticBoard(
                title: "Best Quality etc etc...",
                description: "Explore the 2025's best films...")),
          )
        ],
      ),
    );
  }
}

class _BodyHeader extends StatelessWidget {
  const _BodyHeader({
    super.key,
  });
  //static const _imgPath = 'assets/img/bambi.jpeg';

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      _ImagePath.bambi.png,
      fit: BoxFit.fill,
      scale: 0.5,
      width: 400,
      height: 400,
    );
  }
}

class _BodySubView extends StatelessWidget {
  const _BodySubView(this.model);
  final AuthenticBoard model;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          _EmptyHeight(),
          Text(model.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize:
                      Theme.of(context).textTheme.headlineLarge?.fontSize)),
          Text(model.description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w300,
                  )),
          _EmptyHeight(),
          _GetStarted(),
        ],
      ),
    );
  }
}

class _GetStarted extends StatelessWidget {
  const _GetStarted({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor:
                Theme.of(context).colorScheme.error.withOpacity(0.8)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.5,
              child: Center(child: Text("Get Started"))),
        ));
  }
}

class _EmptyHeight extends StatelessWidget {
  const _EmptyHeight({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 24);
  }
}
