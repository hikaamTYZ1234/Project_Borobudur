import 'package:flutter/material.dart';

class GaleriFotoPage extends StatelessWidget {
  const GaleriFotoPage({super.key});

  final List<String> fotoBorobudur = const [
    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwepZ056S3_iUVMm26Dn4yzu1uWknM_dmeobbI9wuBTOFmqGi9WLO54_VFP1Av6tdVdT0BW7qbXnFDRXv5Dk2hL7bXUmV99YQLR7-_UvBES7i6Dn409Z-2H0FGvtRpUnlrsO91JQ=w408-h306-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwerjF_GlINL2DWpikM0IO2q87Uge2HdMZBR0akEwnHd5-ZfyViTMzhn9V1AXYIB8hr7FomB36in4RHpZh1l8MkQLQaHNfnAfzM1UapdH6Ak3ZmteOBuvSawR31AF8t_YUGriquQK=w465-h240-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwerMLAOhONUKeZWJ_prYJUV8ZurDEx3tznBQT-t1zgSQQq8_T-zd-_IMTk4NGZcLMrSyZLS7GGagtUs59UYXZD67IBEQ75tvDi2IW9IvteMdQaAaGGlcWdltd-nmiX5kQctoL02R=w408-h306-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwerlmMLdNr2V0NdHSn1qExi0uP16eDjhx35KxTilhuIcw-6RieklmCobVvSyvLK_2dJ1BPbFmr0dJ9kaM7rtjaYeI3Xjs3aDmiogPfHEXXTjclPIb1HuolXgMx_ewp7FjrzLUN53=w408-h544-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAweolhsOFaS2yweVuQOXtC2CMFMoUFHdUTO-Pja2EcGtpJwMr-LBR1iNXO0aPKGcMU9OvIXm00DIq1EkwzPhLT5xoBzE-zik4z-fdRYjkfkECE4CtASpQFGF2xTU4p9JkphXqgfSMrCPLfg0j=w408-h285-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwepIKCuDQdJDbuyikRT_Zb2hbXlCfXCSpyNmwlZbcV2aj2a1rdVTc0BTfn9mTosMwUKDzOR84sGql5wHYssCXbEltNI3sLqKOUJ56YV4tbfaa-GOnpsJZRf_BtGHVQvWjKXml7oi_X0qjION=w426-h240-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAwepdkBXcXNIlhtet5i5FLHE9fdycRHihR-Rb0mCd0c8Xgr7ZvSNfawEatQ-Cm1r2CwseipJFunB1bF2BhkkTIMEfgvt0j5WteCzhS-0pEEjAHsacMukEKduFu6MSuTZQIsL8vFAc=w408-h272-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAweobn6RruD2IW67UO4CwMbhUVfOKgtfKWvUkHAbaP8L53cEDSaBZkfRZFnjWO3E2rm-YoiuUUAa4-yRy0wscxjfrRlWjBqSwbKWokP7-fpKUUmM8ZUo8h6wOpcCbvhJpx0BL8jK3pLJPaUaH=w408-h307-k-no',

    'https://lh3.googleusercontent.com/gps-cs-s/AHVAweqMB9BzmFXTsNikv9UesJ1BbKuGD8hG9CBWevYuOdT8ejYGGVkCfCjTnTX1LNTg2THD4a98YIR_xIlxDsZDe1yXGradwJozIoEqC1tG0fmEo0cnNZlrYmKdfbSmO1rsKL6iYzpfaw=w426-h240-k-no',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeri Candi Borobudur'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.extent(
          maxCrossAxisExtent: 200,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1,
          children: fotoBorobudur.map((url) {
            return GestureDetector(
              onTap: () {
                _showImageDialog(context, url);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 30,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
