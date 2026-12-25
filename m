Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E86606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e5BO5jZB;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=B04WEi/z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACC314064C;
	Fri, 25 Dec 2026 16:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PUP23sXc7rRn; Fri, 25 Dec 2026 16:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 41AF840651
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214598;
	b=N9wxXR3xAwLQnnRqLYPuiQThITF8MXVjupCaiuj1mCRPzg/2L2ckqNLpsTPZaSanQalB
	 VOkyZijQejtrTSdb1KKhV6qB/SwGBPcMje37wJAODROK2BM4POUPasGPvMJOod3LOV4rG
	 F4et2cDfMI00xJ9omT1G87+6cwR1FZVOF7HBDVvdlD1ld6x4NWcpnOaJ+Vj/305pPCOTa
	 dxm0Izgnq6cv28PL1vgfETibnSC8Ffuc2VGkY4j6e3cbt9vbJxAfUzWlJcYuH/a0dAnFE
	 CI0NAL9aSgWByLWQTS/+3Yf/YqOlxXfGAGoZWEr6/pgnb4EXKqeqorWYD5oOctV/onw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AlzVHDQt/Qwahei+sjekw0PFWzCyXLcwsxEwNp16q0w=;
	b=IMjVLWIPoMg9prnkDbJXHZDOOej1PNAVtJLXOB+6V8Pzi6GGMvIfuuOjmm8+mm77wEZD
	 T9NhlHN5eoyWoaAJLCBJqmq0BVDPmSoD7zMefrglmzZve1VC2rtMAd9CfkgAN2seo0tuD
	 XQ/2h+D6vPRT3XDDHbYF9ZL2NvBhZ7FY5QpOXD55nfkwdPSREEn9upU/pvjYXfXDAD0st
	 9xGBGxRkp2YuHfeDzPJfdOpfkLFd27NFA1HBt7GqQhZaoWckveTPy1eYH1nhl6/sv3Hdo
	 TyVuVy2cCwoC20OtbdZij0Q1ulb4H+2dcCtuw13q2hKFZ2iO1ucWRdQLa0nfOBbG8pA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798214598;
	bh=AlzVHDQt/Qwahei+sjekw0PFWzCyXLcwsxEwNp16q0w=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=e5BO5jZBZ37z4YrZTnPPJzSy/Z2Nid+wS+OBp277ph2T+T369E6b0Jxe0pN2MofTB
	 n85BT2M6PxPIpkiTiYu8f5sIx7+yL6/R5igDL8JVwpVMxwZApwNZKdYxmjUNVtiNNT
	 TNND1/buhpM3s4G2brmtZoNxPBBX8ojBZsth8W75VtS31UDnQ3cplCWrQHy2pr/z/4
	 d66JhS8xNhXCdLQz3kHSHn7AlARJ+mXJxzRMtav5jHVeeVXB6xeUnp/SzADY6WITLn
	 QPBpEl6nrak92T0lXuLFXJu08YOkrweUqBFeyG/owLYVWCfzoP5EdvD1B05A9Jf+0O
	 dGfDYgvGqdx2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41AF840651;
	Fri, 25 Dec 2026 16:03:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F29086C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2F69605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjdcPU8-Zpn8 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4BB4605D1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=B04WEi/z
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C4BB4605D1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7l9xra4OLOpzh7l9xrDtg; Fri, 25 Dec 2026 17:03:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798214591; bh=IUY+zSLhVMkTnzOlKyq1vcVU+A+2MyXJ+vahlXGCDug=;
 h=From:Subject:To:Date:MIME-Version:Content-Type;
 b=B04WEi/zhTbhCpoLhP4pwPz0dXeBYsUnL1vuzWJsyRnLg7nkeYoSIMiNsSGpx8QUC
 VQf+S7emYnZjt093HUhRREWcWmvyOi3C2sI/M3tCZKKfZBp0fu2XfMWd0dKQN6OQsK
 rOMjjp9JLTuI2fIimYspsqGBi6tFZ8CoXUahIJI8vBEl/nwdcUaFnWintQ3V2N6hyk
 c+IUb5NA5z90vJJ8q+NgnhwBrORK+bFP3lcHwBSwJRTxoyWge1ok+MvQ6ZorSi+mAk
 akmPK+ShHgIXTpaREDn0P2vF0p9uowk290Urc3mIm6YU94o8o+EKO9VBAISHfKa6+2
 53NiK78knXnag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adrian Perez de Castro <aperez@igalia.com>
