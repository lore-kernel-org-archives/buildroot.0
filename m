Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEEE606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 17:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ccCeY/1D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8299740662;
	Mon, 30 Nov 2026 17:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PKu86UgLvgbR; Mon, 30 Nov 2026 17:14:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3950940619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058870;
	b=Ic/d5yteAaMz50ACf9EmXH/n1OECYM8zlur5ZLhnXNCI1p20v2WfC4nmarAGSROlrCv9
	 wE2pxWckqWJpzb5AuD8tZghUICDIFyZ+MQuUKPn9Na/uCJqHJ7wEsTiaFGxd8S8LnEdoL
	 vcqZ+G6ytlzSxnnH4PrL+uDT3SQaJZldTUPpNpFFjpNUwKst+pkX8aXGoUqepcKEXTIVO
	 zLAD/DHyFMq+2M4ig+sp7JXAC34PJjvCZNs4rD8BoRVqJxMLe7o2UWHYCVsIYHS9g36vN
	 +JEXnB3k3smIemWvqV1puOXKdb/K5FwqPwOp5MUVftbm29KVChBboQZvGMxYnozu/fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dHBWxYZdim8jB+iK6u83T5RVpYKrpXb7kRXFGhUsNEY=;
	b=YCLdchbwQ2dhI+9SS2tIfHp8jG9Hoq7OFfLq7a4rDYRVACuv0QgSXGX0bpA6pwm7pDkn
	 RS+gLr7Iw8zeirSGga6YStMLcom88F1pO5VNbreKhpq4R2Y/94QmcUzqokVdlYrc440qE
	 RlQq+BBu9Qa2G7LyIaG9q0Dd4tnpQlteRVVXy6i6Lxtbw7AWoJ2n74GhUoJRDFzfjMELS
	 We46vlnECPq4Wx35y4cvXH+PaIOeUI8TNqPrgyBrBWvf0tOscDJR6SF9s8L4TD3qV4KvU
	 xLbPCmyptn0yGgQV43BHY3e5mKou5jBiiAdu33NLI7Cji8bdOQxdhLuBc6HdrY9DFEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796058870;
	bh=dHBWxYZdim8jB+iK6u83T5RVpYKrpXb7kRXFGhUsNEY=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=ccCeY/1DI3vsngm4/jJrGIDWtfpZXbzS/HsJFA5Y7SNApsPul0Az3pNSsRULOIspw
	 6hWrc7VHQAhUI73nGKQeo7LCZxK54YIJT9eVjmgZCdn9JWMW8lwJGeCc4rcCslKrtL
	 TFhTQYeWqkkshOCQ5IwefnFXx/G3SxSzm0gBYodcHQhLSwlVB3CVz3xxTQ77E02Ow6
	 YDxqD1mDI9RF17+WPBlBQ96as7r8U7GG4bsVc0vtD+M/QRkRkoiacrliUajtw3DrfQ
	 y4HeWp1wS3oAv4o3F9qttGeh5kKnDyo9wpyBZhW+vaKj8iUXP3bmBzmbGhGI0bIfTt
	 FKZyQfzpp4VFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3950940619;
	Mon, 30 Nov 2026 17:14:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 54FCA49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 508E060770
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0QZRJPLkWcwp for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 17:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6513160754
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6513160754
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796058865; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:OMulacguqTMSTIYTvnwfiOR4hs3e
 kBZYdDRKQWQu2YTfhwBYfoIuPghGtos3SoIB0UxebIus5AoQHMy4sfgWrwvPM4w0WlAr1zM7hn7
 Mbw8dnPSMgNXzLJuLGEVk721P9DixhXTD3fTlgf6V1Hl4qS9+qJg5nuPA9W2Hu33bHo9Mk5mPlQ
 iBI7zLCdwi1e1LBBstcnDA6Wf/gdVWkOql85fQbaSd39iqHgsMHV8aeQFFfNs7eGKimHY0HkQAX
 uSKBdmCDJZwLnNWKNooj6ootxlNwIJDftLRQfftoNOpFkwSXG4aG2xIBpPAWiQhenh6+J0JQkXg
 KqplYZANqPuLag==;
