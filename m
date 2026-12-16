Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C49F606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 15:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HrQ2x4qA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=B11wsPcq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2704441008;
	Wed, 16 Dec 2026 15:32:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3zcKRX0yKKcm; Wed, 16 Dec 2026 15:32:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 855EB41011
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797435163;
	b=WYMIppveltg+KzM3KnhqesQEEDuNmi73/I6wTT3qYTWKLLTNeNpnnO2Ad4cv2Myq5mF3
	 SIzxbkDCMzQ30RS2fRHuUU00OEpiEEa4deB+gIiEcRECaUNc9QOY7+9V9sfPOgdjM6Pa6
	 w/AXWQJaF1whdQse7snr2GsQ7YbpxXZY0aNo+vgp7M2wUqOWTwnExq4gNs6mzklY/Uiak
	 GmsXttn59leAnxxiBOl3JWgpr5bkLeyldgvPihWbvhh4xY2uYYw0TQwU4mbvVPn9yKNyk
	 uzGsgLV0eseFmlcmbrOVwuHBL7+Y6RYJoy9LYHTZKXSTVp79rPsxwykTUXkoZZplkpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797435163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Oytd2bma9s5AENe3Zhj8NskAKONVDIAaJohZq3t9/tg=;
	b=qMbEuhlCmJ0pDc0OEcQHdFARSttCJEpUntXs133D7pGTfX3Ze7IFQ0YQJWFL9AAUUfEB
	 PlL530XB1gfov7nMbaKgTp5CFwKxr5FJbjELUd/CvWdXJpBy169od5NrgoCyBs81/jzGV
	 tWJiCMAebHUIvwcbR7QaUZceXLXU3vieAFSUH0kK1+gYuOF3vRV1HNPfw3hhi+AJ+3NKi
	 J7EeE35ay9+W12zjDLqzR6Ocq64y4CTOuAj/YC+nuSJOCoGLGfUNCj24WQ5oH1DWwRv6y
	 vK205OdA0b7Xb75ic/PNLwg+PQLQ6kSXXlMhPxzzrslFbi0rBqaBdABkciyb4WpNfiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797435163;
	bh=Oytd2bma9s5AENe3Zhj8NskAKONVDIAaJohZq3t9/tg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HrQ2x4qAC5FbdVU9QYenXo4k5BXy8SCS+s96F3k4W49ZDWp7Iu+v1tj5R4zs79icd
	 pKuuhmubPQPr/pqER2saZVCFs/JaLFqnKiUtU3uo69NMzUXgLCKp63yIvSwdkgrBzy
	 4q3I054LrEbe9iMH85M4SgO5X6379qfTjFr5/lgRtcMMZA3vZPDTISRr5s3xDrEyJn
	 0RmQOXk9nXHpX6OmLKUH6PQgyEpDJ7LyzhCd5RH0zLgznsechMqfdpYE21pLeJwXFB
	 /XEWcjWvKenhbHFcHdVHhtFOEtSy0N1kDSTCrOuZWZA6r9iEwHbODhaSZm6CyIgA40
	 c2CwNuOQ3a9bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 855EB41011;
	Wed, 16 Dec 2026 15:32:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F19A372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:32:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C8FA60AC8
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:32:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dIeo8xtmg1Oe for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 15:32:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9623960665
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=B11wsPcq
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9623960665
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:32:38 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id dqzbx2LICV5J9dqzbxlCAg; Wed, 16 Dec 2026 16:32:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797435155; bh=0gz8b79f2eudcp8oo2f0HfcYwL0SZw6IHmQcFYV8k5M=;
 h=From:To:Subject:Date:MIME-Version;
 b=B11wsPcqfvm0iWhMb2HNgLAjy5jNL/FyoucMYDILBckaF12jdpE/1vHKqqaPa9U9S
 1N5rPm1QsNe4h4kKs4Pwyeu1NGxhH8X67jYhd0yeQPZ7mfUpjHMqS7Cn3Oi8fUxMeq
 R/y4aqqUORgjyQjvNbMbgXhPbw4BBmbSzUgr9HNoluZQTPH0+kXBSDONZQqUkoxvyl
 O1kdQGUsdbP1sQEXMSOCV7CWdw1tKryx4f7TPUp9Wm5ipvAn2YX77pAjkFoZst569V
 GxO6JwVQdUJ+JWPBBMb9qMs9yv2XPqfguwXlSHFZHBceOMym4lGfc9WdtcvXMYmtMR
 D1BkbV4/KrE7A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 "Yann E . MORIN" <yann.morin.1998@free.fr>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 16 Dec 2026 16:32:35 +0100
Message-ID: <20261216153235.3468475-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOlUel1vRaA1sVlobph5XRU/jAAYPZ88tpKTuhPB5TdTG3+dxYuKiNso7Kv8OPVUc7uO3PIfL7lTR44mtN2d1ht5e4DRfgZbxtoYocMUSTAyQ1ffET8w
 fG0cKuJzxddGkqW5NBx1OGo7kcg3DBuEh6eX12w/1dIFeYaqdkyx5t6mvOqDFr/ZxNkgcecv7s1pTWmEUDcA7uvEjkYhwNa7M9+++4zeVXzRlYeIVKuBjuDo
 MnWEj3M1AH6PVvlwWARCqRZcRspFw9M+xNuGubJGaThfL6UMjG6nh8d0JZeudVyIaAVNILgbXO0Rq+uJjBs5u80UqvnNDP+7RksZPpUcBu8KmvSqDCeOBfW6
 iAtOA/4ne7kxga6dpWTaqJM4A5GhSlsHwSHH3Yf4uGBBD12NB/A=
