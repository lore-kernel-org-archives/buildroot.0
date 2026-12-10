Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D8F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b0IseaLi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OoUv0Tou
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0E5B60B16;
	Thu, 10 Dec 2026 16:43:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tmoKTHxyIgS1; Thu, 10 Dec 2026 16:43:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 322C6605D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921034;
	b=e3/FMivjkZNsYfhY+PFjW+84Gm3T+1fYMJs02CrY8oTxNje7Xkyj80Cj906jKa7dCf4c
	 ipIguUZRVkiLqgFBQd7JA6JEpiYE4h3uu9WlN1LuQhu4JRu9Tdpxx5IPvOCJeyls81v+L
	 /q3orXFCrkTc6GsSkYdAbVBuawYy//oIu9REf/YRybVS3yJl0P8CQss04h40L6L/EP3H7
	 psLysl/Tf/3+5IIUMY5+XRLPOQLk/Lt052Y+n5UvLVa0VOi4odXHhoti5US+EZc9qmDPC
	 wII1zeJB3mhU19Mt1hr5xbaX/GG7twuVKu9IXfvVyWM1+FkG+iQfIBTw9KK43AfpBjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=H2A5rFF0b9HzM7uuW8gpvbSRVTJl+tpPHBGyyuAhH5g=;
	b=W5ZByT+RKliAYzzKcOmOWknoXXsy8CBLn5NF1r9gbhkbRrXkVx3mX1X9yAx1HzZNeNrs
	 oc+kV8DNt+haswfYx1CGRul+hHv3hQSYLcPiCTrpaILavqBNN4hT4YFh1LZ0oPwK/rfep
	 m25U+OhYmT04TD/QUw32ofdes4xhmXY32f7dgHIlg1osO7Jwd1lTDkumgBsMGLi2Seajn
	 E8NGJKxSpOQyuNToAU31NSp/8kFC4jOXIe0n0W+Vk4ggp3yUILtUC1oM33rs/P8bFsuhe
	 EeClOzYEPTNtf1HuaNQwgSZOUy77Jbq1lcXNyYyrzbIkvMWUQiOa0uBRm4THEV14BUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796921034;
	bh=H2A5rFF0b9HzM7uuW8gpvbSRVTJl+tpPHBGyyuAhH5g=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=b0IseaLiKDq1pRAjy2JoYNHdvvPkXmbRaSY01sdE1LBUy9MfWheGU7MaKgVMsOmo6
	 VlXshjx73oXvALUznZhsuvqH+lhMpm4I95fr5F/r+f7Eu6d87IRPOMVOcYBn6J1oZ6
	 u+RX0zYVUCt66+kg6VLlecOJ3H9+UAj3VNYxsewSDMnK1SiqibTpniZV17+0Wf/9MZ
	 CWQFOvCR1W+a3ObY8Qfw8CcxZ1KMwd0n7IOh1C2LAT4Ogw4P2r9dTPgVpNCbHdhpaf
	 ZG5UotR09ifgkON80j3SFDQpRckEV274FzEZu/0YIQBLBlX22JiuXQVRV3Aapxkfhv
	 bd8ZWX/9+0s3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 322C6605D3;
	Thu, 10 Dec 2026 16:43:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A28D76E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE98B40C39
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t3zj0pLSzNuv for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C6CA940C2F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OoUv0Tou
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C6CA940C2F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:43:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bhFExBjqcFYYXbhFEx55cm; Thu, 10 Dec 2026 17:43:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796921028; bh=xkLxZmJR+wj/JhJT/jiDIxZ8pZmomvDUiWCQKQo8dMU=;
 h=From:To:Subject:Date:MIME-Version;
 b=OoUv0Tou1Q7MnGIHZjeIvK0/c/DR5VRngNyvang4P9AR3s99Gg9Lct5TFgi1HZlyZ
 NVZHzpWkIdSUpiJPuYrBjCN9gMgn8drAX8UMWbmvzKYYkG8Rle51ilOVICuDQb+qbA
 KjPujL3NUdorTVQOMMHEnYG5hJsbfRCb0esWvgUM0+ga1ONhtj02s2GKBo+XYl/n1t
 jnVzg/GKfnj+pXRT2+qETsbtpZxoDNFVG+4Rpe+LSwBOe8SjQ0Q1UgAcB0T5cosdnH
 E67NR7GA+4B8XX6E5jp2CN5rgGVYWlbWl7Y5jVKuP+fVIH3O0y5o5Iow9/wrrCSfa8
 UeZb4vsfbUneQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 17:43:48 +0100
