import 'package:flutter/material.dart';
import 'package:portfolio/API/controller/api_repository.dart';
import 'package:portfolio/API/model/api_model.dart';
import 'package:portfolio/API/model/info.dart';
import 'package:portfolio/features/contact/controller/contact.dart';
import 'package:portfolio/features/contact/controller/connect_direct.dart';
import 'package:portfolio/features/contact/controller/message.dart';
import 'package:portfolio/features/contact/model/work.dart';
import 'package:portfolio/features/home/model/headerdata.dart';
import 'package:portfolio/shared/components/divider.dart';
import 'package:portfolio/shared/style/style.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late Future<ApiModel> apiModelFuture;
  Info? _info;

  @override
  void initState() {
    super.initState();
    apiModelFuture = loadApiModel();
  }

  Future<ApiModel> loadApiModel() {
    return ApiRepository().loadApiModel();
  }

  void _retryLoadContactContent() {
    setState(() {
      apiModelFuture = loadApiModel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          apiModelFuture = loadApiModel();
        });
        await apiModelFuture;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: _info != null
                    ? NetworkImage(_info!.image)
                    : null,
                radius: 20,
                child: _info == null
                    ? const Icon(Icons.person, size: 20)
                    : null,
              ),
              SizedBox(width: 85),
              Text(
                headerdata[2].name,
                style: AppStyle.headline1.copyWith(fontSize: 18),
              ),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(headerdata[2].icon)),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(2),
            child: AppDivider(),
          ),
        ),
        body: FutureBuilder<ApiModel>(
          future: apiModelFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return _ContactMessage(
                title: 'Backend connection failed',
                message:
                    'Start the backend and check API_BASE_URL, then try again.',
                actionLabel: 'Try again',
                onActionPressed: _retryLoadContactContent,
              );
            }

            final content = snapshot.data;
            if (content == null) {
              return const _ContactMessage(
                title: 'No backend contact data yet',
                message: 'Add active contact and social records first.',
              );
            }
            if (_info == null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(
                  () => _info = content.info.isNotEmpty
                      ? content.info.first
                      : null,
                );
              });
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(title, style: AppStyle.headline2),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    child: Text(
                      description,
                      style: AppStyle.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),
                  if (content.contactme.isNotEmpty)
                    ConnectDirect(contactme: content.contactme),
                  SizedBox(height: 10),
                  if (content.social.isNotEmpty)
                    Contact(social: content.social),
                  SizedBox(height: 10),
                  Message(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ContactMessage extends StatelessWidget {
  const _ContactMessage({
    required this.title,
    required this.message,
    this.actionLabel,
    this.onActionPressed,
  });

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: AppStyle.headline3, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppStyle.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onActionPressed != null) ...[
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: onActionPressed,
                icon: const Icon(Icons.refresh),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
