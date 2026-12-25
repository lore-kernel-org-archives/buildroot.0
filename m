Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF16606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rQ2hSXZN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CSyp/Qwo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C39C180DFF;
	Fri, 25 Dec 2026 11:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQBI7-BPFqmK; Fri, 25 Dec 2026 11:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4FC2480A54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196893;
	b=nKqe2IOX6Z+UCNPN12XuIz9umMbZZb0E8ghfmYPIL6Lmu978PZsnjpJC+dNIucZhkU/R
	 RBbUHZtg+1OhbZtoTaKKrr+OXSKR01uEwDR6DR2a9/mcwLlq9SiKupWvlmeydp6HJ3CzM
	 QgnrhbiAX5sV4mISJ+ppxke2QjWkWuZOTzHQPR0S6hFEAQ8XW/LyvuerTjKSPjqQYImMA
	 oy4tmr7BMVFuL3XWXHXVS2hinoWFOMJf+hY7gWT/ohxfrjjl189BmnOaETMboKLGWx4qN
	 8kPL3QGcjQjPKVVRUk54S5O6TN+bie1Z9eg7zZC3BBYf+Zwaz0/mIezVFJ6dbaMO/Tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=k/yOH82la+zOob3U0FqdWyk8yTl2wsJHlGhaI9SUenE=;
	b=ogIE8JKTnwCxY9gSle+tC53965ABWcCaSw3e34r1hAT7kNLuxdcBvOkQO+hxrtSb1I5z
	 03Jq+DJ6RapUBo8iA/c8IBRUmVEYEFdSq5oDbyNpnUk7f4aTq4yiUY2TT/U8KOLjH61ps
	 q5A/qyMM8tfr0Z51+bcJ6a0voAJEnusob7yxY/FDGCOaV8zmKKyiWdx8er/kF/of2v4lJ
	 qeSuVbu+rmL8hh9PxBfB0/QU3xpQ86AGN/C4xIXsGRGfytCBqxke1eWEzO+vWmlulypHT
	 oBA8MVt0gQKcSpWkr0hvzNsS7iDsWHLB8vsUrYvrggn6BqawZBalvc2tMB1RGtHE9lQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="CSyp/Qwo";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798196893;
	bh=k/yOH82la+zOob3U0FqdWyk8yTl2wsJHlGhaI9SUenE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rQ2hSXZNaoOkqVefRmtej5w8JDaxb4a+UaxZeV3o+EWeA12ZRTC3TUs7/3QDkc9/2
	 vxNDuhexO7zAFbxrVaUjB/U+wsBpEvczo4zy51sOXtEL6vJDpJnD8mQ5SxV7hnqqzK
	 owTBuXtDwvJeOZV+gjZIVr3L7tVjtXXwVbI1CuqrUVYBHVel2cClEAF1SZZeiC+s7J
	 9WQW4E8feCX8Ke2LeaimLudlUkte6kntkGzE/jeTc8EO52ry9NNHeyq7zBf7qZ2Gei
	 XyoClFZcn8s1ah1RaOLoatgNVBlutGu7SPXSRGzG9dw8ddThSQDcveP78fV1hFfvVR
	 fM4w4oNmyi+jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FC2480A54;
	Fri, 25 Dec 2026 11:08:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 103873A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0E1EE80A54
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TjYpkjqcEJyX for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8572580AEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CSyp/Qwo
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8572580AEC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h39VxwAkyct6mh39XxErpI; Fri, 25 Dec 2026 12:08:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798196883; bh=qsJdDqmzfgGXEnvRNBU21Hg595ONkVbhSuN8xopCDoI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CSyp/Qwo1MLgCdArJS8gwob4cClpxZOshb6vPp1Amnvdv41WxxjcAvfNHK+hmKDTq
 8+MB78PlvCFv1s1EHPR2ntqmXyneh0VmvwfEZsN+AZXE2RCeDdx7m5gcO7tnHht4W5
 aSCE34fccIVeqCCxg44dEk08onEEKGkjH3bUMgCcBlT5PNoIyRUtKfZ0R/VW59bVo/
 xnO45EGtFWeZMPCZVNuT1aHthpPj1RkNnkT/VtA2j8s2NUVYA2o/YUUQamGI+PWQQp
 7U+bTUk2V0ba+RFMPbPyQbrRZdJyTC20SJ84fRhmUyTuJG51YtZTe4MUXzJCbzesxx
 VerBWG0edPH3g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Fri, 25 Dec 2026 12:07:49 +0100
