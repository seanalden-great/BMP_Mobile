// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// // Panggil Controller yang baru saja dipisah
// import '../../controllers/login_controller.dart';

// class LoginView extends StatelessWidget {
//   const LoginView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Inject Controller GetX
//     final controller = Get.put(LoginController());

//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 // Logo / Ikon Perusahaan
//                 const Icon(
//                   Icons.hexagon_rounded,
//                   size: 80,
//                   color: Color(0xFF2563EB),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'PT. BERLIAN MANDIRI PERKASA',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 1.2,
//                     color: Color(0xFF1E293B), // Slate-800
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'Enterprise Resource Planning (ERP)',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFF64748B), // Slate-500
//                   ),
//                 ),
//                 const SizedBox(height: 48),

//                 // Form Email / Username
//                 TextField(
//                   controller: controller.usernameController,
//                   decoration: InputDecoration(
//                     labelText: 'Alamat Email / Username',
//                     prefixIcon: const Icon(Icons.person_outline),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                 ),
//                 const SizedBox(height: 20),

//                 // Form Kata Sandi (Reaktif dengan Obx)
//                 Obx(() => TextField(
//                   controller: controller.passwordController,
//                   obscureText: !controller.isPasswordVisible.value,
//                   decoration: InputDecoration(
//                     labelText: 'Kata Sandi',
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         controller.isPasswordVisible.value
//                             ? Icons.visibility_off
//                             : Icons.visibility,
//                       ),
//                       onPressed: controller.togglePasswordVisibility,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                 )),
//                 const SizedBox(height: 32),

//                 // Tombol Login (Reaktif dengan Obx)
//                 Obx(() => ElevatedButton(
//                   onPressed: controller.isLoading.value ? null : controller.login,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF2563EB),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 2,
//                   ),
//                   child: controller.isLoading.value
//                       ? const SizedBox(
//                           height: 20,
//                           width: 20,
//                           child: CircularProgressIndicator(
//                             color: Colors.white,
//                             strokeWidth: 2,
//                           ),
//                         )
//                       : const Text(
//                           'MASUK SISTEM',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 1.0,
//                           ),
//                         ),
//                 )),
//                 const SizedBox(height: 24),
                
//                 // --- TAMBAHAN BARU: TAUTAN KE HALAMAN REGISTRASI ---
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text(
//                       'Karyawan baru?',
//                       style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w500),
//                     ),
//                     TextButton(
//                       onPressed: () => Get.toNamed('/register'),
//                       child: const Text(
//                         'Daftar Akun ERP',
//                         style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../controllers/auth_controller.dart';

// class LoginView extends StatelessWidget {
//   const LoginView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AuthController());

//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Icon(
//                   Icons.hexagon_rounded,
//                   size: 80,
//                   color: Color(0xFF2563EB),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'PT. BERLIAN MANDIRI PERKASA',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 1.2,
//                     color: Color(0xFF1E293B),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'Enterprise Resource Planning (ERP)',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFF64748B),
//                   ),
//                 ),
//                 const SizedBox(height: 48),

//                 // Form Email / Username
//                 TextField(
//                   controller: controller.loginUsernameController,
//                   decoration: InputDecoration(
//                     labelText: 'Alamat Email / Username',
//                     prefixIcon: const Icon(Icons.person_outline),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                 ),
//                 const SizedBox(height: 20),

//                 // Form Kata Sandi
//                 Obx(() => TextField(
//                   controller: controller.loginPasswordController,
//                   obscureText: !controller.isLoginPasswordVisible.value,
//                   decoration: InputDecoration(
//                     labelText: 'Kata Sandi',
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         controller.isLoginPasswordVisible.value
//                             ? Icons.visibility_off
//                             : Icons.visibility,
//                       ),
//                       onPressed: controller.toggleLoginPasswordVisibility,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                 )),
//                 const SizedBox(height: 32),

//                 // Tombol Login
//                 Obx(() => ElevatedButton(
//                   onPressed: controller.isLoginLoading.value ? null : controller.login,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF2563EB),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 2,
//                   ),
//                   child: controller.isLoginLoading.value
//                       ? const SizedBox(
//                           height: 20,
//                           width: 20,
//                           child: CircularProgressIndicator(
//                             color: Colors.white,
//                             strokeWidth: 2,
//                           ),
//                         )
//                       : const Text(
//                           'MASUK SISTEM',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 1.0,
//                           ),
//                         ),
//                 )),
//                 const SizedBox(height: 24),

//                 // Tautan ke Registrasi
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text(
//                       'Karyawan baru?',
//                       style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w500),
//                     ),
//                     TextButton(
//                       onPressed: () => Get.toNamed('/register'),
//                       child: const Text(
//                         'Daftar Akun ERP',
//                         style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// lib/views/auth/login_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../services/idle_session_service.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    final idleService = Get.find<IdleSessionService>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.hexagon_rounded,
                  size: 80,
                  color: Color(0xFF2563EB),
                ),
                const SizedBox(height: 16),
                const Text(
                  'PT. BERLIAN MANDIRI PERKASA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enterprise Resource Planning (ERP)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 32),

                // Banner Notifikasi Auto-Logout 15 Menit (Tampil bersih di LoginView)
                Obx(() {
                  if (!idleService.idleExpiredNotice.value) {
                    return const SizedBox(height: 16);
                  }
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.shade300),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: Colors.amber.shade800,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Sesi Anda berakhir otomatis karena tidak ada aktivitas selama 15 menit. Silakan masuk kembali.',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber.shade900,
                              height: 1.4,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: idleService.dismissIdleNotice,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.amber.shade800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                // Form Email / Username
                TextField(
                  controller: controller.loginUsernameController,
                  decoration: InputDecoration(
                    labelText: 'Alamat Email / Username',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),

                // Form Kata Sandi
                Obx(() => TextField(
                      controller: controller.loginPasswordController,
                      obscureText: !controller.isLoginPasswordVisible.value,
                      decoration: InputDecoration(
                        labelText: 'Kata Sandi',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isLoginPasswordVisible.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: controller.toggleLoginPasswordVisibility,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    )),
                const SizedBox(height: 32),

                // Tombol Login
                Obx(() => ElevatedButton(
                      onPressed: controller.isLoginLoading.value
                          ? null
                          : controller.login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: controller.isLoginLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'MASUK SISTEM',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.0,
                              ),
                            ),
                    )),
                const SizedBox(height: 24),

                // Tautan ke Registrasi
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Karyawan baru?',
                      style: TextStyle(
                          color: Color(0xFF64748B),
                          fontWeight: FontWeight.w500),
                    ),
                    TextButton(
                      onPressed: () => Get.toNamed('/register'),
                      child: const Text(
                        'Daftar Akun ERP',
                        style: TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}