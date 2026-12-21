Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265C2606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YjJ4vfjD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gcye6vmY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0077E80C74;
	Mon, 21 Dec 2026 17:05:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5nErC_fo9Fwj; Mon, 21 Dec 2026 17:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0191980C75
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872705;
	b=hj9ok33mi+nujkVPIuvvmfu3J8U2hiau/LGFoX/Wb7jxY1Yg1m0BjiecK0pf95mwahC+
	 VY/JWHG7dREClPOW8RNxWxJJMte/Hsz7unJ9DYKVr4rsTyPBlF8efFzwzVSknXw2wfKsy
	 V9qJBYt2xRxG92OOg6vC+/+FbxkEoRTBv1ePoeAJPh7xzhw6inpdl5tZxtmAg8Usvkl0F
	 +cyz7OlqRoqnUNKRjbRVfUcp91ZLP/1GY8jBkfbp5TNUSSGVut0FEvjr8zQhdTRtStCpk
	 wSr6M6FCBC7k7IfoNIuJLAZkJ7y8gi8Lb1/Xk5X4Ia7c2PfFCaPPxPpod8n+9liHRsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+13p3aQjnpFU7Ka0vXlAJzSLC6rTkqWq8/1da7e5Xcc=;
	b=OThkdR2YkkO2WtQr2xaYUpmw5eHnfVNU9AbbyMkni0MBNqcbLBlscbrm8sjIgStFXQyd
	 9z3Cs1NhTqCwS36M0YuevYBmMKUrmFltUroYZ+O157+Gre/U28ABpd+VH6oKZVFkj83xL
	 N85Mf79vo6brNu9mGpFllV2+lAz1+SVlbldI96LLMrw3XHYUkKnLL5+0sQSlzOGJrpfwk
	 LYE0M2YDd/qG3Q8l8tDi5taXFcwWOu6jArety6D3wNpVvl569ZzV02qtjgXTjQLEq732n
	 zEe0vZhtajg+M66/EfV3cnPSSA9VVRxGJGiDl2p729igFQCvujZjv4Kwy+gnh/iez3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gcye6vmY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872705;
	bh=+13p3aQjnpFU7Ka0vXlAJzSLC6rTkqWq8/1da7e5Xcc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YjJ4vfjDLljX7tO4/B0cYGVIJDO8Vj+1evTH6JeUTtTAOxYzoxGUUH5lWwCX6HjIp
	 N0g0tdnE7a531KDG97RZ9hB8GBZ/QFWp8UsukiYEa1J4OSOLR9cMaqYYehj2X3n396
	 PVPktR6cldbtDfTQBXOezqAhCK6NBGc/NjB/nX/61mdEEGmXpNfkqX+85zHyKngT/O
	 oTdmX7mQislHfgmxkPM03tRo0wFwmxbIHskWTcnUAhsWcEkCYR/5TH/l4DaIkWOfs2
	 HT6rRfK776+lKcxhjq2IoewkkzVUyUfBnyW4/NfezuMkz8viuBWtJdWdrFSP2+mVQm
	 0rpUt+6f71LhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0191980C75;
	Mon, 21 Dec 2026 17:05:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC5CF2A8
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 780F880C74
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-KzMI9RfK0R for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B435E80C75
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=gcye6vmY
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B435E80C75
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:04:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fgoixjrE36VShfgoixX92Y; Mon, 21 Dec 2026 18:04:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797872696; bh=E+4oXtozmJzrYHIaAXuaiJLCQWVS3lCfB2XmNYIYd0o=;
 h=From:To:Subject:Date:MIME-Version;
 b=gcye6vmYghNO1j/78hg0vozSrkdfU0BuGkdmMW8IbQrp/ff4zWCxadkBCeH8HDsMR
 0cJCPZ/3VuaUuQS9kUEbgj06EKkoFXYb+yeb6RVXsWH2UYEbWV0nUTHfdQt71iQETM
 HZJnTvHgvDFcY73l9fa5sMWsJqYgmC7ouyqI4YgGAjGue23Ax2JJ9HQW1R5mH40ZNS
 q+Bg4y89ymAFAO7vvqNTuNMO1kKasbKb6ZzQ/OyiHthPjFoH75e2/pEKkLvijj5ZL3
 3gDi9pkBzqf786kSvLeGWkV0zxKjfRG7xykqY7fwqgDi6KKTMUzxlIZigNYQK5Pb7v
 YWFEm+jllj/6g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 21 Dec 2026 18:04:55 +0100
Message-ID: <20261221170455.2093521-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN7DK9hDK0ODZnhLZ6PRzr7mLdT3L7zsrEqcoHckph8xjueWShGkMn1ywLY6xWuOtso7AMz9OL1EkC56JHr/QRwOdgQF2OOK8dQjGkUTGnFNZ0QVZCoY
 P1KGpkBlWZGym0IupZfSy3c849oDlEgNOubBEKGv9EmYDDh0Kb7qGWYa8kiUSA02BcVj2m8OmiidOS/Ftl4tLdvS9UurpPJ2mCkQ73slB286pMXYP2v8U3Gi
 R3CXKZJEAH25xCqXZUVQip281a5jgDwQ4QDg0UuOc8c=