Message-ID: <179819686951.2501686.6407234175372899841@benettiengineering.com>
In-Reply-To: <ay03DW8HBDM4FuJE@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <79b051bb5d8cf3114367776a67cd359054a0c65c.1798024579.git.giulio.benetti@benettiengineering.com>
 <ay03DW8HBDM4FuJE@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJIwQdKEFkIG8Jy3lg+RDViWIO/itW0+wQZDLEBcI7zy9uVAvDIolWf7LVAldiTO0KL8saOWRbbOVdOtl0yO1BBSzJoCiM9kfX04/24fScGojWO+Uh+F
 QYmkp/ZYd4tOycM7wMMDDeBvIgVk5KvYYzKuvUuI6SeETyIbAJU6XBe0Q/G/Eegtr1ia0IeI3/tRpRTQlya/YvsScWr2KKpiGV+QqzUdIEqS21tc+QZs8SIN
 ttADdLq2iF6meR49FWRrQ2cTvD9UH1rPCX9HPIhRo4A04mm9okxrQNfj3iW3AYbYZAhrmqlY42303Gw9uI4WEQ==
Subject: [Buildroot] [PATCH v2] package/libkcapi: fix build with GCC 14 and
 an older host GCC
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libkcapi bundles an old AX_PROG_CC_FOR_BUILD macro that reuses the C
standard option cached for the target compiler. Since autoconf 2.73, a
GCC 14 target compiler gets -std=gnu23. The option is then passed to the
host compiler too, and GCC 13 or older does not know it:

  gcc: error: unrecognized command-line option '-std=gnu23'

GCC 15 or newer defaults to C23, so no option is cached and the build
works.

Update the macro from autoconf-archive.

Fixes:
https://autobuild.buildroot.org/results/623dd25e889971e6c3fedf36866ff1bc2fda7914

Fixes: a6e8c07a330a ("package/autoconf: bump version to 2.73")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Update the macro instead of overriding CC_FOR_BUILD in libkcapi.mk
  (suggested by Thomas)
- To reproduce: target GCC 14, host GCC <= 13 (I used the reference
  container, GCC 12.2). With a target GCC 15 it does not happen.

 ...PROG_CC_FOR_BUILD-from-autoconf-arch.patch | 238 ++++++++++++++++++
 1 file changed, 238 insertions(+)
 create mode 100644 package/libkcapi/0001-build-update-AX_PROG_CC_FOR_BUILD-from-autoconf-arch.patch