Date: Fri, 25 Dec 2026 17:03:11 +0100
Message-ID: <179821459170.2182616.11072490523694072989.br-v2-2@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNWcqrDP7Qz0w10TE9GfYSqN27jUICuGFpum/1Kb5IQy/QgCuMxqpkH5LyaUW+g7EwN/U22JekBKQ1Xmy0hUJa+5ST7im5rp+U2wO08PhKAxg7cOFAa6
 AByWVgs5MsDho7GYchJKPZBfXoutInMX3wERlJPrGrDAid/RPL1Gk8jt6S8b1UNcnDoLKk4dZRp5muNPiT5BVcwvGz/6EfFBLKoSh3byxB8G9nVJ9keCGo/D
 T5gZxdBXJTOuwnkfQCwaooiDWMTGlcXnZrbsslzufJGyPkuIGoYRPI0tYqVitdwFCf5qwY4X8LgeLqjIPa5Icw==
Subject: [Buildroot] [PATCH v2] package/libwpe: fix the shared library link
 with BR2_SHARED_STATIC_LIBS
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In Meson's "both" mode, libwpe builds both libraries with
loader-static.c. This leaves _wpe_loader_interface undefined when
linking the shared library. Only a statically linked backend provides
that symbol at link time.

Use loader.c for the shared object and loader-static.c for the
archive. This also affects 2025.02.x and 2026.02.x.

Fixes:
https://autobuild.buildroot.org/results/a325c8437e9d16acc1c98935107719fa1d4fa669

Fixes: f40757781ffc ("package/pkg-meson: support building both libraries")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes in v2:
- Fix the loader selection in libwpe instead of forcing a shared-only
  build. Keep both libraries when requested.

Tested with BR2_SHARED_STATIC_LIBS on AArch64. The shared link failed
before the patch. Both libraries now install in staging. I also tested
the two loaders with a small backend on x86-64.

 ...-appropriate-loader-for-each-library.patch | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 package/libwpe/0001-meson-use-the-appropriate-loader-for-each-library.patch

diff --git a/package/libwpe/0001-meson-use-the-appropriate-loader-for-each-library.patch b/package/libwpe/0001-meson-use-the-appropriate-loader-for-each-library.patch
new file mode 100644
index 0000000000..33e647111e
--- /dev/null
+++ b/package/libwpe/0001-meson-use-the-appropriate-loader-for-each-library.patch
@@ -0,0 +1,75 @@
+From b93ea70b9c68325eecff1c00f2c6a900462f4834 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 25 Dec 2026 16:48:24 +0100
+Subject: [PATCH] meson: use the appropriate loader for each library in both
+ mode
+
+With -Ddefault_library=both, the shared library also gets
+loader-static.c. Linking it fails because _wpe_loader_interface
+is provided by the backend only when linking statically.
+
+Build the archive with loader-static.c and the shared object with
+loader.c. Keep the shared library as the dependency for subproject
+users when both are built.
+
+Fixes: 064bd78c534d ("Allow libwpe to be built statically")
+Upstream: https://github.com/WebPlatformForEmbedded/libwpe/pull/140
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ meson.build | 33 ++++++++++++++++++++++++---------
+ 1 file changed, 24 insertions(+), 9 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 38a71a8..5d5ca58 100644
+--- a/meson.build
++++ b/meson.build
+@@ -86,7 +86,7 @@ if pkg_cflags.length() > 0
+ 	add_project_arguments(pkg_cflags, language: ['c', 'cpp'])
+ endif
+ 
+-libwpe = library('wpe-' + api_version,
++wpe_sources = [
+ 	'src/alloc.c',
+ 	'src/gamepad.c',
+ 	'src/input-xkb.c',
+@@ -99,14 +99,29 @@ libwpe = library('wpe-' + api_version,
+ 	'src/renderer-host.c',
+ 	'src/version.c',
+ 	'src/view-backend.c',
+-	get_option('default_library') == 'shared' ? 'src/loader.c' : 'src/loader-static.c',
+-	install: true,
+-	dependencies: dependencies,
+-	version: soversion,
+-	soversion: soversion_major,
+-	gnu_symbol_visibility: 'hidden',
+-	include_directories: include_directories('include'),
+-)
++]
++
++wpe_kwargs = {
++	'install': true,
++	'dependencies': dependencies,
++	'gnu_symbol_visibility': 'hidden',
++	'include_directories': include_directories('include'),
++}
++
++# Only the static library gets its loader interface from the linked backend.
++if get_option('default_library') != 'shared'
++	libwpe = static_library('wpe-' + api_version, wpe_sources, 'src/loader-static.c',
++		kwargs: wpe_kwargs,
++	)
++endif
++
++if get_option('default_library') != 'static'
++	libwpe = shared_library('wpe-' + api_version, wpe_sources, 'src/loader.c',
++		version: soversion,
++		soversion: soversion_major,
++		kwargs: wpe_kwargs,
++	)
++endif
+ 
+ subdir('include')
+ import('pkgconfig').generate(
+-- 
+2.47.3
+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
