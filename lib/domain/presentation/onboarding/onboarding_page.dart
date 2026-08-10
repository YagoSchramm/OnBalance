import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:on_balance/domain/presentation/home/home_screen.dart';
import 'package:provider/provider.dart';

import '../app_theme.dart';
import 'onboarding_state.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  void onFinish(BuildContext context){
    Navigator.push(context,MaterialPageRoute(builder: (context) => HomeScreen(),));
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OnboardingState>(
      create: (_) => OnboardingState(onFinish: onFinish),
      child: Scaffold(
        body: SafeArea(
          child: Consumer<OnboardingState>(
            builder: (context, state, _) {
              final theme = Theme.of(context);
              final colorScheme = theme.colorScheme;

              return Column(
                children: [

                  Expanded(
                    child: PageView(
                      controller: state.controller,
                      onPageChanged: state.onPageChanged,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const SizedBox(width: 12),
                                  Text(
                                    "Seja Bem vindo ao",
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.displayMedium
                                        ?.copyWith(
                                          color: colorScheme.onSurface
                                              .withOpacity(0.7),
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const SizedBox(width: 12),
                                  Text(
                                    'On Balance',
                                    textAlign: TextAlign.left,
                                    style: theme.textTheme.displayLarge,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.borderRadius,
                                ),
                                child: Image.asset(
                                  'assets/images/widgets_image.png',
                                  height: 260,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 32),
                              Text(
                                'Acompanhe rapidamente',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'O On Balance oferece de maneira fácil e descomplicada a sua evolução.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                CupertinoIcons.bluetooth,
                                size: 56,
                                color: Theme.of(context).colorScheme.primary,
                              ),

                              const SizedBox(height: 32),
                              Text(
                                'Conexão rápida',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "Pareamento automático, não se preocupe mais em capturar manualmente suas métricas.",
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 8),
                              Text(
                                'Peso e composição corporal',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 24),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.borderRadius,
                                ),
                                child: Image.asset(
                                  'assets/images/Landing_page_image.png',
                                  height: 260,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Acompanhe peso, gordura corporal, massa '
                                'muscular, IMC e hidratação em um só lugar, '
                                'com contexto sobre o que cada métrica '
                                'significa.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(OnboardingState.totalPages, (i) {
                        final active = i == state.page;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 20 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: active
                                ? colorScheme.primary
                                : colorScheme.outline,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                    child: Row(
                      children: [
                        if (!state.isLastPage)
                          TextButton(
                            onPressed:() => state.skip(context),
                            child: const Text('Pular'),
                          )
                        else
                          const SizedBox(width: 64),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => state.next(context),

                          child: Container(
                            child: state.isLastPage
                                ? Container(
                                  padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                                    child: Icon(
                                      CupertinoIcons.checkmark_alt,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onPrimary,
                                    ),
                                  )
                                : Icon(
                                    CupertinoIcons.forward,
                                    size: 28,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
