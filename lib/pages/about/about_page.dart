import 'package:fluent_ui/fluent_ui.dart';
import 'package:rapidefi/pages/shared/widgets/link_button_row.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    return ScaffoldPage.scrollable(
      header: const PageHeader(
        title: Text('About CORE HACKINS EFI TOOL'),
        commandBar: LinkButtonRow(
          mainAxisAlignment: MainAxisAlignment.end,
          items: [
            LinkButtonItem(
              url: 'https://github.com/DrKatscore/CORE-HACKINS-EFI-TOOL',
              buttonText: 'CORE HACKINS GitHub',
              icon: FluentIcons.open_source,
            ),
            LinkButtonItem(
              url: 'tel:+256702305541',
              buttonText: 'Contact: 0702305541',
              icon: FluentIcons.phone,
            ),
          ],
        ),
      ),
      children: const [
        Text(
          'CORE HACKINS EFI TOOL helps users prepare and customize EFI folders '
          'for supported Hackintosh configurations. Review your hardware and '
          'configuration carefully before using an exported EFI.',
        ),
        SizedBox(height: 18),
        Text(
          'Support and enquiries',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        Text('Phone: 0702305541'),
        SizedBox(height: 18),
        Text(
          'Open-source acknowledgement',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        Text(
          'This customized edition is based on RapidEFI-Tool by JeoJay127. '
          'The original project attribution and AGPL-3.0 licence are retained. '
          'CORE HACKINS branding and modifications do not change the original '
          'licence obligations.',
        ),
        SizedBox(height: 8),
        LinkButtonRow(
          mainAxisAlignment: MainAxisAlignment.start,
          items: [
            LinkButtonItem(
              url: 'https://github.com/JeoJay127/RapidEFI-Tool',
              buttonText: 'Original RapidEFI project',
              icon: FluentIcons.open_source,
            ),
            LinkButtonItem(
              url: 'https://www.gnu.org/licenses/agpl-3.0.html',
              buttonText: 'AGPL-3.0 licence',
              icon: FluentIcons.document,
            ),
          ],
        ),
      ],
    );
  }
}