Message-Instance: m=1; h=sha256: acRTh1leuczwjAy7qMJ/DzoTOdTIWix6L/8L+xBmilQ=:
 BJRA102F0OK/SfGa+jN9YrD2O0P9w/ai5rsO7t2FHiE=, sha512:
 ZT+YfowfUhsOkHC6qRytNs/uebvl4ocHFIFFJ3PkSNmj2uO+022ZelYTWt+MwhBumkwNnmC2di5To82bNOPSqA==:
 ppRCNsjw8Wg/bo3YVD0lRU6UPL6WxA4oOUNm4LMvebHAbbzhd2BCDa1M8KgZFZb3KHtgd+wEAjDZy8l8C391/w==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mo6qv-1yINzU3w7v-00a6Wb; Mon, 30
 Nov 2026 18:14:20 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Mon, 30 Nov 2026 18:14:06 +0100
Message-ID: <20261130171408.3637890-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:OQ0cz2/WAyp1RPYLPqbN9jf3NdLjA2kVkpQ9S32E9rET+/t6FHq
 4vdpofpgZzMcCtP0fsj+kO5VgTIIdEtuxwXxpdJ1e9rcw0jpbsI60YXFTmb7+Qn9et7vkeP
 3ITzlfYHROBZIcA8jwRPl7gKI6RR64FvXzIW8oUvBW098KZZ1wMiMAktUY+rdlE9+gboOsW
 j+wkB0m790uXMsS0dS2hQ==
UI-OutboundReport: notjunk:1;M01:P0:UKpcY8xMQYY=;YXjJTQ8PdEEIhMEHqKc45mB1YdH
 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
 14w=
Subject: [Buildroot] [PATCH v2 1/3] package/dracut: security bump to version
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

Add patches to fix use of DRACUT_INSTALL_PATH [5], so the target PATH
is correctly used to find executables to install.

[1] https://github.com/dracut-ng/dracut/releases/tag/113
[2] https://github.com/dracut-ng/dracut/pull/2619
[3] https://github.com/dracut-ng/dracut/commit/d076dfc495ef872e3fab866e82c80ee5eb1864ea
[4] https://github.com/dracut-ng/dracut/commit/922657c583f7909f1223cf69024d4c75cbd98946
[5] https://github.com/dracut-ng/dracut/pull/2745

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
While the release contains security fixes, it's questionable if the
relevant code could be reached with the existing cross-sysroot issues.

Changes v1 -> v2:
* remove cross-sysroot patches, left unfixed for now as discussed in
  review
* drop later Buildroot patches that required cross-sysroot to be fixed
* replace DRACUT_INSTALL_PATH patch with current PR state (two small
  patches)

