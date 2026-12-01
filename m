Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4482D606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p5YI0toM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12A1B4062B;
	Tue,  1 Dec 2026 16:15:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yVYTX8t-olIR; Tue,  1 Dec 2026 16:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F1629405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796141722;
	b=pcOkjwozs7xMHuRm4iRnj4fYsC8eEmFN/lYZSpAlKEa+cDrXFCDG3x5FsbquR9DEOu/m
	 tL8+EOmw8+LVrRTs8NwV53hBiyEmrQEzQPDPb4GYTchBBPp4n5N1Vf1KvHxX/h4IBxoZ8
	 SRyh8JNoS82hsRgHc4PqCcmGl70GpJrXR6RxYJNbymlCicEWI/kPv1AojGbiSLlCRVumK
	 WTOviR0UM04D/7hpqZQxMslMMuMcHTXxKt8y5ySw6eOoyvWFe2IazU3w3eqkApW+CtNcq
	 dahb1nH2ZpBYHuhgcWbemYtEx9sRC9pR92kkgLCtiPYLv6goOQyXlS0INnIOZc4Jbdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796141722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JjN+XBNYnPxf8rg93KRtrqoYiJtKaoEjWLastzfPlws=;
	b=GB1jSTEtBNTLmteSKifgPsArovojR41lVdGCYY1CaAazProAIjkP3QdNhVytO3k7wFUH
	 oKp+X2OdgI0dbm/DZ7s+53cfuMGi6i65NqFjsgrW6ei5eRCMnA6FHytwvBIvbmcx2OwOD
	 UcuIkRkYEAhK186RcXkEOyXjUUMhIiC05PWSRN1BJkbyVxZ5TgbHBSymTRKYQ2TzaXKRV
	 hOTaNBNAn6T8bOrpfejoxKE5DUUmiaZ3VPtJlXkbYvWLa7+845ltGIfzrzacE659AL3h8
	 nbPVJUtSCAQRW131L7a9jO45t00R4cUMsX/YNHjAZO5P2lm5R4gVUNKPOmlNoq6JB9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796141722;
	bh=JjN+XBNYnPxf8rg93KRtrqoYiJtKaoEjWLastzfPlws=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=p5YI0toMjJ5iklXj451JFoNpJlOWcJFwymLtTVGKgQ9OM9m6fYuIYQuzS9p365NLe
	 Oq5gLwu0RjOIOOJk5+R6cODiVk0LIFVUhS1JDVwYiMfz0sYgEsIW2oFtcZ6hCCLbFM
	 7tTztT0YSji/0RfWAwoVDfTVnyiNIDcYFW/g+1N/z3oxM/GurybCTYeeERCrmcCvr9
	 9M1HyUN6YB5qONl5Up9/XtBVDlvlrHYqdTxRdE/IeZ0Ib33u5n702U0Ih+DXVKpP6C
	 56VXPUGKcALHhhEme/aiLNu/diDLmeuragA05xV4aWP9cca45pBRAHlUKjsb44llXb
	 hBsabILSnlAzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1629405AB;
	Tue,  1 Dec 2026 16:15:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 53ABA2BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4426C405AB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Zv6WQOOiHKG for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 16:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7290404E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C7290404E7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:17 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796141715; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:N/wrt1ybZDmlAfHpm+Qp/662uzEz
 7wq5Aywnvxr+eVmtjNf32B8u4PP1gwbkJKLK5bJdn0/vPjmTHOen/JIS8gZ7R03sImavKtkqRlX
 OjIk6NQnVxsCPzZkV3W+GQlb6gIYoMINr2tUSOQ+JuKzGfGG73IWkrTuQ6nqtZlxqZhxcOcXwwU
 XLhbF4pgww77oZMxtapDedn3Y2ouWymBWUFKku0qyKybZpKw+tV+qEtct8PerYlp1vQ0ncMtTUa
 N/nfRcXJGJHyzsW0Gl1kW4S5CzNaZDMTgotg9hUFQ9Lfg+TNpstwNdeDe2Dg4yfUbS+g5XaQpCx
 i0Qiwzn5iH1JbA==;
