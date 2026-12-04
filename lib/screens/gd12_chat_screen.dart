import 'package:flutter/material.dart';
import '../app_theme.dart';

// =====================================================
// DỮ LIỆU TIN NHẮN
// =====================================================

class ChatMessage {
  final String message;
  final String time;
  final bool isMine;

  const ChatMessage({
    required this.message,
    required this.time,
    required this.isMine,
  });
}

// =====================================================
// MÀN HÌNH TRÒ CHUYỆN
// =====================================================

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  // CONTROLLER
  final messageController = TextEditingController();
  final scrollController = ScrollController();

  // DANH SÁCH TIN NHẮN
  // Tin mới nhất được lưu ở vị trí đầu tiên.
  final List<ChatMessage> messages = [
    const ChatMessage(
      message: 'Cảm ơn Shop nhé!',
      time: '10:05',
      isMine: true,
    ),

    const ChatMessage(
      message: 'Dạ, rất vui được hỗ trợ bạn!',
      time: '10:04',
      isMine: false,
    ),

    const ChatMessage(
      message: 'Tôi muốn kiểm tra đơn hàng của mình.',
      time: '10:02',
      isMine: true,
    ),

    const ChatMessage(
      message: 'Chào bạn! ShopEasy có thể hỗ trợ gì cho bạn?',
      time: '10:00',
      isMine: false,
    ),
  ];

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  // =================================================
  // THANH TIÊU ĐỀ
  // =================================================

  Widget buildChatHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.fieldBackground,
          child: Icon(
            Icons.support_agent,
            color: AppColors.primary,
            size: 25,
          ),
        ),

        const SizedBox(width: 10),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hỗ trợ ShopEasy',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 3),

              Row(
                children: [
                  Icon(
                    Icons.circle,
                    color: Colors.green,
                    size: 8,
                  ),

                  SizedBox(width: 5),

                  Text(
                    'Đang hoạt động',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =================================================
  // BONG BÓNG TIN NHẮN
  // =================================================

  Widget buildMessageBubble(ChatMessage item) {
    final isMine = item.isMine;

    return Align(
      alignment: isMine
          ? Alignment.centerRight
          : Alignment.centerLeft,

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),

        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),

          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),

            decoration: BoxDecoration(
              color: isMine
                  ? AppColors.primary
                  : AppColors.fieldBackground,

              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(
                  isMine ? 16 : 4,
                ),
                bottomRight: Radius.circular(
                  isMine ? 4 : 16,
                ),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.message,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: isMine
                        ? Colors.white
                        : AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  item.time,
                  style: TextStyle(
                    fontSize: 10,
                    color: isMine
                        ? Colors.white70
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =================================================
  // NGÀY GỬI TIN NHẮN
  // =================================================

  Widget buildDateDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Text(
          'Hôm nay',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  // =================================================
  // DANH SÁCH TIN NHẮN
  // =================================================

  Widget buildMessageList() {
    return ListView.builder(
      controller: scrollController,

      // TIN MỚI NHẤT NẰM Ở DƯỚI
      reverse: true,

      // CỘNG THÊM MỘT ITEM NGÀY THÁNG
      itemCount: messages.length + 1,

      itemBuilder: (context, index) {

        // NGÀY HIỆN Ở PHÍA TRÊN CUỘC TRÒ CHUYỆN
        if (index == messages.length) {
          return buildDateDivider();
        }

        return buildMessageBubble(
          messages[index],
        );
      },
    );
  }

  // =================================================
  // TỰ ĐỘNG CUỘN XUỐNG KHI CÓ TIN NHẮN MỚI
  // =================================================

  void scrollToLatestMessage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !scrollController.hasClients) {
        return;
      }

      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  // =================================================
  // GỬI TIN NHẮN
  // =================================================

  void sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) {
      return;
    }

    final now = TimeOfDay.now();

    final formattedTime =
        '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      messages.insert(
        0,
        ChatMessage(
          message: text,
          time: formattedTime,
          isMine: true,
        ),
      );
    });

    messageController.clear();

    scrollToLatestMessage();
  }

  // =================================================
  // Ô NHẬP TIN NHẮN
  // =================================================

  Widget buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),

      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Ô NHẬP
          Expanded(
            child: TextField(
              controller: messageController,

              textInputAction: TextInputAction.send,

              minLines: 1,
              maxLines: 4,

              onSubmitted: (_) {
                sendMessage();
              },

              decoration: InputDecoration(
                hintText: 'Nhập tin nhắn...',
                filled: true,
                fillColor: AppColors.fieldBackground,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // NÚT GỬI
          SizedBox(
            width: 44,
            height: 44,
            child: IconButton(
              onPressed: sendMessage,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(
                Icons.send,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // KHÔNG ĐỂ KEYBOARD TỰ THAY ĐỔI BODY
      resizeToAvoidBottomInset: false,

      // THANH TIÊU ĐỀ
      appBar: AppBar(
        title: buildChatHeader(),
      ),

      // DANH SÁCH TIN NHẮN
      body: SafeArea(
        child: buildMessageList(),
      ),

      // Ô NHẬP CỐ ĐỊNH Ở ĐÁY
      // VIEWINSETS ĐẨY Ô NHẬP LÊN KHI KEYBOARD HIỆN
      bottomNavigationBar: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,

        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),

        child: SafeArea(
          top: false,
          child: buildMessageInput(),
        ),
      ),
    );
  }
}