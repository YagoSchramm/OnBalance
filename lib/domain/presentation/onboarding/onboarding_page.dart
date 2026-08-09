import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_theme.dart';
import 'onboarding_state.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, this.onFinish});

  final VoidCallback? onFinish;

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
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: Row(
                      children: List.generate(OnboardingState.totalPages, (i) {
                        final active = i <= state.page;
                        return Expanded(
                          child: Container(
                            height: 4,
                            margin: EdgeInsets.only(
                              right: i == OnboardingState.totalPages - 1 ? 0 : 6,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? colorScheme.primary
                                  : colorScheme.outline.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  Expanded(
                    child: PageView(
                      controller: state.controller,
                      onPageChanged: state.onPageChanged,
                      children: [
                        // Página 1 — pareamento via BLE.
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 132,
                                height: 132,
                                decoration: const BoxDecoration(
                                  gradient: AppTheme.glowGradient,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.bluetooth_connected_rounded,
                                  size: 56,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 32),
                              Text(
                                'Conecte sua balança inteligente',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Pareie sua balança de bioimpedância via '
                                'Bluetooth Low Energy e comece a capturar '
                                'medições em segundos, sem digitar nada '
                                'manualmente.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Página 2 — peso e composição corporal.
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 132,
                                height: 132,
                                decoration: const BoxDecoration(
                                  gradient: AppTheme.glowGradient,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.monitor_weight_outlined,
                                  size: 56,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 32),
                              Text(
                                'Peso e composição corporal',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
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
                              const SizedBox(height: 24),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  Chip(
                                    avatar: Icon(
                                      Icons.scale_outlined,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: const Text('Peso'),
                                  ),
                                  Chip(
                                    avatar: Icon(
                                      Icons.water_drop_outlined,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: const Text('Gordura'),
                                  ),
                                  Chip(
                                    avatar: Icon(
                                      Icons.fitness_center_outlined,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: const Text('Massa muscular'),
                                  ),
                                  Chip(
                                    avatar: Icon(
                                      Icons.show_chart_rounded,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: const Text('IMC'),
                                  ),
                                  Chip(
                                    avatar: Icon(
                                      Icons.opacity_outlined,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: const Text('Hidratação'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Página 3 — evolução e metas.
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.borderRadius),
                                child: Image.asset(
                                  'assets/images/Landing_page_image.png',
                                  height: 260,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 32),
                              Text(
                                'Veja sua evolução',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Gráficos de tendência e metas de peso te '
                                'mostram, de forma clara, se você está no '
                                'caminho certo ao longo do tempo.',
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
                            onPressed: state.skip,
                            child: const Text('Pular'),
                          )
                        else
                          const SizedBox(width: 64),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: state.next,
                          child: Text(state.isLastPage ? 'Começar' : 'Avançar'),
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