Message-Instance: m=1; h=sha256: QnGaBPzM4xufvkncaTN1OXQmvGpMB9E/kEE9KT2EkU4=:
 EEVtOg3Nmj3fJqig/APsoUSQn13iOyyP4haRGRnwer4=, sha512:
 sTRuMWSnLg28hmFz9q5/9F0I/zgM2CVqedppF7R0QALHpXb5Hc7sHm+S8yTW+ZJHQj6cDTV9viyZ+Y3UqR8R/Q==:
 GvWHjwFnHyPtDzBNiLxK2ATEVl+P23POOP9rEh4pWZqES5ipAYmsj46N4snE+plvbwZKCGBkbARKi+PNM+9iMg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M8QWA-1xcoEH0t4y-00BFZX; Tue, 01
 Dec 2026 17:15:09 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 17:14:57 +0100
Message-ID: <20261201161501.2150863-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:6Hejd2ifbnA83070cxx1INRqpgY2VYmBWneQw2RTFXVGzJuqGXN
 13nM9JVifWEvyMSYk/QlADwWVQJZ9pHx7z90D75wOqSy89916snQubDK8NnD9VTfSgEC7Ac
 riH9qnBTVA9iidzkNLr0TB2wB9/QQ7u5JgS39tMkeG/1hVRreO9eCMMxqO8K6x317gNe49n
 ej4QH/zSKIl6yVjiAJ+7A==
UI-OutboundReport: notjunk:1;M01:P0:/JgiB+RJdpM=;3h6cUI9eHPBj70kpuJozkn1/jH4
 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
 n2zMloxUtHEU=
Subject: [Buildroot] [PATCH v3 1/4] package/dracut: security bump to version
 113
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

This release contains security fixes (mostly sanitizing, safely
loading, or otherwise validating various values), as well as fixes for
cross-building an initrd. Most helper tools are now installed to
bindir (for Buildroot: $(HOST_DIR)/bin), so host tools can be used
automatically. Busybox is now supported as an alternative to coreutils
and bash. Please see the upstream release notes for all changes [1].

Remove the merged-usr workaround, fixed upstream [2].

The dracutbasedir variable is automatically derived from the install
location now [3], and dracut-install is searched in PATH [4]. With
that overriding dracutbasedir and DRACUT_INSTALL is no longer
necessary.

[1] https://github.com/dracut-ng/dracut/releases/tag/113
[2] https://github.com/dracut-ng/dracut/pull/2619
[3] https://github.com/dracut-ng/dracut/commit/d076dfc495ef872e3fab866e82c80ee5eb1864ea
[4] https://github.com/dracut-ng/dracut/commit/922657c583f7909f1223cf69024d4c75cbd98946

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
While the release contains security fixes, it's questionable if the
relevant code could be reached with the existing cross-sysroot issues.

Changes v2 -> v3:
* split DRACUT_INSTALL_PATH fix to a separate patch

v2: https://patchwork.buildroot.org/project/buildroot/patch/20261130171408.3637890-1-fiona.klute@gmx.de/

Changes v1 -> v2:
* remove cross-sysroot patches, left unfixed for now as discussed in
  review
* drop later Buildroot patches that required cross-sysroot to be fixed
* replace DRACUT_INSTALL_PATH patch with current PR state (two small
  patches)

v1: https://patchwork.buildroot.org/project/buildroot/patch/20261126192435.1826415-5-fiona.klute@gmx.de/

 .checkpackageignore                       |  1 -
 package/dracut/dracut.hash                |  2 +-
 package/dracut/dracut.mk                  |  4 +---
 package/dracut/dracut_wrapper.in          |  2 --
 package/dracut/merged-usr-module-setup.sh | 26 -----------------------
 5 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 package/dracut/merged-usr-module-setup.sh

diff --git a/.checkpackageignore b/.checkpackageignore
index 6a64d06fc9..2920fee580 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -280,7 +280,6 @@ package/dmalloc/0004-Makefile-use-the-configure-detected-or-user-supplied.patch
 package/dmalloc/0005-configure-use-LD-instead-of-hard-coding-ld.patch lib_patch.Upstream
 package/docopt-cpp/0001-only-build-one-target-use-BUILD_SHARED_LIBS-where-appropriate.patch lib_patch.Upstream
 package/domoticz/S99domoticz Shellcheck
