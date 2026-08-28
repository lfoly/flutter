import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:universal_io/io.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final supabase = Supabase.instance.client;

  String? uploadedUrl;
  String? status;

  Future<void> uploadFile() async {
    try {
      setState(() {
        status = 'Selecionando arquivo...';
      });

      final result = await FilePicker.platform.pickFiles(withData: true);

      if (result == null) {
        setState(() {
          status = 'Nenhum arquivo selecionado.';
        });
        return;
      }

      final file = result.files.first;

      print('Arquivo selecionado: ${file.name}');
      print('Tamanho: ${file.size} bytes');
      print('Path local: ${file.path}');

      // Bucket
      final bucket = supabase.storage.from('arquivos');

      // Caminho do arquivo dentro do bucket
      final path =
          'arquivos/${DateTime.now().millisecondsSinceEpoch}_${file.name}';
      print('Bucket: arquivos');
      print('Path remoto: $path');

      // Obtém os bytes
      final bytes = file.bytes ?? await File(file.path!).readAsBytes();

      print('Bytes carregados: ${bytes.length}');

      setState(() {
        status = 'Enviando arquivo...';
      });

      // Upload
      final response = await bucket.uploadBinary(
        path,
        bytes,
        fileOptions: const FileOptions(upsert: true),
      );

      print('UPLOAD CONCLUÍDO: $response');

      // URL pública
      final url = bucket.getPublicUrl(path);

      print('URL: $url');

      // Verifica se o arquivo realmente aparece no Storage
      final arquivos = await bucket.list();

      print('Quantidade de arquivos no bucket: ${arquivos.length}');

      final encontrado = arquivos.any((arquivo) => arquivo.name == path);

      print('Arquivo encontrado após upload: $encontrado');

      setState(() {
        uploadedUrl = url;

        if (encontrado) {
          status = 'Upload concluído e arquivo encontrado no Storage!';
        } else {
          status =
              'Upload retornou sucesso, mas arquivo não apareceu na listagem.';
        }
      });
    } catch (e, stackTrace) {
      print('ERRO NO UPLOAD: $e');
      print(stackTrace);

      setState(() {
        status = 'Erro: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload de Arquivo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: uploadFile,
              child: const Text('Selecionar o arquivo e enviar'),
            ),
            const SizedBox(height: 20),
            if (status != null) Text(status!),
            const SizedBox(height: 20),
            if (uploadedUrl != null)
              uploadedUrl!.toLowerCase().endsWith('.jpg') ||
                      uploadedUrl!.toLowerCase().endsWith('.jpeg') ||
                      uploadedUrl!.toLowerCase().endsWith('.png')
                  ? Image.network(uploadedUrl!, height: 200)
                  : Text('Arquivo enviado: $uploadedUrl'),
          ],
        ),
      ),
    );
  }
}
