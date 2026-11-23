import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:finan_master_app/shared/infra/drivers/file_picker/i_file_picker_driver.dart';

class FilePickerDriver implements IFilePickerDriver {
  @override
  Future<File?> pickFile({required List<String>? allowedExtensions}) async {
    final PlatformFile? file = await FilePicker.pickFile(
      allowedExtensions: Platform.isWindows ? allowedExtensions : null,
      type: Platform.isWindows ? FileType.custom : FileType.any,
      windowsOptions: const WindowsOptions(lockParentWindow: true),
    );

    if (file == null) return null;

    return File(file.path!);
  }
}