-package/dracut/merged-usr-module-setup.sh Shellcheck
 package/dropbear/S50dropbear Shellcheck lib_sysv.Indent lib_sysv.Variables
 package/dt/0001-adjust-os-symlink.patch lib_patch.Upstream
 package/dt/0002-dt-default-source-define.patch lib_patch.Upstream
diff --git a/package/dracut/dracut.hash b/package/dracut/dracut.hash
index 3615c2af14..667828317c 100644
--- a/package/dracut/dracut.hash
+++ b/package/dracut/dracut.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  839d21eb4bd27bb0ee40d74c9da46df088c2e1425fcd8c3ea62b7e3a3dd28a91  dracut-112.tar.gz
+sha256  a476ed20c8675ab6fd760a8210b2393afca0321d411747f3976f54fbb4b436b3  dracut-113.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/dracut/dracut.mk b/package/dracut/dracut.mk
index e056495480..fac29dead0 100644
--- a/package/dracut/dracut.mk
+++ b/package/dracut/dracut.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DRACUT_VERSION = 112
+DRACUT_VERSION = 113
 DRACUT_SITE = $(call github,dracut-ng,dracut,$(DRACUT_VERSION))
 DRACUT_LICENSE = GPL-2.0
 DRACUT_LICENSE_FILES = COPYING
@@ -36,8 +36,6 @@ HOST_DRACUT_POST_INSTALL_HOOKS += HOST_DRACUT_POST_INSTALL_WRAPPER_SCRIPT
 # "ld-musl-x.so" symlinks, respectively - else the init process cannot
 # start
 define HOST_DRACUT_POST_INSTALL_LIBC_LINKS_MODULE
-	$(INSTALL) -D -m 0755 package/dracut/merged-usr-module-setup.sh \
-		$(HOST_DIR)/lib/dracut/modules.d/0000-merged-usr/module-setup.sh
 	$(INSTALL) -D -m 0755 package/dracut/libc-links-module-setup.sh \
 		$(HOST_DIR)/lib/dracut/modules.d/05libc-links/module-setup.sh
 endef
diff --git a/package/dracut/dracut_wrapper.in b/package/dracut/dracut_wrapper.in
index 33012853d5..a2f88b0535 100644
--- a/package/dracut/dracut_wrapper.in
+++ b/package/dracut/dracut_wrapper.in
@@ -38,9 +38,7 @@ cat >"${DRACUT_LDD}" <<EOL
 EOL
 chmod +x "${DRACUT_LDD}"
 export DRACUT_LDD
-export DRACUT_INSTALL="${topdir}/lib/dracut/dracut-install"
 export DRACUT_LDCONFIG=/bin/true
-export dracutbasedir="${topdir}/lib/dracut"
 (exec "${topdir}/bin/dracut.real" "${@}")
 
 if [ -n "${DRACUT_LDD}" ]; then
diff --git a/package/dracut/merged-usr-module-setup.sh b/package/dracut/merged-usr-module-setup.sh
deleted file mode 100644
index 6dc0e7ca7b..0000000000
--- a/package/dracut/merged-usr-module-setup.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/bin/bash
-
-check() {
-    [ -L "${dracutsysrootdir?}/lib" ]
-}
-
-depends() {
-    return 0
-}
-
-install() {
-    # dracut pre-installs a set of files before calling any of
-    # the modules, and dracut also messes up host vs. target
-    # system, so on a non-merged-usr host, it will prepare a
-    # non-merged-usr initramfs, even though the current config
-    # is for a merged-usr system.
-    # So undo its borkage.
-    for dir in lib bin sbin; do
-        mkdir -p "${initdir?}/usr/${dir}"
-        if [ -d "${initdir?}/${dir}" ]; then
-            mv "${initdir?}/${dir}/"* "${initdir?}/usr/${dir}"
-            rm -rf "${initdir?}/${dir}"
-            ln -s "usr/${dir}" "${initdir?}/${dir}"
-        fi
-    done
-}
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
