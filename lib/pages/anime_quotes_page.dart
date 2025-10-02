import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/anime_quote.dart';
import '../services/anime_quote_service.dart';
import 'test_cats_page.dart';

class AnimeQuotesPage extends StatefulWidget {
  const AnimeQuotesPage({super.key});

  @override
  State<AnimeQuotesPage> createState() => _AnimeQuotesPageState();
}

class _AnimeQuotesPageState extends State<AnimeQuotesPage> {
  final AnimeQuoteService _quoteService = AnimeQuoteService();
  
  // Локальная цитата по умолчанию
  final AnimeQuote _localQuote = AnimeQuote(
    content: "Сила не в том, чтобы никогда не падать, а в том, чтобы подниматься каждый раз, когда падаешь.",
    characterName: "Наруто Узумаки",
    animeName: "Наруто",
  );

  AnimeQuote? _currentQuote;
  bool _isLoading = false;
  String? _error;
  int _clickCount = 0; // Счетчик кликов для алгоритма
  bool _isButtonDisabled = false; // Состояние кнопки
  int _timerSeconds = 0; // Таймер

  @override
  void initState() {
    super.initState();
    // Показываем локальную цитату при запуске
    _currentQuote = _localQuote;
    // Пытаемся загрузить цитату при запуске
    _loadInitialQuote();
  }

  Future<void> _loadInitialQuote() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final quote = await _quoteService.getRandomQuote();
      setState(() {
        _currentQuote = quote;
        _isLoading = false;
      });
    } catch (e) {
      // При ошибке оставляем локальную цитату
      setState(() {
        _currentQuote = _localQuote;
        _isLoading = false;
        _error = 'Показана локальная цитата (проблема с API)';
      });
      _hideErrorAfterDelay();
    }
  }

  Future<void> _getNewQuote() async {
    if (_isButtonDisabled) return;

    _clickCount++;

    // Если это третий клик - показываем локальную цитату и запускаем таймер
    if (_clickCount >= 3) {
      _showLocalQuoteWithTimer();
      return;
    }

    // Для первых двух кликов делаем запрос к API
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final quote = await _quoteService.getRandomQuote();
      setState(() {
        _currentQuote = quote;
        _isLoading = false;
      });
    } catch (e) {
      // При ошибке или лимите показываем локальную цитату
      setState(() {
        _currentQuote = _localQuote;
        _isLoading = false;
        _error = 'Показана локальная цитата из-за ошибки API';
      });
      _hideErrorAfterDelay();
    }
  }

  void _showLocalQuoteWithTimer() {
    setState(() {
      // Создаем новый экземпляр локальной цитаты для принудительного обновления UI
      _currentQuote = AnimeQuote(
        content: _localQuote.content,
        characterName: _localQuote.characterName,
        animeName: _localQuote.animeName,
      );
      _isLoading = false;
      _error = 'Локальная цитата (лимит запросов)';
      _isButtonDisabled = true;
      _timerSeconds = 30; // 30 секунд таймер
    });

    // Запускаем таймер
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_timerSeconds > 0) {
        setState(() {
          _timerSeconds--;
        });
        _startTimer();
      } else {
        setState(() {
          _isButtonDisabled = false;
          _clickCount = 0; // Сбрасываем счетчик
          _error = null;
        });
      }
    });
  }

  void _hideErrorAfterDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _error = null;
        });
      }
    });
  }

  Future<void> _copyToClipboard() async {
    if (_currentQuote != null) {
      final text = '"${_currentQuote!.content}"\n— ${_currentQuote!.characterName}\n${_currentQuote!.animeName}';
      await Clipboard.setData(ClipboardData(text: text));
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Цитата скопирована в буфер обмена!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Цитаты из аниме'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.pets),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TestCatsPage(),
                ),
              );
            },
            tooltip: 'Тестовая страница с котиками',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: _buildQuoteContent(),
                ),
              ),
              const SizedBox(height: 20),
              _buildButton(),
              const SizedBox(height: 10),
              // Контейнер для ошибки с фиксированной высотой
              SizedBox(
                height: 40,
                child: _error != null
                    ? AnimatedOpacity(
                        opacity: 1.0,
                        duration: const Duration(milliseconds: 300),
                        child: Text(
                          _error!,
                          style: TextStyle(
                            color: Colors.orange[700],
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuoteContent() {
    if (_isLoading) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Загружаем цитату...',
            style: TextStyle(fontSize: 16),
          ),
        ],
      );
    }

    if (_currentQuote != null) {
      return Card(
        elevation: 8,
        margin: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Котик
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Center(
                  child: Text(
                    '🐱',
                    style: TextStyle(
                      fontSize: 32,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SelectableText(
                '"${_currentQuote!.content}"',
                style: const TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 1,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 16),
              SelectableText(
                 '— ${_currentQuote!.characterName}',
                 style: TextStyle(
                   fontSize: 16,
                   fontWeight: FontWeight.bold,
                   color: Theme.of(context).primaryColor,
                 ),
                 textAlign: TextAlign.center,
               ),
               const SizedBox(height: 8),
               SelectableText(
                 _currentQuote!.animeName,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Выпадающее меню с действиями
              Center(
                child: PopupMenuButton<String>(
                  onSelected: (String value) {
                    if (value == 'copy') {
                      _copyToClipboard();
                    }
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: 'copy',
                      child: Row(
                        children: [
                          Icon(Icons.copy, size: 18),
                          SizedBox(width: 8),
                          Text('Копировать'),
                        ],
                      ),
                    ),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.more_vert, color: Colors.white, size: 18),
                        SizedBox(width: 4),
                        Text(
                          'Действия',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const Text('Нет данных для отображения');
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isButtonDisabled ? null : _getNewQuote,
        style: ElevatedButton.styleFrom(
          backgroundColor: _isButtonDisabled ? Colors.grey : Theme.of(context).primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: _isButtonDisabled
            ? Text('Подождите $_timerSeconds сек.')
            : const Text('Новая цитата'),
      ),
    );
  }
}