Subject: [Buildroot] [PATCH v2] package/mono: allow to select which folders
 to install to target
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The managed libraries built by host-mono are copied as a whole from
$(HOST_DIR)/lib/mono to the target, and they take ~200MB. They are
split in three sets of directories:

- gac and 4.5 (~96MB): the Global Assembly Cache and the 4.5 runtime
  profile, that holds mscorlib.dll and the links to the assemblies of
  the GAC. These are the only assemblies loaded at runtime and both
  are mandatory: without 4.5 nothing can be run:

  The assembly mscorlib.dll was not found or could not be loaded.
  It should have been installed in the `/usr/lib/mono/4.5/mscorlib.dll' directory.

- 2.0-api up to 4.8-api, plus 4.0 that only links to 4.0-api
  (~103MB): the reference assemblies of each .NET Framework version.
  They only describe the API of that version and are used by the
  compiler to build an application targeting it; they are never
  loaded to run an application, whatever framework version it has
  been built for.

- lldb, mono-configuration-crypto, monodoc, msbuild, xbuild and
  xbuild-frameworks (~3MB): debugging, documentation and build tools.

So a target that only runs applications built elsewhere, which is the
usual case on an embedded system, only needs gac and 4.5, while the
other directories are only useful when building on the target.
Halving the size of the rootfs matters on size constrained systems
and also shortens the time needed to flash every board in production.

Add the BR2_PACKAGE_MONO_API_DIRS string option to list the
directories to install. gac and 4.5 are always installed since
nothing works without them, so they don't have to be listed. When the
option is empty all the directories are installed as before, so the
default behavior doesn't change.

Tested in QEMU on ARM Cortex-A9 by running a C# application using
System.Linq and System.Xml.Linq:
- option empty: all the directories installed, /usr/lib/mono is 198MB
- option set to "4.5": only gac and 4.5 installed, /usr/lib/mono is
  94MB

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

---
V1->V2:
* replace the bool and string options with the single string option
  BR2_PACKAGE_MONO_API_DIRS, empty means install all as suggested by
  Thomas and Yann
* always install gac as suggested by Yann and Angelo, and 4.5 too
  since mono can't start without it
* use a make foreach instead of a shell loop as suggested by Yann
* add the rationale to the commit log as requested by Yann
* fix the size saved: ~100MB and not ~190MB
* runtime test with all and with only the mandatory directories as
  requested by Angelo
---
 package/mono/Config.in | 18 ++++++++++++++++++
 package/mono/mono.mk   | 15 +++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/package/mono/Config.in b/package/mono/Config.in
index 0152df8268..2ef3fc9329 100644
--- a/package/mono/Config.in
+++ b/package/mono/Config.in
@@ -23,6 +23,24 @@ config BR2_PACKAGE_MONO
 
 	  http://download.mono-project.com/sources/mono/
 
+config BR2_PACKAGE_MONO_API_DIRS
+	string "API directories to install"
+	depends on BR2_PACKAGE_MONO
+	help
+	  Space-separated list of the directories of /usr/lib/mono/
+	  to install to the target, for example "4.5 4.8-api".
+
+	  The gac and 4.5 directories hold the assemblies needed to
+	  run any application, so they are always installed. The
+	  X.Y-api directories hold the reference assemblies of the
+	  .NET Framework X.Y, which are only needed to compile for
+	  that framework version on the target.
+
+	  Set it to "4.5" to install only what is needed to run
+	  applications.
+
+	  Keep empty to install all the directories.
+
 comment "mono needs a toolchain w/ C++, NPTL, dynamic library"
 	depends on BR2_PACKAGE_MONO_ARCH_SUPPORTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
diff --git a/package/mono/mono.mk b/package/mono/mono.mk
index aead85bac0..400d30134e 100644
--- a/package/mono/mono.mk
+++ b/package/mono/mono.mk
@@ -31,10 +31,25 @@ MONO_CONF_OPTS = $(MONO_COMMON_CONF_OPTS) --disable-mcs-build
 
 # The libraries have been built by the host-mono build. Since they are
 # architecture-independent, we simply copy them to the target.
+MONO_API_DIRS = $(call qstrip,$(BR2_PACKAGE_MONO_API_DIRS))
+
+ifeq ($(MONO_API_DIRS),)
+# Copy all directories
 define MONO_INSTALL_LIBS
 	rsync -av --exclude=*.so --exclude=*.mdb \
 		$(HOST_DIR)/lib/mono $(TARGET_DIR)/usr/lib/
 endef
+else
+# Copy only the selected directories. The GAC and the 4.5 runtime
+# profile (it holds mscorlib.dll) are always needed to run anything.
+MONO_INSTALL_DIRS = gac 4.5 $(filter-out gac 4.5,$(MONO_API_DIRS))
+define MONO_INSTALL_LIBS
+	mkdir -p $(TARGET_DIR)/usr/lib/mono
+	$(foreach d,$(MONO_INSTALL_DIRS),\
+		rsync -av --exclude=*.so --exclude=*.mdb \
+			$(HOST_DIR)/lib/mono/$(d) $(TARGET_DIR)/usr/lib/mono/$(sep))
+endef
+endif
 
 MONO_POST_INSTALL_TARGET_HOOKS += MONO_INSTALL_LIBS
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