Message-ID: <20261210164348.2838840-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFOYU8fKoTXBCrLx5kF5z+BsoKsPs3OUjnSxuETPzSrzv/r8Fkqh1rYLjdKyL52F1p55EWyfi107D/PutG6aA2o3gHGLppUrZ+k3ylpGzzoS7Gm0i2U6
 ZUNGIv/bVcVeo9LU0tq1pdsVmHUMNiuklDN8hUcvdNF+k3Hn/fjwN9hs4Ap0xN9kQuKBGXe+e3QZCvzBfJr/dGfIWtkJ/Sip41TNYU+FY6jMIUrbKw2MpMKE
 ZA7rx1RQlf8mweHni5trLIF21nET2faj0fMp1s98rEi4eTOGy/7587RmYjlMoFZJ
Subject: [Buildroot] [PATCH] package/util-linux: security bump to 2.41.6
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

Security fixes:

 CVE-2026-76642 - mount(8) post-mount hooks execute after helper failure.
   When an external mount.<type> helper exits nonzero, post-mount hooks
   (X-mount.idmap, X-mount.owner/group/mode) still execute as if the
   mount had succeeded, allowing privileged operations on the
   pre-existing target filesystem.

 CVE-2026-78410 - mount(8) TOCTOU race on source path.
   In restricted (SUID, non-root) mode, the source path is
   canonicalized with realpath() as euid=0, following symlinks through
   user-writable directories. Additionally, open_tree() follows
   symlinks in intermediate path components. A local attacker can
   redirect a privileged mount or post-mount ownership change to an
   arbitrary path.

 CVE-2026-78408 - nsenter(1), unshare(1) file descriptor leak.
   File descriptors in nsenter and unshare were not created with
   O_CLOEXEC, potentially leaking them across exec.

 wall(1), write(1) - hostname escape sequence injection.
   Additional fix for CVE-2024-28085: the banner headers still
   interpolated the system hostname without sanitization.

Full release notes: https://www.kernel.org/pub/linux/utils/util-linux/v2.41/v2.41.6-ReleaseNotes

Drop local patch 0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
since it's part of this release, and with it the CVE-2026-27456 entry in
UTIL_LINUX_IGNORE_CVES.

The CVE-2026-78410 fix in 2.41.6 uses RESOLVE_NO_SYMLINKS in
libmount/src/hook_idmap.c without including fileutils.h, that provides
its fallback definition. glibc may define it through its own headers,
but musl doesn't, so the build fails with:

  libmount/src/hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' undeclared

Moreover the fallback value is wrong (0x02 is RESOLVE_NO_MAGICLINKS,
not RESOLVE_NO_SYMLINKS that is 0x04), making the protection silently
ineffective, and the same fix breaks the build when libmount is built
without mountfd support (mnt_open_tree() undeclared).

So add 3 upstream patches from the stable/v2.41 branch to both
util-linux and util-linux-libs, that also builds libmount, to fix all
of them.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...sing-fileutils.h-include-to-hook_idm.patch |  37 ++++++
 ...at2-RESOLVE_NO_SYMLINKS-for-backing-.patch |  59 ---------
 ...x-RESOLVE_NO_SYMLINKS-fallback-value.patch |  70 +++++++++++
 ..._LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch | 113 ++++++++++++++++++
 ...sing-fileutils.h-include-to-hook_idm.patch |  37 ++++++
 ...x-RESOLVE_NO_SYMLINKS-fallback-value.patch |  70 +++++++++++
 ..._LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch | 113 ++++++++++++++++++
 package/util-linux/util-linux.hash            |   2 +-
 package/util-linux/util-linux.mk              |   5 +-
 9 files changed, 442 insertions(+), 64 deletions(-)
 create mode 100644 package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
 delete mode 100644 package/util-linux/0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
 create mode 100644 package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
 create mode 100644 package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
 create mode 100644 package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
 create mode 100644 package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
 create mode 100644 package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch

