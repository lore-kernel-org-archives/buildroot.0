Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE17606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mnrVtLc3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45EA660743;
	Thu, 31 Dec 2026 16:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rE-zlFa8Z9Eb; Thu, 31 Dec 2026 16:22:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 49E60606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798734146;
	b=o3vHYemV0UQyn/ep8prGaI3Jzr6EgY3afWrSDVcX3BkcRDOYkFnAOlK4zI3VAswGXlu7
	 NXl7eaIHsrAH1Wo7FBrhIiSzbpXyOAtWGoShvX2BW4gx68SEzozDjZkkqbq95VOirtJGH
	 dgslxnm21XdX5oq0gH291ePD6+C370y0d9LUIEl6PUfeXZ/j3o6X2CUqeO2SqhgYLn1yB
	 cyvWjS68fNHZlSRS9B20cK/Jryw4Io2yFyVSCsrfeyRm3fH5X5HudLSSs3SXzvex06/Fi
	 a5HCkM1vdZi2X403zpsgxQZ4Naa8GH0bCHdaWlUUITjup+FFQSxC0rOmMJbiTBTn3cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798734146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=HG/cpp+l2Ap6QWsXhk49nVtfVdQ93hBI2EWXJO3dwx8=;
	b=hwWztlFC46Oe2hy4+Lykm+k1LJKKw9d3DibGPTrYaDNaW+327RRR0tLbk7CoQjUefYJz
	 +aih1IKMQIwN5NOY7TV1Yxq6GabU9/iAwNiFwxouY3IweuqtZgizfJTbVpglZT287WUYE
	 yUEe8614E3g3E0PpzCWooi6nnzHJcaYo/0ilmWUDKemREpHI9ThTccMlY0/Ie3zUy2gR8
	 WmiIcoGdWhEEaC5tBk3x5/SXTd0apUNALjFZHo8ZK0Lnk48hlue8Tdt1Iwp/0Pbr+2ANS
	 oTSCnvXENXELezuLNvxjEw6xbhLD09J2TnfEOIFPg6s/YkdlN/8bOA/+1EHWhdIO9zQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798734146;
	bh=HG/cpp+l2Ap6QWsXhk49nVtfVdQ93hBI2EWXJO3dwx8=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=mnrVtLc3gzXhxEZVCAbNEYI8k4gNVTqo5MdhUkqXWp7a7dlrWuZqZQH6JhNq9qcC4
	 d7RC7yzs+XfEK2VN2WkAiBeQz/U8Y7WcoCGAVp9+yrUg2oPraT0SVL7IJAgz26l57D
	 M41QoVpaeQN96XdaOjmMhXGitcyiVt7l6PLQZ+nnyQP68pJH9f16gUDChcWaoMf4oA
	 iRlirrko/uUa9g3LWcZe61PV8MJ/VkObm0q6A8wn1Fgjz/p7iSS+RrgGMPzQ/wpvJJ
	 KHvBlF1lPA81b5ucjIZ6PodDFXZBWCT6Vmm63TTi49LcUl51PfzWUwGMv5ENUB06XE
	 cRnKpey3EIUQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49E60606EC;
	Thu, 31 Dec 2026 16:22:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D1071E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:22:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B6FE240626
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:22:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IwXyLu2p6VXz for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:22:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D4A5240623
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D4A5240623
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:22:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8EFB41A021F;
 Thu, 31 Dec 2026 16:22:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5294D608A6;
 Thu, 31 Dec 2026 16:22:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7BAC811550051; Thu, 31 Dec 2026 17:22:13 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Devoogdt <thomas@devoogdt.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Thu, 31 Dec 2026 17:22:09 +0100
Message-ID: <20261231162210.838497-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/libglib2: fix cross-compilation with
 introspection
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since GLib 2.90.1, girepository/introspection/meson.build prepends the
build directories of libglib, libgobject, libgmodule and libgio to
LD_LIBRARY_PATH when running g-ir-scanner. When cross-compiling, those
libraries are target libraries, but g-ir-scanner runs on the host, so
its Python process may load them instead of the host libraries, since
they share the same soname. This causes build failures such as:

  ImportError: libselinux.so.1: cannot open shared object file: No such
  file or directory
  ImportError: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.43'
  not found (required by .../libglib-2.0.so.0)
  ImportError: .../libglib-2.0.so.0: ELF file data encoding not
  little-endian

