import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';
import 'package:gallery_saver/gallery_saver.dart';
import 'package:path_provider/path_provider.dart';

// --- Constantes e Configurações ---
const String assetBase = "assets/images/";
final List<String> designsDeCartaz = [
  'image_1.png',
  'image_2.png',
  'image_3.png',
  'image_4.png',
  'image_5.png',
];

final Map<String, List<double>> cartazConfig = {
  'image_1.png': [190, 150, 106],
  'image_2.png': [175, 150, 80],
  'image_3.png': [175, 130, 105],
  'image_4.png': [200, 142, 65],
  'image_5.png': [190, 120, 100],
};

final Map<String, double> nomeConfig = {
  'image_1.png': 260.0,
  'image_2.png': 240.0,
  'image_3.png': 240.0,
  'image_4.png': 260.0,
  'image_5.png': 30.0,
};

const Color goldColor = Color.fromRGBO(255, 204, 102, 1.0);
const Color white = Color(0xFFFFFFFF);
const Color blackColor = Color(0xFF000000);
const Color buttonColorGallery = Color.fromRGBO(102, 51, 153, 1.0);
const Color buttonColorCamera = Color.fromARGB(255, 13, 85, 169);
const Color buttonColorName = Color.fromARGB(255, 13, 169, 130);
const Color buttonColorSave = Color.fromARGB(255, 255, 87, 34);
const Color inputFieldColor = Colors.transparent;
const Color photoPlaceholderColor = Color.fromRGBO(255, 255, 153, 1.0);
const String customFontFamily = 'CartazFont';
final List<String> _designsSemNome = ['image_4.png', 'image_5.png'];

// --- Classe Principal ---
class CartazDeProcuradoScreen extends StatefulWidget {
  const CartazDeProcuradoScreen({super.key});

  @override
  State<CartazDeProcuradoScreen> createState() =>
      _CartazDeProcuradoScreenState();
}

class _CartazDeProcuradoScreenState extends State<CartazDeProcuradoScreen> {
  Uint8List? _fotoUsuarioBytes;
  String _designCartazAtual = designsDeCartaz.first;
  final ImagePicker _picker = ImagePicker();