diff --git a/package/libkcapi/0001-build-update-AX_PROG_CC_FOR_BUILD-from-autoconf-arch.patch b/package/libkcapi/0001-build-update-AX_PROG_CC_FOR_BUILD-from-autoconf-arch.patch
new file mode 100644
index 0000000000..48cb25cbee
--- /dev/null
+++ b/package/libkcapi/0001-build-update-AX_PROG_CC_FOR_BUILD-from-autoconf-arch.patch
@@ -0,0 +1,238 @@
+From 2aa0a85a207b70993816c00d8ce414498e8baa5a Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 25 Dec 2026 11:46:20 +0100
+Subject: [PATCH] build: update AX_PROG_CC_FOR_BUILD from autoconf-archive
+
+The bundled macro is serial 9. It does not rename the cache variables
+that hold the C standard option, so the option found for the target
+compiler is reused for the build compiler. With autoconf 2.73, a target
+GCC that supports -std=gnu23 and a build GCC that does not, docproc
+fails to build:
+
+  gcc: error: unrecognized command-line option '-std=gnu23'
+
+Update it to serial 34, from autoconf-archive commit 841ae93c7950. The
+latest release, 2024.10.16, does not have the C23 fix yet.
+
+Fixes: c772a017378d ("doc: ensure docproc is built using host toolchain")
+Upstream: https://github.com/smuellerDD/libkcapi/pull/202
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ m4/ax_prog_cc_for_build.m4 | 140 +++++++++++++++++++++++++++++--------
+ 1 file changed, 112 insertions(+), 28 deletions(-)
+
+diff --git a/m4/ax_prog_cc_for_build.m4 b/m4/ax_prog_cc_for_build.m4
+index 12cb005..8327160 100644
+--- a/m4/ax_prog_cc_for_build.m4
++++ b/m4/ax_prog_cc_for_build.m4
+@@ -23,6 +23,11 @@
+ #   the compiler we found is GCC. All these variables but GCC_FOR_BUILD are
+ #   substituted in the Makefile.
+ #
++#   The build compiler uses CFLAGS_FOR_BUILD, CPPFLAGS_FOR_BUILD,
++#   LDFLAGS_FOR_BUILD and LIBS_FOR_BUILD. It does not use CFLAGS, CPPFLAGS,
++#   LDFLAGS and LIBS, because these are for the host compiler. These
++#   variables are also substituted in the Makefile.
++#
+ # LICENSE
+ #
+ #   Copyright (c) 2008 Paolo Bonzini <bonzini@gnu.org>
+@@ -32,31 +37,34 @@
+ #   and this notice are preserved. This file is offered as-is, without any
+ #   warranty.
+ 
+-#serial 9
++#serial 34
+ 
+ AU_ALIAS([AC_PROG_CC_FOR_BUILD], [AX_PROG_CC_FOR_BUILD])
+ AC_DEFUN([AX_PROG_CC_FOR_BUILD], [dnl
+ AC_REQUIRE([AC_PROG_CC])dnl
+ AC_REQUIRE([AC_PROG_CPP])dnl
+-AC_REQUIRE([AC_EXEEXT])dnl
+-AC_REQUIRE([AC_CANONICAL_HOST])dnl
++AC_REQUIRE([AC_CANONICAL_BUILD])dnl
+ 
+ dnl Use the standard macros, but make them use other variable names
+ dnl
+ pushdef([ac_cv_prog_CPP], ac_cv_build_prog_CPP)dnl
+ pushdef([ac_cv_prog_gcc], ac_cv_build_prog_gcc)dnl
++pushdef([ac_cv_prog_cc_c89], ac_cv_build_prog_cc_c89)dnl
++pushdef([ac_cv_prog_cc_c99], ac_cv_build_prog_cc_c99)dnl
++pushdef([ac_cv_prog_cc_c11], ac_cv_build_prog_cc_c11)dnl
++pushdef([ac_cv_prog_cc_c23], ac_cv_build_prog_cc_c23)dnl
++pushdef([ac_cv_prog_cc_stdc], ac_cv_build_prog_cc_stdc)dnl
+ pushdef([ac_cv_prog_cc_works], ac_cv_build_prog_cc_works)dnl
+ pushdef([ac_cv_prog_cc_cross], ac_cv_build_prog_cc_cross)dnl
+ pushdef([ac_cv_prog_cc_g], ac_cv_build_prog_cc_g)dnl
+-pushdef([ac_cv_exeext], ac_cv_build_exeext)dnl
+-pushdef([ac_cv_objext], ac_cv_build_objext)dnl
+-pushdef([ac_exeext], ac_build_exeext)dnl
+-pushdef([ac_objext], ac_build_objext)dnl
++pushdef([ac_prog_cc_stdc], ac_build_prog_cc_stdc)dnl
+ pushdef([CC], CC_FOR_BUILD)dnl
+ pushdef([CPP], CPP_FOR_BUILD)dnl
++pushdef([GCC], GCC_FOR_BUILD)dnl
+ pushdef([CFLAGS], CFLAGS_FOR_BUILD)dnl
+ pushdef([CPPFLAGS], CPPFLAGS_FOR_BUILD)dnl
+ pushdef([LDFLAGS], LDFLAGS_FOR_BUILD)dnl
++pushdef([LIBS], LIBS_FOR_BUILD)dnl
+ pushdef([host], build)dnl
+ pushdef([host_alias], build_alias)dnl
+ pushdef([host_cpu], build_cpu)dnl
+@@ -67,27 +75,83 @@ pushdef([ac_cv_host_alias], ac_cv_build_alias)dnl
+ pushdef([ac_cv_host_cpu], ac_cv_build_cpu)dnl
+ pushdef([ac_cv_host_vendor], ac_cv_build_vendor)dnl
+ pushdef([ac_cv_host_os], ac_cv_build_os)dnl
+-pushdef([ac_cpp], ac_build_cpp)dnl
+-pushdef([ac_compile], ac_build_compile)dnl
+-pushdef([ac_link], ac_build_link)dnl
++pushdef([ac_tool_prefix], ac_build_tool_prefix)dnl
++pushdef([am_cv_CC_dependencies_compiler_type], am_cv_build_CC_dependencies_compiler_type)dnl
++pushdef([am_cv_prog_cc_c_o], am_cv_build_prog_cc_c_o)dnl
++pushdef([cross_compiling], cross_compiling_build)dnl
++dnl
++dnl These variables are problematic to rename by M4 macros, so we save
++dnl their values in alternative names, and restore the values later.
++dnl
++dnl _AC_COMPILER_EXEEXT and _AC_COMPILER_OBJEXT internally call
++dnl AC_SUBST which prevents the renaming of EXEEXT and OBJEXT
++dnl variables. It's not a good idea to rename ac_cv_exeext and
++dnl ac_cv_objext either as they're related.
++dnl
++dnl Do not rename ac_exeext and ac_objext. Autoconf writes the shell
++dnl functions for compile and link tests (such as ac_fn_c_try_compile)
++dnl only one time, with the names that were set at that time. Thus,
++dnl these functions always use $ac_exeext and $ac_objext.
++dnl
++ac_cv_host_exeext=$ac_cv_exeext
++AS_VAR_SET_IF([ac_cv_build_exeext],
++  [ac_cv_exeext=$ac_cv_build_exeext],
++  [AS_UNSET([ac_cv_exeext])])
++ac_cv_host_objext=$ac_cv_objext
++AS_VAR_SET_IF([ac_cv_build_objext],
++  [ac_cv_objext=$ac_cv_build_objext],
++  [AS_UNSET([ac_cv_objext])])
++dnl
++dnl ac_cv_c_compiler_gnu is used in _AC_LANG_COMPILER_GNU (called by
++dnl AC_PROG_CC) indirectly.
++dnl
++ac_cv_host_c_compiler_gnu=$ac_cv_c_compiler_gnu
++AS_VAR_SET_IF([ac_cv_build_c_compiler_gnu],
++  [ac_cv_c_compiler_gnu=$ac_cv_build_c_compiler_gnu],
++  [AS_UNSET([ac_cv_c_compiler_gnu])])
++dnl
++dnl With Automake, AC_PROG_CC also sets CCDEPMODE and the am__fastdepCC
++dnl conditional. These are for the host compiler. Save them, and restore
++dnl them later.
++dnl
++ax_save_CCDEPMODE=$CCDEPMODE
++ax_save_am__fastdepCC_TRUE=$am__fastdepCC_TRUE
++ax_save_am__fastdepCC_FALSE=$am__fastdepCC_FALSE
++
++cross_compiling_build=no
+ 
+-save_cross_compiling=$cross_compiling
+-save_ac_tool_prefix=$ac_tool_prefix
+-cross_compiling=no
+-ac_tool_prefix=
++dnl Like ac_tool_prefix, use the alias that the user gave, if any.
++ac_build_tool_prefix=
++AS_IF([test -n "$build_alias"], [ac_build_tool_prefix="$build_alias-"])
+ 
++dnl AC_PROG_CC calls _AC_COMPILER_EXEEXT and _AC_COMPILER_OBJEXT with
++dnl m4_expand_once. Thus, the second AC_PROG_CC call does not find the
++dnl file extensions before the other compiler tests. Remove the marks
++dnl of m4_expand_once, so that AC_PROG_CC calls these macros again.
++dnl
++m4_ifdef([m4_provide(_AC_COMPILER_EXEEXT)],
++  [m4_undefine([m4_provide(_AC_COMPILER_EXEEXT)])])dnl
++m4_ifdef([m4_provide(_AC_COMPILER_OBJEXT)],
++  [m4_undefine([m4_provide(_AC_COMPILER_OBJEXT)])])dnl
++AC_LANG_PUSH([C])
+ AC_PROG_CC
+ AC_PROG_CPP
+-AC_EXEEXT
+ 
+-ac_tool_prefix=$save_ac_tool_prefix
+-cross_compiling=$save_cross_compiling
++BUILD_EXEEXT=$ac_cv_exeext
++BUILD_OBJEXT=$ac_cv_objext
++
++dnl Save the build values, so that config.cache can keep them.
++dnl
++ac_cv_build_exeext=$ac_cv_exeext
++ac_cv_build_objext=$ac_cv_objext
++ac_cv_build_c_compiler_gnu=$ac_cv_c_compiler_gnu
+ 
+ dnl Restore the old definitions
+ dnl
+-popdef([ac_link])dnl
+-popdef([ac_compile])dnl
+-popdef([ac_cpp])dnl
++popdef([cross_compiling])dnl
++popdef([am_cv_prog_cc_c_o])dnl
++popdef([am_cv_CC_dependencies_compiler_type])dnl
++popdef([ac_tool_prefix])dnl
+ popdef([ac_cv_host_os])dnl
+ popdef([ac_cv_host_vendor])dnl
+ popdef([ac_cv_host_cpu])dnl
+@@ -98,28 +162,48 @@ popdef([host_vendor])dnl
+ popdef([host_cpu])dnl
+ popdef([host_alias])dnl
+ popdef([host])dnl
++popdef([LIBS])dnl
+ popdef([LDFLAGS])dnl
+ popdef([CPPFLAGS])dnl
+ popdef([CFLAGS])dnl
++popdef([GCC])dnl
+ popdef([CPP])dnl
+ popdef([CC])dnl
+-popdef([ac_objext])dnl
+-popdef([ac_exeext])dnl
+-popdef([ac_cv_objext])dnl
+-popdef([ac_cv_exeext])dnl
++popdef([ac_prog_cc_stdc])dnl
+ popdef([ac_cv_prog_cc_g])dnl
+ popdef([ac_cv_prog_cc_cross])dnl
+ popdef([ac_cv_prog_cc_works])dnl
++popdef([ac_cv_prog_cc_stdc])dnl
++popdef([ac_cv_prog_cc_c23])dnl
++popdef([ac_cv_prog_cc_c11])dnl
++popdef([ac_cv_prog_cc_c99])dnl
++popdef([ac_cv_prog_cc_c89])dnl
+ popdef([ac_cv_prog_gcc])dnl
+ popdef([ac_cv_prog_CPP])dnl
++dnl
++ac_cv_exeext=$ac_cv_host_exeext
++EXEEXT=$ac_cv_host_exeext
++ac_exeext=$ac_cv_host_exeext
++ac_cv_objext=$ac_cv_host_objext
++OBJEXT=$ac_cv_host_objext
++ac_objext=$ac_cv_host_objext
++ac_cv_c_compiler_gnu=$ac_cv_host_c_compiler_gnu
++ac_compiler_gnu=$ac_cv_host_c_compiler_gnu
++CCDEPMODE=$ax_save_CCDEPMODE
++am__fastdepCC_TRUE=$ax_save_am__fastdepCC_TRUE
++am__fastdepCC_FALSE=$ax_save_am__fastdepCC_FALSE
++
++dnl restore global variables ac_ext, ac_cpp, ac_compile,
++dnl ac_link, ac_compiler_gnu (dependent on the current
++dnl language after popping):
++AC_LANG_POP([C])
+ 
+ dnl Finally, set Makefile variables
+ dnl
+-BUILD_EXEEXT=$ac_build_exeext
+-BUILD_OBJEXT=$ac_build_objext
+-AC_SUBST(BUILD_EXEEXT)dnl
+-AC_SUBST(BUILD_OBJEXT)dnl
++AC_SUBST([BUILD_EXEEXT])dnl
++AC_SUBST([BUILD_OBJEXT])dnl
+ AC_SUBST([CFLAGS_FOR_BUILD])dnl
+ AC_SUBST([CPPFLAGS_FOR_BUILD])dnl
+ AC_SUBST([LDFLAGS_FOR_BUILD])dnl
++AC_SUBST([LIBS_FOR_BUILD])dnl
+ ])
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