Apply the patch submitted upstream that only prepends the build library
paths for native builds.

OpenEmbedded is already carrying the same patch, added when updating
GLib to 2.90.1:
https://git.openembedded.org/openembedded-core/commit/?id=d3d0a82224afad263897b851a63d7caf3a369d51

Fixes: https://autobuild.buildroot.org/results/f94ba7938b2ed177234a1bb7f50b0aefb70cfc25/
Fixes: fabeb8ac213ddbeb182644c8f4324d75b35ddf9a ("package/libglib2: bump to version 2.90.1")
Cc: Thomas Devoogdt <thomas@devoogdt.com>
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...ry-path-for-g-ir-scanner-when-native.patch | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 package/libglib2/0001-girepository-Only-prepend-library-path-for-g-ir-scanner-when-native.patch

diff --git a/package/libglib2/0001-girepository-Only-prepend-library-path-for-g-ir-scanner-when-native.patch b/package/libglib2/0001-girepository-Only-prepend-library-path-for-g-ir-scanner-when-native.patch
new file mode 100644
index 0000000000..b4bcba8631
--- /dev/null
+++ b/package/libglib2/0001-girepository-Only-prepend-library-path-for-g-ir-scanner-when-native.patch
@@ -0,0 +1,53 @@
+From dfed9685123057188acba0cf45d213b5e3616683 Mon Sep 17 00:00:00 2001
+From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+Date: Thu, 26 Nov 2026 10:06:40 +0000
+Subject: [PATCH] girepository: Only prepend library path for g-ir-scanner when
+ native
+
+g-ir-scanner runs on the build machine. When cross compiling, the
+libraries we just built are for the host machine, but share a soname
+with the build machine's, so the scanner's Python loads them instead
+and fails, for example:
+
+  ImportError: /lib/x86_64-linux-gnu/libmount.so.1: version `MOUNT_2_40'
+  not found (required by .../build/gio/libgio-2.0.so.0)
+
+Only set the library path for native builds.
+
+The native failure reported in the same issue is a Meson bug
+(mesonbuild/meson#16382) and is fixed there.
+
+Closes #4068
+
+Upstream: https://gitlab.gnome.org/GNOME/glib/-/merge_requests/5553
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ girepository/introspection/meson.build | 12 +++++++++---
+ 1 file changed, 9 insertions(+), 3 deletions(-)
+
+diff --git a/girepository/introspection/meson.build b/girepository/introspection/meson.build
+index 4dc44aefa9..3c1ab055ac 100644
+--- a/girepository/introspection/meson.build
++++ b/girepository/introspection/meson.build
+@@ -22,9 +22,15 @@ gi_gen_env_variables = environment()
+ # Use currently built libraries to run g-ir-scanner and the various tools
+ # this may not happen if we don't set the library paths.
+ # FIXME: https://github.com/mesonbuild/meson/issues/16127
+-gi_gen_env_variables.prepend(glib_exec_var_library_path,
+-  fs.parent(libglib.full_path()), fs.parent(libgobject.full_path()),
+-  fs.parent(libgmodule.full_path()), fs.parent(libgio.full_path()))
++#
++# g-ir-scanner runs on the build machine, so when cross compiling the built
++# libraries are for the wrong machine and must not be loaded by it.
++# See https://gitlab.gnome.org/GNOME/glib/-/issues/4068
++if not meson.is_cross_build()
++  gi_gen_env_variables.prepend(glib_exec_var_library_path,
++    fs.parent(libglib.full_path()), fs.parent(libgobject.full_path()),
++    fs.parent(libgmodule.full_path()), fs.parent(libgio.full_path()))
++endif
+ 
+ if 'address' in glib_sanitizers
+   gi_gen_env_variables.append('ASAN_OPTIONS',
+-- 
+GitLab
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
