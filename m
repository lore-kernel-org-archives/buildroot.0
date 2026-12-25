Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC58606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jXdn6RYr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jZok0XZY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE24D40AE3;
	Fri, 25 Dec 2026 15:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CrgsTv6R2Z-Q; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BBB7940AD8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213007;
	b=XuYg2sxrK2BJbVj2lc4bRPnpnINpfudh9q8yIJxYHS28hUD2M5ksntzfJ76aHbqf/6t5
	 V4VK0gl5x4zeSTkjMI5nrThklzFxhb6+XU/I10Lj+ThrYfnqpfbphHJHONyIEngMa5aIN
	 xH1sucPlyN+zkCIkLgO4fnvYloQIsGz1zmkiJJcnQxBVYcKA14YgXqdGy2eB8EpCkj/9i
	 +Nmefk7qeIve+sJkmrHt3LbpEBPf/OhQfoxWOXqZjBqBqQOlKsPdeXYc9buQu2IaSWdcf
	 gd8+vDkx3/vfaTTjQxhK+5iRzQ+jnZ8eA9AYYUPC99hG0LyXQkv/0Dz8Z+Y0s1WVDqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eW8api00S5Q1HqXoYGLlySLVQFm2HvMD6Epqov3DImU=;
	b=dx91sPL8DBW6kA8EybMF7bQOn0HBJl1mTOKJG6/PxaZStD4lG1T+T3wKQCXaR8p9jP4W
	 GqxCTgZXIkriavhtYtrqXDxlZd5Gp8epc/YN3EN+wvrZLAVlBUb3uk0i2DCABnHR0a8Vk
	 HfTMRAPs+SEYExQ7CN8IX2A4SCZLLOxN4ih/NtvntMljgkVXFIKAYZkmJA5J0wHSllutL
	 KZ9Rynk0+LoE9MV0Q2QsCd/Euvk+CIHbCp8hI7BpQf25cFgH7qSAV2Unmk9gg57uRUgU3
	 vXOCAr065QfCjoKPD2eTNaRVdz8dDsOwf3vf+SWsfjevOjQuWUoW//xtbfRNnrdxczg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213007;
	bh=eW8api00S5Q1HqXoYGLlySLVQFm2HvMD6Epqov3DImU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jXdn6RYrY55oc5M5uvsIgNctD/o84yb4+B61qxqj63EGo+Lh+ylrVgkhbDGnCX14J
	 A/b1cdf2C7l0qOWBeUx4NESx6A7x8YFNF6a5ZXt6pfCQ5s6iXIoGaTT7D553Xv6YW0
	 s2Behq60J5zUTm96YTHimnnq0D5jAZ1zFX0jQVBv66wwevMZO+PqPlCmFbojiVqiQ9
	 IPHm43ghcrYoYXibVKQPCOFoyg07QBySUyu3Ytm6IKxKNqR12TQcCevnEKlb48QUTb
	 0XFp+rCHFPlEOMOMHq2pjVLJWM+JeAqIRa9qO250hPv4pCd83qxKjKZQuUR5zU6rWi
	 yuA3yInaPcQmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBB7940AD8;
	Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2929E6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 17EAF400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7MJawKyG13lN for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 91B6D40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=jZok0XZY
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 91B6D40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LOxyCzpct6mh7LOxFZAU; Fri, 25 Dec 2026 16:36:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798212994; bh=fNZNf7JHLSed3lUGrAR7L9Ns4tBVdlVQ5dNikJ7M9nM=;
 h=From:To:Subject:Date:MIME-Version;
 b=jZok0XZYmlilyI2pyVpedtInN+A1NIboJQHx8FW40liDZXY8PC42Ln3OWrgI0RcS9
 c5PUt2bkPgk9KNp1W9odGkY/Jpjl+CPzImye0sVL5VWnkIxJUGKeVq2Yxjei+KTbzx
 rzttJaBsYF29onawD/vSQt+00nNYKI3+BnfTocXYZAjF8kOJPuZwddzOJ0IZPciHVn
 bjwNw4KXfEw3UMLhbTOxy1TYRtPxnhBNvuhEDIrG8HHxEpY+Y+4oan6TIhPRNAes/8
 jRMZ8HEtFSUaJ4d/4eyYrZcJK5+mt9RSKc0q3ZS/OlyKPw8gi/BO0cq9OoYTjwq1bu
 vbzpNSdcQkFGw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 16:35:56 +0100