  String _nomeProcurado = "Seu Nome Aqui";
  final TextEditingController _nameController = TextEditingController();
  final ScreenshotController _screenshotController = ScreenshotController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // --- Funções ---
  Future<void> _selecionarFoto(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _fotoUsuarioBytes = bytes;
      });
    }
  }

  void _mudarDesign(String novoDesign) {
    setState(() {
      _designCartazAtual = novoDesign;
    });
  }

  Future<bool> _checarESolicitarPermissao() async {
    PermissionStatus status =
        await (Theme.of(context).platform == TargetPlatform.iOS
                ? Permission.photos
                : Permission.storage)
            .request();

    if (status.isGranted || status.isLimited) {
      return true;
    } else if (status.isPermanentlyDenied) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Permissão negada permanentemente. Habilite o acesso à galeria nas configurações.',
            ),
          ),
        );
        openAppSettings();
      }
      return false;
    } else {
      return false;
    }
  }

  Future<void> _salvarImagemNaGaleria() async {
    if (!mounted) return;

    final hasPermission = await _checarESolicitarPermissao();
    if (!hasPermission) return;

    final Uint8List? image = await _screenshotController.capture();

    if (image == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Erro: Não foi possível capturar a imagem.'),
          ),
        );
      }
      return;
    }

    final directory = await getTemporaryDirectory();
    final path =
        '${directory.path}/CartazProcurado_${DateTime.now().millisecondsSinceEpoch}.png';
    File(path).writeAsBytesSync(image);

    final bool? success = await GallerySaver.saveImage(path);

    String message = (success ?? false)
        ? "Imagem salva com sucesso na Galeria!"
        : "Erro ao salvar a imagem. Verifique as permissões.";

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _showNameInputDialog() async {
    if (_designsSemNome.contains(_designCartazAtual)) return;

    _nameController.text =
        _nomeProcurado != "Seu Nome Aqui" ? _nomeProcurado : "";

    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Digite Seu Nome/Apelido'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(hintText: "Ex: Luiz Leal"),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Confirmar'),
              onPressed: () {
                setState(() {
                  _nomeProcurado = _nameController.text.isEmpty
                      ? "Seu Nome Aqui"
                      : _nameController.text;
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextoNome() {
    if (_designsSemNome.contains(_designCartazAtual)) {
      return const SizedBox.shrink();
    }

    final double top = nomeConfig[_designCartazAtual] ?? 30.0;
    const double nomeOffsetX = 0.0;

    return Positioned(
      top: top,
      left: 0,
      right: 0,
      child: Transform.translate(
        offset: const Offset(nomeOffsetX, 0),
        child: Center(
          child: Container(
            width: 180,
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            decoration: BoxDecoration(
              color: inputFieldColor,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              _nomeProcurado.toUpperCase(),
              style: const TextStyle(
                fontFamily: customFontFamily,
                color: blackColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFotoUsuario() {
    final config = cartazConfig[_designCartazAtual];
    final double width = config != null && config.length > 0 ? config[0] : 150;
    final double height = config != null && config.length > 1 ? config[1] : 190;
    final double top = config != null && config.length > 2 ? config[2] : 100;

    if (_fotoUsuarioBytes == null) {
      return Positioned(
        top: top,
        child: Container(
          width: width,
          height: height,
          color: photoPlaceholderColor,
        ),
      );
    }

    return Positioned(
      top: top,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: MemoryImage(_fotoUsuarioBytes!),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool mostrarBotaoNome = !_designsSemNome.contains(_designCartazAtual);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartaz de Procurado'),
        backgroundColor: blackColor,
        foregroundColor: goldColor,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('${assetBase}image_78.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text(
                    'PROCURADO!',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: goldColor,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: blackColor,
                          offset: Offset(3.0, 3.0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Cartaz com Screenshot
                  Screenshot(
                    controller: _screenshotController,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: blackColor.withOpacity(0.7),
                        border: Border.all(color: goldColor, width: 5),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 15,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            '${assetBase}$_designCartazAtual',
                            width: 250,
                            height: 350,
                            fit: BoxFit.cover,
                          ),
                          _buildFotoUsuario(),
                          _buildTextoNome(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Botão Salvar na Galeria
                  SizedBox(
                    width: 280,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: _salvarImagemNaGaleria,
                      icon: const Icon(Icons.save, color: white),
                      label: const Text('Salvar Cartaz na Galeria'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColorSave,
                        foregroundColor: white,
                        textStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        elevation: 8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Botões de seleção de foto
                  SizedBox(
                    width: 280,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () => _selecionarFoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library, color: white),
                      label: const Text('Escolher Foto da Galeria'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColorGallery,
                        foregroundColor: white,
                        textStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        elevation: 8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: 280,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () => _selecionarFoto(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt, color: white),
                      label: const Text('Tirar uma Foto com Câmera'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColorCamera,
                        foregroundColor: white,
                        textStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        elevation: 8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Botão para digitar nome
                  if (mostrarBotaoNome) ...[
                    SizedBox(
                      width: 280,
                      height: 60,
                      child: ElevatedButton.icon(
                        onPressed: _showNameInputDialog,
                        icon: const Icon(Icons.edit, color: white),
                        label: const Text('Escrever Seu Nome no Cartaz'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColorName,
                          foregroundColor: white,
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          elevation: 8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],

                  // Seleção do template do cartaz
                  const Text(
                    'Selecione o Design do Cartaz:',
                    style: TextStyle(
                      color: goldColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(color: blackColor, offset: Offset(1.0, 1.0)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10.0,
                    alignment: WrapAlignment.center,
                    children: designsDeCartaz.map((design) {
                      bool isSelected = design == _designCartazAtual;
                      return GestureDetector(
                        onTap: () => _mudarDesign(design),
                        child: Container(
                          width: 50,
                          height: 70,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isSelected ? Colors.redAccent : goldColor,
                              width: isSelected ? 4 : 2,
                            ),
                            borderRadius: BorderRadius.circular(5),
                            image: DecorationImage(
                              image: AssetImage('${assetBase}$design'),
                              fit: BoxFit.cover,
                              opacity: isSelected ? 1.0 : 0.6,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