Subject: [Buildroot] [PATCH] package/util-linux: bump to version 2.42.4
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Besides the 2.42 feature release, the 2.42.x stable releases harden
the mount(8) and libmount code against symlink and TOCTOU attacks and
complete the fix for CVE-2026-78408 in nsenter(1).

Release notes:
https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.42/v2.42-ReleaseNotes
https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.42/v2.42.4-ReleaseNotes

Drop all the patches, they are part of this release, and with them
the AUTORECONF that 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
needed.

The new getino and copyfilerange programs are built as part of the
basic set when the toolchain provides the needed syscalls.

The license files didn't change.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...api-utils.h-fix-LSMT_ROOT-definition.patch |  44 -------
 ...optionally-add-libpthread-to-uuid.pc.patch |  42 -------
 ...sing-fileutils.h-include-to-hook_idm.patch |  37 ------
 ...x-RESOLVE_NO_SYMLINKS-fallback-value.patch |  70 -----------
 ..._LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch | 113 ------------------
 ...api-utils.h-fix-LSMT_ROOT-definition.patch |  44 -------
 ...optionally-add-libpthread-to-uuid.pc.patch |  42 -------
 ...sing-fileutils.h-include-to-hook_idm.patch |  37 ------
 ...x-RESOLVE_NO_SYMLINKS-fallback-value.patch |  70 -----------
 ..._LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch | 113 ------------------
 .../util-linux-libs/util-linux-libs.mk        |   3 -
 package/util-linux/util-linux.hash            |   4 +-
 package/util-linux/util-linux.mk              |   7 +-
 13 files changed, 4 insertions(+), 622 deletions(-)
 delete mode 100644 package/util-linux/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
 delete mode 100644 package/util-linux/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
 delete mode 100644 package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
 delete mode 100644 package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
 delete mode 100644 package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
 delete mode 100644 package/util-linux/util-linux-libs/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
 delete mode 100644 package/util-linux/util-linux-libs/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
 delete mode 100644 package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
 delete mode 100644 package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
 delete mode 100644 package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch

diff --git a/package/util-linux/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch b/package/util-linux/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
deleted file mode 100644
index d98c225500..0000000000
--- a/package/util-linux/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 72ff3b8998a675900fcb7c18c0e03f1552b13a8b Mon Sep 17 00:00:00 2001
-From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
-Date: Tue, 14 Apr 2026 11:04:08 +0530
-Subject: [PATCH] include/mount-api-utils.h: fix LSMT_ROOT definition
-
-Commit
-ded434a63f3eee7fd7805b18d6c9bb912016c3c8 ("include/mount-api-utils:
-add statmount and listmount") introduce a fallback definition for the
-LSMT_ROOT defined, but a small typo makes this fallback definition
-ineffective:
-
- #ifdef LSMT_ROOT
- # define LSMT_ROOT ...
- #endif
-
-Should obviously have been:
-
- #ifndef LSMT_ROOT
- # define LSMT_ROOT ...
- #endif
-
-Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
-Upstream: https://lore.kernel.org/util-linux/20260530094932.2351791-1-thomas.petazzoni@bootlin.com/T/#u
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- include/mount-api-utils.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/mount-api-utils.h b/include/mount-api-utils.h
-index a916f99..87e173e 100644
---- a/include/mount-api-utils.h
-+++ b/include/mount-api-utils.h
-@@ -339,7 +339,7 @@ struct ul_statmount {
- /*
-  * Special @mnt_id values that can be passed to listmount
-  */
--#ifdef LSMT_ROOT
-+#ifndef LSMT_ROOT
- # define LSMT_ROOT              0xffffffffffffffff    /* root mount */
- #endif
- 
--- 
-2.53.0
-
diff --git a/package/util-linux/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch b/package/util-linux/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
deleted file mode 100644
index ef59e458e1..0000000000
--- a/package/util-linux/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From a06adacd1009174b7ca35f529a2db165f6c1f3aa Mon Sep 17 00:00:00 2001
-From: Bernd Kuhls <bernd@kuhls.net>
-Date: Fri, 16 Jan 2026 23:33:34 +0100
-Subject: [PATCH] autotools: optionally add libpthread to uuid.pc
-
-Fixes https://github.com/util-linux/util-linux/issues/3210#issuecomment-3477915953
-
-Upstream: https://github.com/util-linux/util-linux/commit/d88a62e4cd385e07b3cb8fb309bbb03981ea2970
-
-[Bernd: backported to 2.41.3]
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- Makefile.am        | 1 +
- libuuid/uuid.pc.in | 2 +-
- 2 files changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/Makefile.am b/Makefile.am
-index 01e99701d..cd1d157ce 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -189,6 +189,7 @@ edit_cmd = sed \
- 	 -e 's|@usrbin_execdir[@]|$(usrbin_execdir)|g' \
- 	 -e 's|@usrsbin_execdir[@]|$(usrsbin_execdir)|g' \
- 	 -e 's|@SOCKET_LIBS[@]|$(SOCKET_LIBS)|g' \
-+	 -e 's|@PTHREAD_LIBS[@]|$(PTHREAD_LIBS)|g' \
- 	 -e 's|@VERSION[@]|$(VERSION)|g' \
- 	 -e 's|@ADJTIME_PATH[@]|$(ADJTIME_PATH)|g' \
- 	 -e 's|@LIBUUID_VERSION[@]|$(LIBUUID_VERSION)|g' \
-diff --git a/libuuid/uuid.pc.in b/libuuid/uuid.pc.in
-index 51929fe80..a40dc6644 100644
---- a/libuuid/uuid.pc.in
-+++ b/libuuid/uuid.pc.in
-@@ -7,5 +7,5 @@ Name: uuid
- Description: Universally unique id library
- Version: @LIBUUID_VERSION@
- Cflags: -I${includedir}/uuid
--Libs.private: @SOCKET_LIBS@ -lpthread
-+Libs.private: @SOCKET_LIBS@ @PTHREAD_LIBS@
- Libs: -L${libdir} -luuid
--- 
-2.47.3
-
diff --git a/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch b/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
deleted file mode 100644
index 4ef7daa6d1..0000000000
--- a/package/util-linux/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 79c2881c27a0b40889cd5433d9f125689826d1d2 Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Wed, 2 Sep 2026 13:32:27 +0200
-Subject: [PATCH] libmount: add missing fileutils.h include to hook_idmap.c
-
-The hook_idmap.c uses RESOLVE_NO_SYMLINKS (added by commit fb8e26535)
-but does not include fileutils.h, which provides the fallback #define
-for this constant.
-
-On Fedora (glibc 2.40+), this is masked because glibc's
-<bits/fcntl-linux.h> transitively includes <linux/openat2.h>, which
-defines RESOLVE_NO_SYMLINKS. On Ubuntu (and other distros with older
-glibc), <fcntl.h> does not pull in openat2.h, so the build fails:
-
-  hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' undeclared
-
-Fixes: fb8e26535 ("libmount: pin source path with openat2() for restricted users")
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit 7e2e010874b10b3aabdc3c4c844c9ffc46a4a374)
-Upstream: https://github.com/util-linux/util-linux/commit/79c2881c27a0b40889cd5433d9f125689826d1d2
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- libmount/src/hook_idmap.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
-index 97d8e0d1ec2..d4d7fbacc82 100644
---- a/libmount/src/hook_idmap.c
-+++ b/libmount/src/hook_idmap.c
-@@ -23,6 +23,7 @@
- 
- #include "strutils.h"
- #include "all-io.h"
-+#include "fileutils.h"
- #include "namespace.h"
- 
- #include "mountP.h"
diff --git a/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch b/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
deleted file mode 100644
index a09457818b..0000000000
--- a/package/util-linux/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From ba905a1874959c70fd706aa7d49df61076864e0a Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Tue, 8 Sep 2026 10:26:38 +0200
-Subject: [PATCH] lib/fileutils: fix RESOLVE_NO_SYMLINKS fallback value
-
-The fallback #define used 0x02, but that is RESOLVE_NO_MAGICLINKS.
-The correct value, as used by the kernel and glibc, is 0x04.
-
-The fallback is not dead code: no libmount source includes
-<linux/openat2.h>, and glibc provides the RESOLVE_* macros only via
-<bits/openat2.h>, which is a recent addition. On older glibc libmount
-then asks openat2() to block magic-links instead of symlinks. The
-syscall succeeds and follows the symlink, so the protection in
-mnt_context_open_tree(), hook_mount.c and hook_idmap.c is silently
-ineffective.
-
-Move the <linux/openat2.h> include from lib/fileutils.c to
-include/fileutils.h so all users get the kernel values, and correct
-the fallback.
-
-Fixes: b9e07ce6f ("lib/fileutils: add ul_openat_resolve() openat2 wrapper")
-Addresses: https://github.com/util-linux/util-linux/issues/4606
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit 20361d66df4d3f32d5e137fe61a55cdf156c91f0)
-Upstream: https://github.com/util-linux/util-linux/commit/ba905a1874959c70fd706aa7d49df61076864e0a
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- include/fileutils.h | 6 +++++-
- lib/fileutils.c     | 4 ----
- 2 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/include/fileutils.h b/include/fileutils.h
-index 09395620aa6..0b36104bed8 100644
---- a/include/fileutils.h
-+++ b/include/fileutils.h
-@@ -11,6 +11,10 @@
- #include <dirent.h>
- #include <sys/stat.h>
- 
-+#ifdef HAVE_LINUX_OPENAT2_H
-+# include <linux/openat2.h>
-+#endif
-+
- #include "c.h"
- 
- extern int mkstemp_cloexec(char *template);
-@@ -66,7 +70,7 @@ extern int ul_openat_resolve(int dirfd, const char *path, int flags,
- 			     mode_t mode, unsigned long long resolve);
- 
- #ifndef RESOLVE_NO_SYMLINKS
--# define RESOLVE_NO_SYMLINKS	0x02
-+# define RESOLVE_NO_SYMLINKS	0x04
- #endif
- #ifndef RESOLVE_BENEATH
- # define RESOLVE_BENEATH	0x08
-diff --git a/lib/fileutils.c b/lib/fileutils.c
-index 1142febb016..8ca2c0aaeb1 100644
---- a/lib/fileutils.c
-+++ b/lib/fileutils.c
-@@ -16,10 +16,6 @@
- #include <fcntl.h>
- #include <errno.h>
- 
--#ifdef HAVE_LINUX_OPENAT2_H
--# include <linux/openat2.h>
--#endif
--
- #include "c.h"
- #include "all-io.h"
- #include "fileutils.h"
diff --git a/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch b/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
deleted file mode 100644
index 01857e7f9e..0000000000
--- a/package/util-linux/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From 233cf7321e9d0fd2cea901d0a97e565c725640ad Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Thu, 3 Sep 2026 10:01:29 +0200
-Subject: [PATCH] libmount: use USE_LIBMOUNT_MOUNTFD_SUPPORT for idmap hook
-
-The idmap hookset was originally guarded by HAVE_MOUNTFD_API (kernel
-headers have the new mount syscalls) rather than
-USE_LIBMOUNT_MOUNTFD_SUPPORT (libmount is built with mountfd support).
-
-This was intentional (commit 9040c0900, 2022) -- the idea was to keep
-idmap working even with --disable-libmount-mountfd-support by calling
-the raw open_tree() syscall directly, while using an inner #ifdef
-USE_LIBMOUNT_MOUNTFD_SUPPORT to optionally reuse the sysapi fd_tree.
-
-This fine-grained approach broke when the CVE-2026-78410 fix replaced
-the raw open_tree() call with mnt_open_tree(), which is only available
-under USE_LIBMOUNT_MOUNTFD_SUPPORT. The build fails with
---disable-libmount-mountfd-support because mnt_open_tree() is
-undeclared.
-
-Rather than maintaining two code paths for a feature that fundamentally
-depends on the new mount API, gate the entire idmap hookset on
-USE_LIBMOUNT_MOUNTFD_SUPPORT -- consistent with how hookset_mount is
-guarded. Remove the now-redundant inner #ifdef.
-
-Also add a note to mount.8 that X-mount.idmap requires the new
-fd-based mount API.
-
-Addresses: https://github.com/util-linux/util-linux/issues/4598
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit e06799ac325a881a297d2ffd6fe568cacdcd00ab)
-Upstream: https://github.com/util-linux/util-linux/commit/233cf7321e9d0fd2cea901d0a97e565c725640ad
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- libmount/src/hook_idmap.c | 6 ++----
- libmount/src/hooks.c      | 2 +-
- libmount/src/version.c    | 2 +-
- sys-utils/mount.8.adoc    | 1 +
- 4 files changed, 5 insertions(+), 6 deletions(-)
-
-diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
-index d4d7fbacc82..94c0250978a 100644
---- a/libmount/src/hook_idmap.c
-+++ b/libmount/src/hook_idmap.c
-@@ -32,7 +32,7 @@
- # include <linux/nsfs.h>
- #endif
- 
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 
- typedef enum idmap_type_t {
- 	ID_TYPE_UID,	/* uidmap entry */
-@@ -317,7 +317,6 @@ static int hook_mount_post(
- 	 * Once a mount has been attached to the filesystem it can't be
- 	 * idmapped anymore. So create a new detached mount.
- 	 */
--#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	{
- 		struct libmnt_sysapi *api = mnt_context_get_sysapi(cxt);
- 
-@@ -327,7 +326,6 @@ static int hook_mount_post(
- 			DBG(HOOK, ul_debugobj(hs, " reuse tree FD"));
- 		}
- 	}
--#endif
- 	if (fd_tree < 0)
- 		fd_tree = mnt_open_tree(AT_FDCWD, target,
- 			    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC |
-@@ -544,4 +542,4 @@ const struct libmnt_hookset hookset_idmap =
- 	.deinit = hookset_deinit
- };
- 
--#endif /* HAVE_MOUNTFD_API && HAVE_LINUX_MOUNT_H */
-+#endif /* USE_LIBMOUNT_MOUNTFD_SUPPORT */
-diff --git a/libmount/src/hooks.c b/libmount/src/hooks.c
-index 23eca4efdc4..5ae91edd7aa 100644
---- a/libmount/src/hooks.c
-+++ b/libmount/src/hooks.c
-@@ -45,7 +45,7 @@ static const struct libmnt_hookset *const hooksets[] =
- 	&hookset_mount,
- #endif
- 	&hookset_mount_legacy,
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	&hookset_idmap,
- #endif
- 	&hookset_owner
-diff --git a/libmount/src/version.c b/libmount/src/version.c
-index 3b61618b553..5c70ebf8a9f 100644
---- a/libmount/src/version.c
-+++ b/libmount/src/version.c
-@@ -37,7 +37,7 @@ static const char *lib_features[] = {
- #ifdef USE_LIBMOUNT_SUPPORT_NAMESPACES
- 	"namespaces",
- #endif
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	"idmapping",
- #endif
- #ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
-diff --git a/sys-utils/mount.8.adoc b/sys-utils/mount.8.adoc
-index add2914ae0f..4bc1bb0f9b9 100644
---- a/sys-utils/mount.8.adoc
-+++ b/sys-utils/mount.8.adoc
-@@ -790,6 +790,7 @@ Set _mountpoint_'s mode after mounting.
- 
- *X-mount.idmap*=__id-type__:__id-mount__:__id-host__:__id-range__ [__id-type__:__id-mount__:__id-host__:__id-range__], *X-mount.idmap*=__file__::
- Use this option to create an idmapped mount.
-+This feature requires the new file-descriptor-based mount API (available since Linux 5.2).
- An idmapped mount allows to change ownership of all files located under a mount according to the ID-mapping associated with a user namespace.
- The ownership change is tied to the lifetime and localized to the relevant mount.
- The relevant ID-mapping can be specified in two ways:
diff --git a/package/util-linux/util-linux-libs/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch b/package/util-linux/util-linux-libs/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
deleted file mode 100644
index d98c225500..0000000000
--- a/package/util-linux/util-linux-libs/0001-include-mount-api-utils.h-fix-LSMT_ROOT-definition.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 72ff3b8998a675900fcb7c18c0e03f1552b13a8b Mon Sep 17 00:00:00 2001
-From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
-Date: Tue, 14 Apr 2026 11:04:08 +0530
-Subject: [PATCH] include/mount-api-utils.h: fix LSMT_ROOT definition
-
-Commit
-ded434a63f3eee7fd7805b18d6c9bb912016c3c8 ("include/mount-api-utils:
-add statmount and listmount") introduce a fallback definition for the
-LSMT_ROOT defined, but a small typo makes this fallback definition
-ineffective:
-
- #ifdef LSMT_ROOT
- # define LSMT_ROOT ...
- #endif
-
-Should obviously have been:
-
- #ifndef LSMT_ROOT
- # define LSMT_ROOT ...
- #endif
-
-Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
-Upstream: https://lore.kernel.org/util-linux/20260530094932.2351791-1-thomas.petazzoni@bootlin.com/T/#u
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- include/mount-api-utils.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/mount-api-utils.h b/include/mount-api-utils.h
-index a916f99..87e173e 100644
---- a/include/mount-api-utils.h
-+++ b/include/mount-api-utils.h
-@@ -339,7 +339,7 @@ struct ul_statmount {
- /*
-  * Special @mnt_id values that can be passed to listmount
-  */
--#ifdef LSMT_ROOT
-+#ifndef LSMT_ROOT
- # define LSMT_ROOT              0xffffffffffffffff    /* root mount */
- #endif
- 
--- 
-2.53.0
-
diff --git a/package/util-linux/util-linux-libs/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch b/package/util-linux/util-linux-libs/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
deleted file mode 100644
index ef59e458e1..0000000000
--- a/package/util-linux/util-linux-libs/0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From a06adacd1009174b7ca35f529a2db165f6c1f3aa Mon Sep 17 00:00:00 2001
-From: Bernd Kuhls <bernd@kuhls.net>
-Date: Fri, 16 Jan 2026 23:33:34 +0100
-Subject: [PATCH] autotools: optionally add libpthread to uuid.pc
-
-Fixes https://github.com/util-linux/util-linux/issues/3210#issuecomment-3477915953
-
-Upstream: https://github.com/util-linux/util-linux/commit/d88a62e4cd385e07b3cb8fb309bbb03981ea2970
-
-[Bernd: backported to 2.41.3]
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- Makefile.am        | 1 +
- libuuid/uuid.pc.in | 2 +-
- 2 files changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/Makefile.am b/Makefile.am
-index 01e99701d..cd1d157ce 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -189,6 +189,7 @@ edit_cmd = sed \
- 	 -e 's|@usrbin_execdir[@]|$(usrbin_execdir)|g' \
- 	 -e 's|@usrsbin_execdir[@]|$(usrsbin_execdir)|g' \
- 	 -e 's|@SOCKET_LIBS[@]|$(SOCKET_LIBS)|g' \
-+	 -e 's|@PTHREAD_LIBS[@]|$(PTHREAD_LIBS)|g' \
- 	 -e 's|@VERSION[@]|$(VERSION)|g' \
- 	 -e 's|@ADJTIME_PATH[@]|$(ADJTIME_PATH)|g' \
- 	 -e 's|@LIBUUID_VERSION[@]|$(LIBUUID_VERSION)|g' \
-diff --git a/libuuid/uuid.pc.in b/libuuid/uuid.pc.in
-index 51929fe80..a40dc6644 100644
---- a/libuuid/uuid.pc.in
-+++ b/libuuid/uuid.pc.in
-@@ -7,5 +7,5 @@ Name: uuid
- Description: Universally unique id library
- Version: @LIBUUID_VERSION@
- Cflags: -I${includedir}/uuid
--Libs.private: @SOCKET_LIBS@ -lpthread
-+Libs.private: @SOCKET_LIBS@ @PTHREAD_LIBS@
- Libs: -L${libdir} -luuid
--- 
-2.47.3
-
diff --git a/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch b/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
deleted file mode 100644
index 4ef7daa6d1..0000000000
--- a/package/util-linux/util-linux-libs/0003-libmount-add-missing-fileutils.h-include-to-hook_idm.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 79c2881c27a0b40889cd5433d9f125689826d1d2 Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Wed, 2 Sep 2026 13:32:27 +0200
-Subject: [PATCH] libmount: add missing fileutils.h include to hook_idmap.c
-
-The hook_idmap.c uses RESOLVE_NO_SYMLINKS (added by commit fb8e26535)
-but does not include fileutils.h, which provides the fallback #define
-for this constant.
-
-On Fedora (glibc 2.40+), this is masked because glibc's
-<bits/fcntl-linux.h> transitively includes <linux/openat2.h>, which
-defines RESOLVE_NO_SYMLINKS. On Ubuntu (and other distros with older
-glibc), <fcntl.h> does not pull in openat2.h, so the build fails:
-
-  hook_idmap.c:335:33: error: 'RESOLVE_NO_SYMLINKS' undeclared
-
-Fixes: fb8e26535 ("libmount: pin source path with openat2() for restricted users")
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit 7e2e010874b10b3aabdc3c4c844c9ffc46a4a374)
-Upstream: https://github.com/util-linux/util-linux/commit/79c2881c27a0b40889cd5433d9f125689826d1d2
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- libmount/src/hook_idmap.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
-index 97d8e0d1ec2..d4d7fbacc82 100644
---- a/libmount/src/hook_idmap.c
-+++ b/libmount/src/hook_idmap.c
-@@ -23,6 +23,7 @@
- 
- #include "strutils.h"
- #include "all-io.h"
-+#include "fileutils.h"
- #include "namespace.h"
- 
- #include "mountP.h"
diff --git a/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch b/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
deleted file mode 100644
index a09457818b..0000000000
--- a/package/util-linux/util-linux-libs/0004-lib-fileutils-fix-RESOLVE_NO_SYMLINKS-fallback-value.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From ba905a1874959c70fd706aa7d49df61076864e0a Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Tue, 8 Sep 2026 10:26:38 +0200
-Subject: [PATCH] lib/fileutils: fix RESOLVE_NO_SYMLINKS fallback value
-
-The fallback #define used 0x02, but that is RESOLVE_NO_MAGICLINKS.
-The correct value, as used by the kernel and glibc, is 0x04.
-
-The fallback is not dead code: no libmount source includes
-<linux/openat2.h>, and glibc provides the RESOLVE_* macros only via
-<bits/openat2.h>, which is a recent addition. On older glibc libmount
-then asks openat2() to block magic-links instead of symlinks. The
-syscall succeeds and follows the symlink, so the protection in
-mnt_context_open_tree(), hook_mount.c and hook_idmap.c is silently
-ineffective.
-
-Move the <linux/openat2.h> include from lib/fileutils.c to
-include/fileutils.h so all users get the kernel values, and correct
-the fallback.
-
-Fixes: b9e07ce6f ("lib/fileutils: add ul_openat_resolve() openat2 wrapper")
-Addresses: https://github.com/util-linux/util-linux/issues/4606
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit 20361d66df4d3f32d5e137fe61a55cdf156c91f0)
-Upstream: https://github.com/util-linux/util-linux/commit/ba905a1874959c70fd706aa7d49df61076864e0a
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- include/fileutils.h | 6 +++++-
- lib/fileutils.c     | 4 ----
- 2 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/include/fileutils.h b/include/fileutils.h
-index 09395620aa6..0b36104bed8 100644
---- a/include/fileutils.h
-+++ b/include/fileutils.h
-@@ -11,6 +11,10 @@
- #include <dirent.h>
- #include <sys/stat.h>
- 
-+#ifdef HAVE_LINUX_OPENAT2_H
-+# include <linux/openat2.h>
-+#endif
-+
- #include "c.h"
- 
- extern int mkstemp_cloexec(char *template);
-@@ -66,7 +70,7 @@ extern int ul_openat_resolve(int dirfd, const char *path, int flags,
- 			     mode_t mode, unsigned long long resolve);
- 
- #ifndef RESOLVE_NO_SYMLINKS
--# define RESOLVE_NO_SYMLINKS	0x02
-+# define RESOLVE_NO_SYMLINKS	0x04
- #endif
- #ifndef RESOLVE_BENEATH
- # define RESOLVE_BENEATH	0x08
-diff --git a/lib/fileutils.c b/lib/fileutils.c
-index 1142febb016..8ca2c0aaeb1 100644
---- a/lib/fileutils.c
-+++ b/lib/fileutils.c
-@@ -16,10 +16,6 @@
- #include <fcntl.h>
- #include <errno.h>
- 
--#ifdef HAVE_LINUX_OPENAT2_H
--# include <linux/openat2.h>
--#endif
--
- #include "c.h"
- #include "all-io.h"
- #include "fileutils.h"
diff --git a/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch b/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
deleted file mode 100644
index 01857e7f9e..0000000000
--- a/package/util-linux/util-linux-libs/0005-libmount-use-USE_LIBMOUNT_MOUNTFD_SUPPORT-for-idmap-.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From 233cf7321e9d0fd2cea901d0a97e565c725640ad Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Thu, 3 Sep 2026 10:01:29 +0200
-Subject: [PATCH] libmount: use USE_LIBMOUNT_MOUNTFD_SUPPORT for idmap hook
-
-The idmap hookset was originally guarded by HAVE_MOUNTFD_API (kernel
-headers have the new mount syscalls) rather than
-USE_LIBMOUNT_MOUNTFD_SUPPORT (libmount is built with mountfd support).
-
-This was intentional (commit 9040c0900, 2022) -- the idea was to keep
-idmap working even with --disable-libmount-mountfd-support by calling
-the raw open_tree() syscall directly, while using an inner #ifdef
-USE_LIBMOUNT_MOUNTFD_SUPPORT to optionally reuse the sysapi fd_tree.
-
-This fine-grained approach broke when the CVE-2026-78410 fix replaced
-the raw open_tree() call with mnt_open_tree(), which is only available
-under USE_LIBMOUNT_MOUNTFD_SUPPORT. The build fails with
---disable-libmount-mountfd-support because mnt_open_tree() is
-undeclared.
-
-Rather than maintaining two code paths for a feature that fundamentally
-depends on the new mount API, gate the entire idmap hookset on
-USE_LIBMOUNT_MOUNTFD_SUPPORT -- consistent with how hookset_mount is
-guarded. Remove the now-redundant inner #ifdef.
-
-Also add a note to mount.8 that X-mount.idmap requires the new
-fd-based mount API.
-
-Addresses: https://github.com/util-linux/util-linux/issues/4598
-Signed-off-by: Karel Zak <kzak@redhat.com>
-(cherry picked from commit e06799ac325a881a297d2ffd6fe568cacdcd00ab)
-Upstream: https://github.com/util-linux/util-linux/commit/233cf7321e9d0fd2cea901d0a97e565c725640ad
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- libmount/src/hook_idmap.c | 6 ++----
- libmount/src/hooks.c      | 2 +-
- libmount/src/version.c    | 2 +-
- sys-utils/mount.8.adoc    | 1 +
- 4 files changed, 5 insertions(+), 6 deletions(-)
-
-diff --git a/libmount/src/hook_idmap.c b/libmount/src/hook_idmap.c
-index d4d7fbacc82..94c0250978a 100644
---- a/libmount/src/hook_idmap.c
-+++ b/libmount/src/hook_idmap.c
-@@ -32,7 +32,7 @@
- # include <linux/nsfs.h>
- #endif
- 
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 
- typedef enum idmap_type_t {
- 	ID_TYPE_UID,	/* uidmap entry */
-@@ -317,7 +317,6 @@ static int hook_mount_post(
- 	 * Once a mount has been attached to the filesystem it can't be
- 	 * idmapped anymore. So create a new detached mount.
- 	 */
--#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	{
- 		struct libmnt_sysapi *api = mnt_context_get_sysapi(cxt);
- 
-@@ -327,7 +326,6 @@ static int hook_mount_post(
- 			DBG(HOOK, ul_debugobj(hs, " reuse tree FD"));
- 		}
- 	}
--#endif
- 	if (fd_tree < 0)
- 		fd_tree = mnt_open_tree(AT_FDCWD, target,
- 			    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC |
-@@ -544,4 +542,4 @@ const struct libmnt_hookset hookset_idmap =
- 	.deinit = hookset_deinit
- };
- 
--#endif /* HAVE_MOUNTFD_API && HAVE_LINUX_MOUNT_H */
-+#endif /* USE_LIBMOUNT_MOUNTFD_SUPPORT */
-diff --git a/libmount/src/hooks.c b/libmount/src/hooks.c
-index 23eca4efdc4..5ae91edd7aa 100644
---- a/libmount/src/hooks.c
-+++ b/libmount/src/hooks.c
-@@ -45,7 +45,7 @@ static const struct libmnt_hookset *const hooksets[] =
- 	&hookset_mount,
- #endif
- 	&hookset_mount_legacy,
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	&hookset_idmap,
- #endif
- 	&hookset_owner
-diff --git a/libmount/src/version.c b/libmount/src/version.c
-index 3b61618b553..5c70ebf8a9f 100644
---- a/libmount/src/version.c
-+++ b/libmount/src/version.c
-@@ -37,7 +37,7 @@ static const char *lib_features[] = {
- #ifdef USE_LIBMOUNT_SUPPORT_NAMESPACES
- 	"namespaces",
- #endif
--#if defined(HAVE_MOUNTFD_API) && defined(HAVE_LINUX_MOUNT_H)
-+#ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
- 	"idmapping",
- #endif
- #ifdef USE_LIBMOUNT_MOUNTFD_SUPPORT
-diff --git a/sys-utils/mount.8.adoc b/sys-utils/mount.8.adoc
-index add2914ae0f..4bc1bb0f9b9 100644
---- a/sys-utils/mount.8.adoc
-+++ b/sys-utils/mount.8.adoc
-@@ -790,6 +790,7 @@ Set _mountpoint_'s mode after mounting.
- 
- *X-mount.idmap*=__id-type__:__id-mount__:__id-host__:__id-range__ [__id-type__:__id-mount__:__id-host__:__id-range__], *X-mount.idmap*=__file__::
- Use this option to create an idmapped mount.
-+This feature requires the new file-descriptor-based mount API (available since Linux 5.2).
- An idmapped mount allows to change ownership of all files located under a mount according to the ID-mapping associated with a user namespace.
- The ownership change is tied to the lifetime and localized to the relevant mount.
- The relevant ID-mapping can be specified in two ways:
diff --git a/package/util-linux/util-linux-libs/util-linux-libs.mk b/package/util-linux/util-linux-libs/util-linux-libs.mk
index d434a8f461..f80ab6c803 100644
--- a/package/util-linux/util-linux-libs/util-linux-libs.mk
+++ b/package/util-linux/util-linux-libs/util-linux-libs.mk
@@ -21,9 +21,6 @@ UTIL_LINUX_LIBS_LICENSE_FILES = README.licensing \
 	Documentation/licenses/COPYING.BSD-3-Clause \
 	Documentation/licenses/COPYING.LGPL-2.1-or-later
 
-# 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
-UTIL_LINUX_LIBS_AUTORECONF = YES
-
 # This package is only used to build other packages that have a depdendency
 # on util-linux libraries which in turn may be dependencies for the full
 # util-linux build. The libraries that are actually used on target are built
diff --git a/package/util-linux/util-linux.hash b/package/util-linux/util-linux.hash
index 00290b4ad6..0ff2befd27 100644
--- a/package/util-linux/util-linux.hash
+++ b/package/util-linux/util-linux.hash
@@ -1,5 +1,5 @@
-# From https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.41/sha256sums.asc
-sha256  e596083744e746be7d2823b62b43f4418dd7bf56303b4dc09e6fe8112fe3d7ed  util-linux-2.41.6.tar.xz
+# From https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.42/sha256sums.asc
+sha256  fbd62a100ab7bb8746ba0661255c3c48185b1e9021507c624da01fbc696330ec  util-linux-2.42.4.tar.xz
 # License files, locally calculated
 sha256  4c2db318192bda62f3f8fcf71488bb5e602ae4385eba281d711b46cc13a40bb3  README.licensing
 sha256  527f738966ca396cd5a68c1509390de2a780c6b614d9ee57f7544a6161938ed1  Documentation/licenses/COPYING.BSD-2-Clause
diff --git a/package/util-linux/util-linux.mk b/package/util-linux/util-linux.mk
index 2992daa97d..6061ce800d 100644
--- a/package/util-linux/util-linux.mk
+++ b/package/util-linux/util-linux.mk
@@ -7,8 +7,8 @@
 # When making changes to this file, please check if
 # util-linux-libs/util-linux-libs.mk needs to be updated accordingly as well.
 
-UTIL_LINUX_VERSION_MAJOR = 2.41
-UTIL_LINUX_VERSION = $(UTIL_LINUX_VERSION_MAJOR).6
+UTIL_LINUX_VERSION_MAJOR = 2.42
+UTIL_LINUX_VERSION = $(UTIL_LINUX_VERSION_MAJOR).4
 UTIL_LINUX_SOURCE = util-linux-$(UTIL_LINUX_VERSION).tar.xz
 UTIL_LINUX_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/util-linux/v$(UTIL_LINUX_VERSION_MAJOR)
 
@@ -37,9 +37,6 @@ UTIL_LINUX_LICENSE_FILES = README.licensing \
 
 UTIL_LINUX_CPE_ID_VENDOR = kernel
 
-# 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
-UTIL_LINUX_AUTORECONF = YES
-
 UTIL_LINUX_INSTALL_STAGING = YES
 UTIL_LINUX_DEPENDENCIES = \
 	host-pkgconf \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