Message-ID: <20261225153608.1475408-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHilEMmoOdL4Z03m+9jC1sEVU9zmiryrZBDEHkWL6iq+uVb6qxIxVMODm5oBdzSGM/rovkxlzaoRd6+31dr9N6LtM8sWC14m68RAzGRhmgJ122JrvD2h
 BdvmF7HCY7fFwwuYKR9HMPh91DsQN48GLNJ945RRFzIzr3xREN9puD9SSOvAkP4NHvcqNDojMVBDioBmsEq+b13ddHXHpyeMfLlms+F3vzCVE62byDpkUqzK
 F35elVxUduv078U5SyJWdw==
Subject: [Buildroot] [PATCH 02/10] package/kmsxx: fix static build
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bundled pixpat subproject builds both a static and a shared library,
regardless of Meson's default_library setting. Linking libpixpat.so
fails with a static-only toolchain. Build just the archive in this case.

Fixes:
https://autobuild.buildroot.org/results/29c2ace95872cbde505855a77d2b8af92b1da7a0

Fixes: b6274cf27ec5 ("package/kmsxx: bump version to current head as of 2026.10")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...01-pixpat-support-static-only-builds.patch | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 package/kmsxx/0001-pixpat-support-static-only-builds.patch

diff --git a/package/kmsxx/0001-pixpat-support-static-only-builds.patch b/package/kmsxx/0001-pixpat-support-static-only-builds.patch
new file mode 100644
index 0000000000..913ac3314a
--- /dev/null
+++ b/package/kmsxx/0001-pixpat-support-static-only-builds.patch
@@ -0,0 +1,62 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] pixpat: support static-only builds
+
+The utilities link pixpat statically, but both_libraries() also
+tries to build a shared library, even on targets without shared
+library support. Only build the archive in static configurations.
+
+Fixes: 4e2b291a4acd ("Merge commit 'e0b7d30fd437292c88141fb08d60681870b86c6e' as 'subprojects/pixpat'")
+
+Upstream: https://github.com/tomba/kmsxx/pull/87
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/subprojects/pixpat/meson.build b/subprojects/pixpat/meson.build
+--- a/subprojects/pixpat/meson.build
++++ b/subprojects/pixpat/meson.build
+@@ -79,27 +79,35 @@
+ 
+ pixpat_args = ['-fvisibility-inlines-hidden']
+ 
+-libpixpat = both_libraries('pixpat',
+-                           pixpat_sources, generated,
+-                           install : true,
+-                           include_directories : [private_includes, config_includes],
+-                           cpp_args : pixpat_args,
+-                           dependencies : [threads_dep],
+-                           gnu_symbol_visibility : 'hidden',
+-                           version : meson.project_version())
++pixpat_kwargs = {
++    'install' : true,
++    'include_directories' : [private_includes, config_includes],
++    'cpp_args' : pixpat_args,
++    'dependencies' : [threads_dep],
++    'gnu_symbol_visibility' : 'hidden',
++}
++
++if get_option('default_library') == 'static'
++    libpixpat_static = static_library('pixpat', pixpat_sources, generated, kwargs : pixpat_kwargs)
++    libpixpat_default = libpixpat_static
++else
++    libpixpat = both_libraries('pixpat', pixpat_sources, generated, version : meson.project_version(), kwargs : pixpat_kwargs)
++    libpixpat_static = libpixpat.get_static_lib()
++    libpixpat_default = libpixpat.get_shared_lib()
++endif
+ 
+ libpixpat_dep = declare_dependency(include_directories : public_includes,
+-                                   link_with : libpixpat.get_shared_lib())
++                                   link_with : libpixpat_default)
+ 
+ # Internal dep that embeds pixpat into the linking target, so consumers can
+ # avoid a runtime libpixpat.so dep.
+ libpixpat_static_dep = declare_dependency(include_directories : public_includes,
+-                                          link_with : libpixpat.get_static_lib())
++                                          link_with : libpixpat_static)
+ 
+ install_headers('pixpat-native/inc/pixpat/pixpat.h', subdir : 'pixpat')
+ 
+ pkg = import('pkgconfig')
+-pkg.generate(libpixpat.get_shared_lib())
++pkg.generate(libpixpat_default)
+ 
+ if have_both
+     subdir('pixpat-native/tests')
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