v1: https://patchwork.buildroot.org/project/buildroot/patch/20261126192435.1826415-5-fiona.klute@gmx.de/

 .checkpackageignore                           |  1 -
 ...move-obsolete-type-P-fallback-in-fin.patch | 49 +++++++++++++++++++
 ...nor-DRACUT_INSTALL_PATH-in-find_bina.patch | 43 ++++++++++++++++
 package/dracut/dracut.hash                    |  2 +-
 package/dracut/dracut.mk                      |  4 +-
 package/dracut/dracut_wrapper.in              |  2 -
 package/dracut/merged-usr-module-setup.sh     | 26 ----------
 7 files changed, 94 insertions(+), 33 deletions(-)
 create mode 100644 package/dracut/0001-fix-functions-remove-obsolete-type-P-fallback-in-fin.patch
 create mode 100644 package/dracut/0002-fix-functions-honor-DRACUT_INSTALL_PATH-in-find_bina.patch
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
diff --git a/package/dracut/0001-fix-functions-remove-obsolete-type-P-fallback-in-fin.patch b/package/dracut/0001-fix-functions-remove-obsolete-type-P-fallback-in-fin.patch
new file mode 100644
index 0000000000..f2be79e037
--- /dev/null
+++ b/package/dracut/0001-fix-functions-remove-obsolete-type-P-fallback-in-fin.patch
@@ -0,0 +1,49 @@
+From 54dfe67941e47122642411eba3eb767b21bfb7f9 Mon Sep 17 00:00:00 2001
+From: Fiona Klute <fiona.klute@gmx.de>
+Date: Mon, 30 Nov 2026 17:18:34 +0100
+Subject: [PATCH] fix(functions): remove obsolete "type -P" fallback in
+ find_binary
+
+Searching PATH for binaries was initially implemented using "type -P", since
+commit 2606f985d6f38c464a8485421683571e2df266dd ("feat(dracut): drop
+DRACUT_PATH and rely on PATH") find_binary searches PATH directly, with an
+important fix done in d1c3b6ffed3a07e7048a2cd8c86fc553e5fcddf4
+("fix(functions): prevent find_binary from dropping last PATH
+element"). With that, falling back to "type -P" is unnecessary.
+
+The fallback searched for "${1##*/}" as opposed to ${1} to handle substitutions
+in command paths from in udev rules. However, `_inst_rules_programs` and its
+predecessor `inst_rules_programs` were supposed to skip program paths with
+substitutions since 76d5c79e9c559b12bae1825488e46f4961129e08
+("dracut-functions.sh: inst_rules_program() skip udev vars ${}"; the check
+wasn't quite correct and got fixed in commit
+34bd2be23f61d44c4d163ef3d23d3374e0607c0f). So searching for the basename has
+not been needed in a while.
+
+Remove the fallback and directly return 1 if the PATH search did not yield a
+result.
+
+Upstream: https://github.com/dracut-ng/dracut/pull/2745
+Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
+---
+ dracut-functions.sh | 4 +---
+ 1 file changed, 1 insertion(+), 3 deletions(-)
+
+diff --git a/dracut-functions.sh b/dracut-functions.sh
+index a61417cc..934c2a31 100755
+--- a/dracut-functions.sh
++++ b/dracut-functions.sh
+@@ -95,9 +95,7 @@ find_binary() {
+             return 0
+         fi
+     done <<< "${PATH}:"
+-
+-    [[ -n ${dracutsysrootdir-} ]] && return 1
+-    type -P "${1##*/}"
++    return 1
+ }
+ 
+ ldconfig_paths() {
+-- 
+2.55.0
+
diff --git a/package/dracut/0002-fix-functions-honor-DRACUT_INSTALL_PATH-in-find_bina.patch b/package/dracut/0002-fix-functions-honor-DRACUT_INSTALL_PATH-in-find_bina.patch
new file mode 100644
index 0000000000..311d49ab05
--- /dev/null
+++ b/package/dracut/0002-fix-functions-honor-DRACUT_INSTALL_PATH-in-find_bina.patch
@@ -0,0 +1,43 @@
+From 6569b68afc449e4af04b2157f5a5bc283521c66f Mon Sep 17 00:00:00 2001
+From: Fiona Klute <fiona.klute@gmx.de>
+Date: Wed, 19 Aug 2026 16:20:30 +0200
+Subject: [PATCH] fix(functions): honor DRACUT_INSTALL_PATH in find_binary
+
+find_binary is used to find binaries to install into the initramfs, so if
+DRACUT_INSTALL_PATH is set it needs to be used over PATH. Clarify the function
+description.
+
+Upstream: https://github.com/dracut-ng/dracut/pull/2745
+Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
+---
+ dracut-functions.sh | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/dracut-functions.sh b/dracut-functions.sh
+index 934c2a31..3c9acf29 100755
+--- a/dracut-functions.sh
++++ b/dracut-functions.sh
+@@ -58,8 +58,9 @@ is_elf() {
+     [[ $(head -c 4 "$1") == $'\x7fELF' ]]
+ }
+ 
+-# find a binary.  If we were not passed the full path directly,
+-# search in the usual places to find the binary.
++# Find a binary to be installed into the initrd. If we were not passed the full
++# path directly, search in the usual places to find the binary
++# (DRACUT_INSTALL_PATH if set, otherwise PATH).
+ find_binary() {
+     local _delim
+     local _path
+@@ -94,7 +95,7 @@ find_binary() {
+             printf "%s\n" "${_path}"
+             return 0
+         fi
+-    done <<< "${PATH}:"
++    done <<< "${DRACUT_INSTALL_PATH:-${PATH}}:"
+     return 1
+ }
+ 
+-- 
+2.55.0
+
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
