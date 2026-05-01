import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/helpers.dart';
import '../controllers/support_chat_controller.dart';

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final SupportChatController ctrl = Get.put(SupportChatController());
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    final text = _messageController.text;
    _messageController.clear();
    ctrl.sendMessage(text).then((_) => _scrollToBottom());
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: Icon(Icons.close, color: AppColors.textPrimary, size: 22.sp),
          onPressed: () {
            // Returns to the previous screen (Home if opened from there)
            Get.back();
          },
        ),
        centerTitle: true,
        title: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.face_retouching_natural, color: const Color(0xFFE91E63), size: 18.sp),
                SizedBox(width: 8.w),
                Text(
                  'Fashion Oracle AI',
                  style: AppTextStyles.heading3.copyWith(fontSize: 16.sp),
                ),
              ],
            ),
            Obx(() => Text(
                  ctrl.isLoading.value ? 'Oracle is thinking...' : 'Streaming enabled',
                  style: TextStyle(
                    color: ctrl.isLoading.value ? AppColors.primary : Colors.green,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                )),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                  itemCount: ctrl.messages.length + 1, // +1 for chips/bottom spacing
                  itemBuilder: (context, index) {
                    if (index == ctrl.messages.length) {
                      return Column(
                        children: [
                          _buildQuickActions(),
                          SizedBox(height: 20.h),
                        ],
                      );
                    }
                    final msg = ctrl.messages[index];
                    return _buildChatBubble(msg['text'], msg['isMe'], msg['time']);
                  },
                )),
          ),
          Obx(() => ctrl.isLoading.value
              ? Padding(
                  padding: EdgeInsets.only(left: 16.w, bottom: 16.h),
                  child: _buildTypingIndicator(),
                )
              : const SizedBox.shrink()),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    if (ctrl.messages.length > 2) return const SizedBox.shrink();
    
    final suggestions = [
      'Wedding outfit ideas?',
      'Best colors for skin tone?',
      'Current winter trends?',
      'How to style a blazer?',
    ];

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 8.w, bottom: 12.h),
            child: Text(
              'SUGGESTIONS',
              style: AppTextStyles.subtitle.copyWith(fontSize: 8.sp, letterSpacing: 1.5, color: AppColors.textHint),
            ),
          ),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: suggestions.map((s) => _buildSuggestionChip(s)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return GestureDetector(
      onTap: () => ctrl.sendMessage(text).then((_) => _scrollToBottom()),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(fontSize: 11.sp, color: AppColors.primary, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _dot(0),
          SizedBox(width: 4.w),
          _dot(1),
          SizedBox(width: 4.w),
          _dot(2),
        ],
      ),
    );
  }

  Widget _dot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 200)),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2 + (value * 0.8)),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }

  Widget _buildChatBubble(String text, bool isMe, String time) {
    if (text.isEmpty && !isMe) return const SizedBox.shrink(); // Don't show empty bot bubbles

    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            Container(
              margin: EdgeInsets.only(top: 4.h),
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(Icons.auto_awesome, color: AppColors.primary, size: 16.sp),
              ),
            ),
            SizedBox(width: 8.w),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onLongPress: () {
                    Clipboard.setData(ClipboardData(text: text));
                    Helpers.showInfoSnackbar('Message copied to clipboard');
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      gradient: isMe
                          ? LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primary.withValues(alpha: 0.85)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: isMe ? null : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.r),
                        topRight: Radius.circular(20.r),
                        bottomLeft: isMe ? Radius.circular(20.r) : Radius.zero,
                        bottomRight: isMe ? Radius.zero : Radius.circular(20.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (isMe ? AppColors.primary : Colors.black)
                              .withValues(alpha: 0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                      border: isMe
                          ? null
                          : Border.all(
                              color: AppColors.accent.withValues(alpha: 0.1),
                              width: 1,
                            ),
                    ),
                    child: isMe
                        ? Text(
                            text,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        : MarkdownBody(
                            data: text,
                            styleSheet: MarkdownStyleSheet(
                              p: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textPrimary,
                                height: 1.6,
                                fontSize: 14.sp,
                              ),
                              strong: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                              h1: AppTextStyles.heading2.copyWith(fontSize: 18.sp),
                              h2: AppTextStyles.heading3.copyWith(fontSize: 16.sp, color: AppColors.primary),
                              h3: AppTextStyles.heading3.copyWith(fontSize: 14.sp),
                              listBullet: TextStyle(color: AppColors.accent),
                              blockquoteDecoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border(
                                  left: BorderSide(
                                    color: AppColors.accent,
                                    width: 3,
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  time,
                  style: TextStyle(
                    color: AppColors.textHint,
                    fontSize: 9.sp,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (isMe) ...[
            SizedBox(width: 8.w),
            Container(
              margin: EdgeInsets.only(top: 4.h),
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(Icons.person_outline, color: AppColors.primary, size: 16.sp),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 32.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            border: Border(
              top: BorderSide(
                color: AppColors.accent.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
          ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: _messageController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Ask your fashion oracle...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.textHint),
                ),
                style: TextStyle(fontSize: 14.sp),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Obx(() => GestureDetector(
                onTap: ctrl.isLoading.value ? null : _sendMessage,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: ctrl.isLoading.value ? AppColors.textHint : AppColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      if (!ctrl.isLoading.value)
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ),
                  child: Icon(
                    ctrl.isLoading.value ? Icons.hourglass_empty_rounded : Icons.send_rounded,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
              )),
        ],
      ),
    ),
    ),
    );
  }
}
