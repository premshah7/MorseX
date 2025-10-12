import 'package:morse_code/utils/exports.dart';

class DashboardPage1 extends StatelessWidget {
  final MorseController controller = Get.put(MorseController());
  final TextEditingController textController = TextEditingController();

  final RxList<Map<String, dynamic>> _conversationHistory = <Map<String, dynamic>>[].obs;

  // Reactive flags for button active states
  final RxBool isVibrating = false.obs;
  final RxBool isPlayingSound = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      extendBodyBehindAppBar: true,
      endDrawer: Drawer(
        backgroundColor: const Color(0xFF0A0E27),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF4ECDC4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Text(
                "Morse Code Translator",
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.school, color: Colors.white),
              title: const Text("Learn Morse", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LearnMorsePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.feedback, color: Colors.white),
              title: const Text("Feedback", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FeedbackPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text("About Us", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DeveloperPage()),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Morse Code Translator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Builder(
            builder: (ctx) => IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () => Scaffold.of(ctx).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0E27),
              Color(0xFF1A1D3A),
              Color(0xFF2A2D5A)
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      _buildToggleModeSection(),
                      const SizedBox(height: 15),
                      _buildInputSection(),
                      const SizedBox(height: 15),
                      _buildConvertButton(),
                      const SizedBox(height: 15),
                      _buildOutputSection(),
                      const SizedBox(height: 10),
                      _buildHistorySection(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleModeSection() {
    return Obx(() => AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              controller.isMorseToText.value
                  ? Icons.code
                  : Icons.text_fields,
              color: const Color(0xFF6C63FF),
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Current Mode",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  controller.isMorseToText.value
                      ? "Morse ➝ Text"
                      : "Text ➝ Morse",
                  key: ValueKey(controller.isMorseToText.value),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              controller.toggleMode();
              textController.clear();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4ECDC4).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.swap_horiz, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text(
                    "Switch",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.edit, color: Color(0xFF6C63FF), size: 20),
              ),
              const SizedBox(width: 12),
              const Text(
                "Input",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Obx(() => Text(
                "${controller.inputText.value.length} chars",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 12,
                ),
              )),
            ],
          ),
          const SizedBox(height: 10),
          Obx(() => TextField(
            controller: textController,
            onChanged: (value) {
              controller.inputText.value = value;
            },
            onSubmitted: (value) => controller.convert(),
            style: const TextStyle(color: Colors.white, fontSize: 16),
            maxLines: 4,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              hintText: controller.isMorseToText.value
                  ? "Enter Morse Code (separate with space)\nExample: ... --- ..."
                  : "Enter Text to Convert\nExample: Hello World",
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 14,
              ),
              filled: true,
              fillColor: Colors.black.withOpacity(0.2),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(15),
              suffixIcon: controller.inputText.value.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.white70),
                onPressed: () {
                  textController.clear();
                  controller.inputText.value = '';
                  controller.convertedText.value = '';
                },
              )
                  : null,
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildConvertButton() {
    return Center(
      child: GestureDetector(
        onTap: () async {
          if (await Vibration.hasVibrator() ?? false) {
            Vibration.vibrate(duration: 100);
          }
          controller.convert();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.red, Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.transform, color: Colors.white, size: 24),
              SizedBox(width: 12),
              Text(
                "Convert",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOutputSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF4ECDC4).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.output, color: Color(0xFF4ECDC4), size: 20),
              ),
              const SizedBox(width: 12),
              const Text(
                "Output",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: SingleChildScrollView(
              child: Obx(() => AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  controller.convertedText.value.isEmpty
                      ? "Converted text will appear here..."
                      : controller.convertedText.value,
                  key: ValueKey(controller.convertedText.value),
                  style: TextStyle(
                    color: controller.convertedText.value.isEmpty
                        ? Colors.white.withOpacity(0.5)
                        : Colors.white,
                    fontSize: 16,
                    letterSpacing:
                    !controller.isMorseToText.value ? 2.0 : 0.5,
                    fontFamily: !controller.isMorseToText.value
                        ? 'monospace'
                        : null,
                  ),
                ),
              )),
            ),
          ),
          const SizedBox(height: 12),
          Obx(() => controller.convertedText.value.isNotEmpty
              ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildOutputButton(
                icon: Icons.copy,
                onTap: () {
                  Clipboard.setData(ClipboardData(
                      text: controller.convertedText.value));
                  Get.snackbar(
                    'Success',
                    'Text copied to clipboard!',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: const Color(0xFF4ECDC4),
                    colorText: Colors.white,
                    duration: const Duration(seconds: 2),
                  );
                },
              ),
              _buildOutputButton(
                icon: Icons.bookmark_add,
                onTap: _addToHistory,
              ),
              // Vibrate button with color change
              Obx(() => _buildOutputButton(
                icon: Icons.vibration,
                onTap: () async {
                  if (controller.convertedText.value.isNotEmpty && !controller.isMorseToText.value) {
                    isVibrating.value = true;
                    await MorseModel.vibrateMorseCode(controller.convertedText.value);
                    isVibrating.value = false;
                  }
                },
                color: isVibrating.value ? Colors.greenAccent : Colors.white70,
              )),
              // Sound button with color change
              Obx(() => _buildOutputButton(
                icon: Icons.volume_up,
                onTap: () async {
                  if (controller.convertedText.value.isNotEmpty && !controller.isMorseToText.value) {
                    isPlayingSound.value = true;
                    await MorseModel.playMorseSound(controller.convertedText.value);
                    isPlayingSound.value = false;
                  }
                },
                color: isPlayingSound.value ? Colors.greenAccent : Colors.white70,
              )),
            ],
          )
              : const SizedBox()),
        ],
      ),
    );
  }

  Widget _buildOutputButton({required IconData icon, required VoidCallback onTap, Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: (color ?? Colors.white70).withOpacity(0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? Colors.white70, size: 20),
      ),
    );
  }

  Widget _buildHistorySection() {
    return Obx(() => _conversationHistory.isNotEmpty
        ? Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.white.withOpacity(0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history, color: Colors.white70, size: 16),
              const SizedBox(width: 8),
              Text(
                "Recent Conversions (${_conversationHistory.length})",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () async {
                  final confirm = await showDialog<bool>(
                    context: Get.context!,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: const Color(0xFF1A1D3A),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      title: const Text(
                        'Confirm Clear History',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      content: const Text(
                        'Are you sure you want to clear the conversion history?',
                        style: TextStyle(color: Colors.white70),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(false),
                          child: const Text('Cancel', style: TextStyle(color: Color(0xFF6C63FF))),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(true),
                          child: const Text('Clear', style: TextStyle(color: Color(0xFFFF5252))),
                        ),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    _conversationHistory.clear();
                    Get.snackbar(
                      'Cleared',
                      'History cleared successfully!',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                      duration: const Duration(seconds: 2),
                    );
                  }
                },
                child: const Icon(Icons.clear_all, color: Colors.white70, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _conversationHistory.length,
              itemBuilder: (context, index) {
                final item = _conversationHistory[index];
                return GestureDetector(
                  onTap: () {
                    textController.text = item['input'];
                    controller.inputText.value = item['input'];
                    controller.convertedText.value = item['output'];
                    controller.isMorseToText.value = item['mode'] == 'morse_to_text';
                  },
                  child: Container(
                    width: 120,
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['input'].toString().length > 12
                              ? '${item['input'].toString().substring(0, 12)}...'
                              : item['input'].toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['output'].toString().length > 12
                              ? '${item['output'].toString().substring(0, 12)}...'
                              : item['output'].toString(),
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 10,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          item['mode'] == 'morse_to_text' ? 'M→T' : 'T→M',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    )
        : const SizedBox());
  }

  void _addToHistory() {
    if (controller.inputText.value.isNotEmpty && controller.convertedText.value.isNotEmpty) {
      final historyItem = {
        'input': controller.inputText.value,
        'output': controller.convertedText.value,
        'mode': controller.isMorseToText.value ? 'morse_to_text' : 'text_to_morse',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      _conversationHistory.insert(0, historyItem);
      if (_conversationHistory.length > 5) {
        _conversationHistory.removeRange(5, _conversationHistory.length);
      }
      Get.snackbar(
        'Saved',
        'Conversion added to history!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF6C63FF),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }
}