diff --git a/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch b/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
new file mode 100644
index 0000000000..4ef7daa6d1
--- /dev/null
+++ b/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
@@ -0,0 +1,37 @@
+From 79c2881c27a0b40889cd5433d9f125689826d1d2 Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Wed, 2 Sep 2026 13:32:27 +0200
+Subject: [PATCH] libmount: add missing fileutils.h include to hook_idmap.c
+
+The hook_idmap.c uses RESOLVE_NO_SYMLINKS (added by commit fb8e26535)
+but does not include fileutils.h, which provides the fallback #define
+for this constant.
+
+On Fedora (glibc 2.40+), this is masked because glibc's
+<bits/fcntl-linux.h> transitively includes <linux/openat2.h>, which
+defines RESOLVE_NO_SYMLINKS. On Ubuntu (and other distros with older
+glibc), <fcntl.h> does not pull in openat2.h, so the build fails:
+
+  hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' undeclared
+
+Fixes: fb8e26535 ("libmount: pin source path with openat2() for restricted users")
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit 7e2e010874b10b3aabdc3c4c844c9ffc46a4a374)
+Upstream: https://github.com/util-linux/util-linux/commit/79c2881c27a0b40889cd5433d9f125689826d1d2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libmount/src/hook_idmap.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
+index 97d8e0d1ec2..d4d7fbacc82 100644
+--- a/libmount/src/hook_idmap.c
++++ b/libmount/src/hook_idmap.c
+@@ -23,6 +23,7 @@
+ 
+ #include "strutils.h"
+ #include "all-io.h"
++#include "fileutils.h"
+ #include "namespace.h"
+ 
+ #include "mountP.h"
diff --git a/package/util-linux/0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch b/package/util-linux/0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
deleted file mode 100644
index 7195c223ac..0000000000
--- a/package/util-linux/0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From 2dacaf3eea391e3bbf48e7d3ecce02cafe045b6d Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Wed, 27 May 2026 15:15:22 +0200
-Subject: [PATCH] loopdev: use openat2(RESOLVE_NO_SYMLINKS) for backing file
-
-Use ul_open_no_symlinks() instead of open(O_NOFOLLOW) when
-LOOPDEV_FL_NOFOLLOW is set.  O_NOFOLLOW only rejects symlinks at the
-last path component, but TOCTOU attacks swap intermediate components.
-openat2(RESOLVE_NO_SYMLINKS) rejects symlinks at any component.
-
-Upstream: https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/commit/?h=stable/v2.41&id=2dacaf3eea391e3bbf48e7d3ecce02cafe045b6d
-CVE: CVE-2026-27456
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit 119d23f1e3f55cf10e3c66dab80fc308c9f26456)
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
-[Fiona: add CVE trailer]
-Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
----
- lib/loopdev.c | 23 ++++++++++++++---------
- 1 file changed, 14 insertions(+), 9 deletions(-)
-
-diff --git a/lib/loopdev.c b/lib/loopdev.c
-index 76685be70..31377fc9a 100644
---- a/lib/loopdev.c
-+++ b/lib/loopdev.c
-@@ -1412,16 +1412,21 @@ int loopcxt_setup_device(struct loopdev_cxt *lc)
- 	if (lc->config.info.lo_flags & LO_FLAGS_DIRECT_IO)
- 		flags |= O_DIRECT;
- 	if (lc->flags & LOOPDEV_FL_NOFOLLOW)
--		flags |= O_NOFOLLOW;
--
--	if ((file_fd = open(lc->filename, mode | flags)) < 0) {
--		if (mode != O_RDONLY && (errno == EROFS || errno == EACCES))
--			file_fd = open(lc->filename, (mode = O_RDONLY) | flags);
-+		file_fd = ul_open_no_symlinks(lc->filename, mode | flags, 0);
-+	else
-+		file_fd = open(lc->filename, mode | flags);
- 
--		if (file_fd < 0) {
--			DBG(SETUP, ul_debugobj(lc, "open backing file failed: %m"));
--			return -errno;
--		}
-+	if (file_fd < 0 && mode != O_RDONLY
-+	    && (errno == EROFS || errno == EACCES)) {
-+		mode = O_RDONLY;
-+		if (lc->flags & LOOPDEV_FL_NOFOLLOW)
-+			file_fd = ul_open_no_symlinks(lc->filename, mode | flags, 0);
-+		else
-+			file_fd = open(lc->filename, mode | flags);
-+	}
-+	if (file_fd < 0) {
-+		DBG(SETUP, ul_debugobj(lc, "open backing file failed: %m"));
-+		return -errno;
- 	}
- 	DBG(SETUP, ul_debugobj(lc, "backing file open: OK"));
- 
--- 
-2.47.3
-
diff --git a/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch b/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
new file mode 100644
index 0000000000..a09457818b
--- /dev/null
+++ b/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
@@ -0,0 +1,70 @@
+From ba905a1874959c70fd706aa7d49df61076864e0a Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Tue, 8 Sep 2026 10:26:38 +0200
+Subject: [PATCH] lib/fileutils: fix RESOLVE_NO_SYMLINKS fallback value
+
+The fallback #define used 0x02, but that is RESOLVE_NO_MAGICLINKS.
+The correct value, as used by the kernel and glibc, is 0x04.
+
+The fallback is not dead code: no libmount source includes
+<linux/openat2.h>, and glibc provides the RESOLVE_* macros only via
+<bits/openat2.h>, which is a recent addition. On older glibc libmount
+then asks openat2() to block magic-links instead of symlinks. The
+syscall succeeds and follows the symlink, so the protection in
+mnt_context_open_tree(), hook_mount.c and hook_idmap.c is silently
+ineffective.
+
+Move the <linux/openat2.h> include from lib/fileutils.c to
+include/fileutils.h so all users get the kernel values, and correct
+the fallback.
+
+Fixes: b9e07ce6f ("lib/fileutils: add ul_openat_resolve() openat2 wrapper")
+Addresses: https://github.com/util-linux/util-linux/issues/4606
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit 20361d66df4d3f32d5e137fe61a55cdf156c91f0)
+Upstream: https://github.com/util-linux/util-linux/commit/ba905a1874959c70fd706aa7d49df61076864e0a
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/fileutils.h | 6 +++++-
+ lib/fileutils.c     | 4 ----
+ 2 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/include/fileutils.h b/include/fileutils.h
+index 09395620aa6..0b36104bed8 100644
+--- a/include/fileutils.h
++++ b/include/fileutils.h
+@@ -11,6 +11,10 @@
+ #include <dirent.h>
+ #include <sys/stat.h>
+ 
++#ifdef HAVE_LINUX_OPENAT2_H
++# include <linux/openat2.h>
++#endif
++
+ #include "c.h"
+ 
+ extern int mkstemp_cloexec(char *template);
+@@ -66,7 +70,7 @@ extern int ul_openat_resolve(int dirfd, const char *path, int flags,
+ 			     mode_t mode, unsigned long long resolve);
+ 
+ #ifndef RESOLVE_NO_SYMLINKS
+-# define RESOLVE_NO_SYMLINKS	0x02
++# define RESOLVE_NO_SYMLINKS	0x04
+ #endif
+ #ifndef RESOLVE_BENEATH
+ # define RESOLVE_BENEATH	0x08
+diff --git a/lib/fileutils.c b/lib/fileutils.c
+index 1142febb016..8ca2c0aaeb1 100644
+--- a/lib/fileutils.c
++++ b/lib/fileutils.c
+@@ -16,10 +16,6 @@
+ #include <fcntl.h>
+ #include <errno.h>
+ 
+-#ifdef HAVE_LINUX_OPENAT2_H
+-# include <linux/openat2.h>
+-#endif
+-
+ #include "c.h"
+ #include "all-io.h"
+ #include "fileutils.h"
diff --git a/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch b/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
new file mode 100644
index 0000000000..01857e7f9e
--- /dev/null
+++ b/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
@@ -0,0 +1,113 @@
+From 233cf7321e9d0fd2cea901d0a97e565c725640ad Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Thu, 3 Sep 2026 10:01:29 +0200
+Subject: [PATCH] libmount: use USE_LIBMOUNT_MOUNTFD_SUPPORT for idmap hook
+
+The idmap hookset was originally guarded by HAVE_MOUNTFD_API (kernel
+headers have the new mount syscalls) rather than
+USE_LIBMOUNT_MOUNTFD_SUPPORT (libmount is built with mountfd support).
+
+This was intentional (commit 9040c0900, 2022) -- the idea was to keep
+idmap working even with --disable-libmount-mountfd-support by calling
+the raw open_tree() syscall directly, while using an inner #ifdef
+USE_LIBMOUNT_MOUNTFD_SUPPORT to optionally reuse the sysapi fd_tree.
+
+This fine-grained approach broke when the CVE-2026-78410 fix replaced
+the raw open_tree() call with mnt_open_tree(), which is only available
+under USE_LIBMOUNT_MOUNTFD_SUPPORT. The build fails with
+--disable-libmount-mountfd-support because mnt_open_tree() is
+undeclared.
+
+Rather than maintaining two code paths for a feature that fundamentally
+depends on the new mount API, gate the entire idmap hookset on
+USE_LIBMOUNT_MOUNTFD_SUPPORT -- consistent with how hookset_mount is
+guarded. Remove the now-redundant inner #ifdef.
+
+Also add a note to mount.8 that X-mount.idmap requires the new
+fd-based mount API.
+
+Addresses: https://github.com/util-linux/util-linux/issues/4598
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit e06799ac325a881a297d2ffd6fe568cacdcd00ab)
+Upstream: https://github.com/util-linux/util-linux/commit/233cf7321e9d0fd2cea901d0a97e565c725640ad
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libmount/src/hook_idmap.c | 6 ++----
+ libmount/src/hooks.c      | 2 +-
+ libmount/src/version.c    | 2 +-
+ sys-utils/mount.8.adoc    | 1 +
+ 4 files changed, 5 insertions(+), 6 deletions(-)
+
+diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
+index d4d7fbacc82..94c0250978a 100644
+--- a/libmount/src/hook_idmap.c
++++ b/libmount/src/hook_idmap.c
+@@ -32,7 +32,7 @@
+ # include <linux/nsfs.h>
+ #endif
+ 
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 
+ typedef enum idmap_type_t {
+ 	ID_TYPE_UID,	/* uidmap entry */
+@@ -317,7 +317,6 @@ static int hook_mount_post(
+ 	 * Once a mount has been attached to the filesystem it can't be
+ 	 * idmapped anymore. So create a new detached mount.
+ 	 */
+-#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	{
+ 		struct libmnt_sysapi *api = mnt_context_get_sysapi(cxt);
+ 
+@@ -327,7 +326,6 @@ static int hook_mount_post(
+ 			DBG(HOOK, ul_debugobj(hs, " reuse tree FD"));
+ 		}
+ 	}
+-#endif
+ 	if (fd_tree < 0)
+ 		fd_tree = mnt_open_tree(AT_FDCWD, target,
+ 			    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC |
+@@ -544,4 +542,4 @@ const struct libmnt_hookset hookset_idmap =
+ 	.deinit = hookset_deinit
+ };
+ 
+-#endif /* HAVE_MOUNTFD_API && HAVE_LINUX_MOUNT_H */
++#endif /* USE_LIBMOUNT_MOUNTFD_SUPPORT */
+diff --git a/libmount/src/hooks.c b/libmount/src/hooks.c
+index 23eca4efdc4..5ae91edd7aa 100644
+--- a/libmount/src/hooks.c
++++ b/libmount/src/hooks.c
+@@ -45,7 +45,7 @@ static const struct libmnt_hookset *const hooksets[] =
+ 	&hookset_mount,
+ #endif
+ 	&hookset_mount_legacy,
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	&hookset_idmap,
+ #endif
+ 	&hookset_owner
+diff --git a/libmount/src/version.c b/libmount/src/version.c
+index 3b61618b553..5c70ebf8a9f 100644
+--- a/libmount/src/version.c
++++ b/libmount/src/version.c
+@@ -37,7 +37,7 @@ static const char *lib_features[] = {
+ #ifdef USE_LIBMOUNT_SUPPORT_NAMESPACES
+ 	"namespaces",
+ #endif
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	"idmapping",
+ #endif
+ #ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+diff --git a/sys-utils/mount.8.adoc b/sys-utils/mount.8.adoc
+index add2914ae0f..4bc1bb0f9b9 100644
+--- a/sys-utils/mount.8.adoc
++++ b/sys-utils/mount.8.adoc
+@@ -790,6 +790,7 @@ Set _mountpoint_'s mode after mounting.
+ 
+ *X-mount.idmap*=__id-type__:__id-mount__:__id-host__:__id-range__ [__id-type__:__id-mount__:__id-host__:__id-range__], *X-mount.idmap*=__file__::
+ Use this option to create an idmapped mount.
++This feature requires the new file-descriptor-based mount API (available since Linux 5.2).
+ An idmapped mount allows to change ownership of all files located under a mount according to the ID-mapping associated with a user namespace.
+ The ownership change is tied to the lifetime and localized to the relevant mount.
+ The relevant ID-mapping can be specified in two ways:
diff --git a/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch b/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
new file mode 100644
index 0000000000..4ef7daa6d1
--- /dev/null
+++ b/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
@@ -0,0 +1,37 @@
+From 79c2881c27a0b40889cd5433d9f125689826d1d2 Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Wed, 2 Sep 2026 13:32:27 +0200
+Subject: [PATCH] libmount: add missing fileutils.h include to hook_idmap.c
+
+The hook_idmap.c uses RESOLVE_NO_SYMLINKS (added by commit fb8e26535)
+but does not include fileutils.h, which provides the fallback #define
+for this constant.
+
+On Fedora (glibc 2.40+), this is masked because glibc's
+<bits/fcntl-linux.h> transitively includes <linux/openat2.h>, which
+defines RESOLVE_NO_SYMLINKS. On Ubuntu (and other distros with older
+glibc), <fcntl.h> does not pull in openat2.h, so the build fails:
+
+  hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' undeclared
+
+Fixes: fb8e26535 ("libmount: pin source path with openat2() for restricted users")
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit 7e2e010874b10b3aabdc3c4c844c9ffc46a4a374)
+Upstream: https://github.com/util-linux/util-linux/commit/79c2881c27a0b40889cd5433d9f125689826d1d2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libmount/src/hook_idmap.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
+index 97d8e0d1ec2..d4d7fbacc82 100644
+--- a/libmount/src/hook_idmap.c
++++ b/libmount/src/hook_idmap.c
+@@ -23,6 +23,7 @@
+ 
+ #include "strutils.h"
+ #include "all-io.h"
++#include "fileutils.h"
+ #include "namespace.h"
+ 
+ #include "mountP.h"
diff --git a/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch b/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
new file mode 100644
index 0000000000..a09457818b
--- /dev/null
+++ b/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
@@ -0,0 +1,70 @@
+From ba905a1874959c70fd706aa7d49df61076864e0a Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Tue, 8 Sep 2026 10:26:38 +0200
+Subject: [PATCH] lib/fileutils: fix RESOLVE_NO_SYMLINKS fallback value
+
+The fallback #define used 0x02, but that is RESOLVE_NO_MAGICLINKS.
+The correct value, as used by the kernel and glibc, is 0x04.
+
+The fallback is not dead code: no libmount source includes
+<linux/openat2.h>, and glibc provides the RESOLVE_* macros only via
+<bits/openat2.h>, which is a recent addition. On older glibc libmount
+then asks openat2() to block magic-links instead of symlinks. The
+syscall succeeds and follows the symlink, so the protection in
+mnt_context_open_tree(), hook_mount.c and hook_idmap.c is silently
+ineffective.
+
+Move the <linux/openat2.h> include from lib/fileutils.c to
+include/fileutils.h so all users get the kernel values, and correct
+the fallback.
+
+Fixes: b9e07ce6f ("lib/fileutils: add ul_openat_resolve() openat2 wrapper")
+Addresses: https://github.com/util-linux/util-linux/issues/4606
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit 20361d66df4d3f32d5e137fe61a55cdf156c91f0)
+Upstream: https://github.com/util-linux/util-linux/commit/ba905a1874959c70fd706aa7d49df61076864e0a
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/fileutils.h | 6 +++++-
+ lib/fileutils.c     | 4 ----
+ 2 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/include/fileutils.h b/include/fileutils.h
+index 09395620aa6..0b36104bed8 100644
+--- a/include/fileutils.h
++++ b/include/fileutils.h
+@@ -11,6 +11,10 @@
+ #include <dirent.h>
+ #include <sys/stat.h>
+ 
++#ifdef HAVE_LINUX_OPENAT2_H
++# include <linux/openat2.h>
++#endif
++
+ #include "c.h"
+ 
+ extern int mkstemp_cloexec(char *template);
+@@ -66,7 +70,7 @@ extern int ul_openat_resolve(int dirfd, const char *path, int flags,
+ 			     mode_t mode, unsigned long long resolve);
+ 
+ #ifndef RESOLVE_NO_SYMLINKS
+-# define RESOLVE_NO_SYMLINKS	0x02
++# define RESOLVE_NO_SYMLINKS	0x04
+ #endif
+ #ifndef RESOLVE_BENEATH
+ # define RESOLVE_BENEATH	0x08
+diff --git a/lib/fileutils.c b/lib/fileutils.c
+index 1142febb016..8ca2c0aaeb1 100644
+--- a/lib/fileutils.c
++++ b/lib/fileutils.c
+@@ -16,10 +16,6 @@
+ #include <fcntl.h>
+ #include <errno.h>
+ 
+-#ifdef HAVE_LINUX_OPENAT2_H
+-# include <linux/openat2.h>
+-#endif
+-
+ #include "c.h"
+ #include "all-io.h"
+ #include "fileutils.h"
diff --git a/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch b/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
new file mode 100644
index 0000000000..01857e7f9e
--- /dev/null
+++ b/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
@@ -0,0 +1,113 @@
+From 233cf7321e9d0fd2cea901d0a97e565c725640ad Mon Sep 17 00:00:00 2001
+From: Karel Zak <kzak@redhat.com>
+Date: Thu, 3 Sep 2026 10:01:29 +0200
+Subject: [PATCH] libmount: use USE_LIBMOUNT_MOUNTFD_SUPPORT for idmap hook
+
+The idmap hookset was originally guarded by HAVE_MOUNTFD_API (kernel
+headers have the new mount syscalls) rather than
+USE_LIBMOUNT_MOUNTFD_SUPPORT (libmount is built with mountfd support).
+
+This was intentional (commit 9040c0900, 2022) -- the idea was to keep
+idmap working even with --disable-libmount-mountfd-support by calling
+the raw open_tree() syscall directly, while using an inner #ifdef
+USE_LIBMOUNT_MOUNTFD_SUPPORT to optionally reuse the sysapi fd_tree.
+
+This fine-grained approach broke when the CVE-2026-78410 fix replaced
+the raw open_tree() call with mnt_open_tree(), which is only available
+under USE_LIBMOUNT_MOUNTFD_SUPPORT. The build fails with
+--disable-libmount-mountfd-support because mnt_open_tree() is
+undeclared.
+
+Rather than maintaining two code paths for a feature that fundamentally
+depends on the new mount API, gate the entire idmap hookset on
+USE_LIBMOUNT_MOUNTFD_SUPPORT -- consistent with how hookset_mount is
+guarded. Remove the now-redundant inner #ifdef.
+
+Also add a note to mount.8 that X-mount.idmap requires the new
+fd-based mount API.
+
+Addresses: https://github.com/util-linux/util-linux/issues/4598
+Signed-off-by: Karel Zak <kzak@redhat.com>
+(cherry picked from commit e06799ac325a881a297d2ffd6fe568cacdcd00ab)
+Upstream: https://github.com/util-linux/util-linux/commit/233cf7321e9d0fd2cea901d0a97e565c725640ad
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libmount/src/hook_idmap.c | 6 ++----
+ libmount/src/hooks.c      | 2 +-
+ libmount/src/version.c    | 2 +-
+ sys-utils/mount.8.adoc    | 1 +
+ 4 files changed, 5 insertions(+), 6 deletions(-)
+
+diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
+index d4d7fbacc82..94c0250978a 100644
+--- a/libmount/src/hook_idmap.c
++++ b/libmount/src/hook_idmap.c
+@@ -32,7 +32,7 @@
+ # include <linux/nsfs.h>
+ #endif
+ 
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 
+ typedef enum idmap_type_t {
+ 	ID_TYPE_UID,	/* uidmap entry */
+@@ -317,7 +317,6 @@ static int hook_mount_post(
+ 	 * Once a mount has been attached to the filesystem it can't be
+ 	 * idmapped anymore. So create a new detached mount.
+ 	 */
+-#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	{
+ 		struct libmnt_sysapi *api = mnt_context_get_sysapi(cxt);
+ 
+@@ -327,7 +326,6 @@ static int hook_mount_post(
+ 			DBG(HOOK, ul_debugobj(hs, " reuse tree FD"));
+ 		}
+ 	}
+-#endif
+ 	if (fd_tree < 0)
+ 		fd_tree = mnt_open_tree(AT_FDCWD, target,
+ 			    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC |
+@@ -544,4 +542,4 @@ const struct libmnt_hookset hookset_idmap =
+ 	.deinit = hookset_deinit
+ };
+ 
+-#endif /* HAVE_MOUNTFD_API && HAVE_LINUX_MOUNT_H */
++#endif /* USE_LIBMOUNT_MOUNTFD_SUPPORT */
+diff --git a/libmount/src/hooks.c b/libmount/src/hooks.c
+index 23eca4efdc4..5ae91edd7aa 100644
+--- a/libmount/src/hooks.c
++++ b/libmount/src/hooks.c
+@@ -45,7 +45,7 @@ static const struct libmnt_hookset *const hooksets[] =
+ 	&hookset_mount,
+ #endif
+ 	&hookset_mount_legacy,
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	&hookset_idmap,
+ #endif
+ 	&hookset_owner
+diff --git a/libmount/src/version.c b/libmount/src/version.c
+index 3b61618b553..5c70ebf8a9f 100644
+--- a/libmount/src/version.c
++++ b/libmount/src/version.c
+@@ -37,7 +37,7 @@ static const char *lib_features[] = {
+ #ifdef USE_LIBMOUNT_SUPPORT_NAMESPACES
+ 	"namespaces",
+ #endif
+-#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
++#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+ 	"idmapping",
+ #endif
+ #ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
+diff --git a/sys-utils/mount.8.adoc b/sys-utils/mount.8.adoc
+index add2914ae0f..4bc1bb0f9b9 100644
+--- a/sys-utils/mount.8.adoc
++++ b/sys-utils/mount.8.adoc
+@@ -790,6 +790,7 @@ Set _mountpoint_'s mode after mounting.
+ 
+ *X-mount.idmap*=__id-type__:__id-mount__:__id-host__:__id-range__ [__id-type__:__id-mount__:__id-host__:__id-range__], *X-mount.idmap*=__file__::
+ Use this option to create an idmapped mount.
++This feature requires the new file-descriptor-based mount API (available since Linux 5.2).
+ An idmapped mount allows to change ownership of all files located under a mount according to the ID-mapping associated with a user namespace.
+ The ownership change is tied to the lifetime and localized to the relevant mount.
+ The relevant ID-mapping can be specified in two ways:
diff --git a/package/util-linux/util-linux.hash b/package/util-linux/util-linux.hash
index b6393d6ec0..00290b4ad6 100644
--- a/package/util-linux/util-linux.hash
+++ b/package/util-linux/util-linux.hash
@@ -1,5 +1,5 @@
 # From https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.41/sha256sums.asc
-sha256  f586e35d320ff537aab3ffeca37e9ecd482ccbe013590db4429a414d8aa6a728  util-linux-2.41.5.tar.xz
+sha256  e596083744e746be7d2823b62b43f4418dd7bf56303b4dc09e6fe8112fe3d7ed  util-linux-2.41.6.tar.xz
 # License files, locally calculated
 sha256  4c2db318192bda62f3f8fcf71488bb5e602ae4385eba281d711b46cc13a40bb3  README.licensing
 sha256  527f738966ca396cd5a68c1509390de2a780c6b614d9ee57f7544a6161938ed1  Documentation/licenses/COPYING.BSD-2-Clause
diff --git a/package/util-linux/util-linux.mk b/package/util-linux/util-linux.mk
index 9ddf48a343..2992daa97d 100644
--- a/package/util-linux/util-linux.mk
+++ b/package/util-linux/util-linux.mk
@@ -8,7 +8,7 @@
 # util-linux-libs/util-linux-libs.mk needs to be updated accordingly as well.
 
 UTIL_LINUX_VERSION_MAJOR = 2.41
-UTIL_LINUX_VERSION = $(UTIL_LINUX_VERSION_MAJOR).5
+UTIL_LINUX_VERSION = $(UTIL_LINUX_VERSION_MAJOR).6
 UTIL_LINUX_SOURCE = util-linux-$(UTIL_LINUX_VERSION).tar.xz
 UTIL_LINUX_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/util-linux/v$(UTIL_LINUX_VERSION_MAJOR)
 
@@ -37,9 +37,6 @@ UTIL_LINUX_LICENSE_FILES = README.licensing \
 
 UTIL_LINUX_CPE_ID_VENDOR = kernel
 
-# 0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
-UTIL_LINUX_IGNORE_CVES += CVE-2026-27456
-
 # 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
 UTIL_LINUX_AUTORECONF = YES
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
