Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACFE606A329
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WdaMZdpR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0339607ED;
	Tue,  1 Dec 2026 16:15:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6pGstGkHwX32; Tue,  1 Dec 2026 16:15:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA9EF60A62
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796141724;
	b=KKoOWjzYrKZEFRoyH1avldMJsH96bXc5B4lw407NfKozq5BSTdTTFMAzR3uzILYh60FQ
	 Ip/yp0pqSmOESlhsyd3p/xdvI6xlP6ZaJ8vpSN97RNxqhC7FPhR4vIkoUQFG01aP4R50/
	 9IMn7+E7iTylgzJCqA9Z2MfjFsUU5wEi6ce97SCOZ97T/hvuaHhiIobhU5S2lhIMDNpbb
	 T2BI+gmLaalASZQ98xqhPe4vqQuWpx+6SFCWdyRKTu6mr+pRtxnbUwKikfPZUGGq0j0OZ
	 1o1eP6shsFgPZPTNUxqJ4Bq7cHsPEbcFYtSWNQnsVooH9uZYXdi9fVo66gkOEy6/Hgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796141724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=5ekWqo7dNf170LvuiCj5EDGuwSzP4gWmrcIe7CLiM14=;
	b=R4x6yfYtiCB+XOJkDFYC03WtaL+ZT0pMacGwnt+JrPlsJj3TSQVwXqvNEw8RLuySSp5u
	 drvTEndLz8+JhY3kfs15SZjC7kx60JznAgslIZw9BQQBt9+iGIWEpAZOD9gRR1bPptBwj
	 THAeUlw6ZbTBZwOneHuzcyYJ6KGElo6lYxEyvod6LaCwBInlgi50DLbKT1A7jaAvbT3TV
	 WvB6X2AOlySGJyF4pNOFFJPF1NH2fmhQAuDYP83opbptEOxiOIW2eNJ05O438Q7hgRcuk
	 EEOB1d61D5bgCzOun7PPA5HaKFasKdAv5cZFIK8BgHsiaq3OdLF8kb89avbogS2u92A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796141724;
	bh=5ekWqo7dNf170LvuiCj5EDGuwSzP4gWmrcIe7CLiM14=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WdaMZdpREB7xpK+ypJU+F1ZtBfCM9SnYgM8p6AAR+JfOiCNAfyuU3iw0rLqtlx9hu
	 j1Hf4q+NOwyevHIAtQU65K76ww3dBFHrxLodj5nUXVjsaF5EHZjFqlvup8+S9U5Ajx
	 34Nb4WfZXUpkxT7oKJrY7XUGUDjnVQvyv1dkEEfrsJhHec+igtKPHWeIS0qsFLPrsA
	 sNsdKo8/arIyxZhhHQQl6yMdOHJApXR6FMUOh5jS2lUll9qET/Tzebun7eD/fMpXTN
	 R0yNtzbjX1FEXEPkWQdg/rp/JeKBulCRnLIzOOLWnPA9cKa6R6zdzvb/H1QlzWYbjS
	 LqrvOU0+WU4uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA9EF60A62;
	Tue,  1 Dec 2026 16:15:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 83D57A0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75FED4021D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G1ZHibMTtaMp for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 16:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9F2BE40211
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9F2BE40211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:19 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796141718; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:s8YWqxPaNBRPHK1O4Gh1Iiee1QCD
 Imdd9KAa0Je3yQyiwAt875Gd4uhUEpuVctMr4/gtlLsOUH3kn88nE5kM5uz6vaQkfAhXR7dn8xB
 Fvdg1Vlv6qpCY5OIIO3cnpCA3ZUNr/OpPO3s0TnG6R33BCkznNwghuIDyQ60pDk8rncsTxWfaqt
 anXCg+BXTypUHD0lrpZ3EOz57rJGA1SB9MmYJC/wFSJRFMXubec9L+a9Wqts+uGMRBfvWiP7BSj
 a9QXPX69hiinS9pmfrXvGsz4JnC930+DACQIf2fOSW25Omyg+Nr+sIEkS4/cGJbXYlnWuUn+dy6
 W75tMHeKCtlPHw==;
Message-Instance: m=1; h=sha256: VA3KC5rO4xlC0v1FcQyjsnqkjsS8FKDqEZ7aQobRvdM=:
 KZ63vvsedeTRRpqGGU40oAcEuFneNfHBLgUF4VxNWXM=, sha512:
 gxJpLsfw1DrpcPdUmprW3zD059NYU5Vo8wnPsclgFXei5IchE9iUzpcppD47L+vpK1Fs4yvg6SKr7JWL9tBTnQ==:
 qdSgJNgVHZMpYtx7Z5RRBaI0/vfaFCprqHU88k2gt//ReBBXXRiqvld3vjSMAvztJSimw7Z9LsRDPyv/hPF+sw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mq2nA-1yK58U1HMY-00c1bJ; Tue, 01
 Dec 2026 17:15:12 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 17:14:58 +0100
Message-ID: <20261201161501.2150863-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201161501.2150863-1-fiona.klute@gmx.de>
References: <20261201161501.2150863-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:WaJ+hUCnw24k3DpvLPD3Q4iL68RQ24LK39l285jwbTlaitGG8UW
 Lmrcvqhs48Hy+JIOWvi13WaT9l6H6epTdeGA2MkupjvIJXMB1cmvF0I+HUoHBSXb57qV3n8
 60SfB7OrXomTEIy2Wt5PXeaRq9bfBJ8oRvbo1JRJ3Ftmo6VAarVCxAoPnu69/iEbYYS/5cs
 0FZL08jGBRzvDlzE2b0PA==
UI-OutboundReport: notjunk:1;M01:P0:zIiU1a7srwI=;oo9Z+CN2uz1kvXaZjCwwqad8SQB
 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
 0LU=
Subject: [Buildroot] [PATCH v3 2/4] package/dracut: fix DRACUT_INSTALL_PATH
 in find_binary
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Since commit 32dbc34cafe9250281fa8a00ad8686644a5f0b5d ("fs/cpio: set
DRACUT_INSTALL_PATH to target PATH if using Dracut") Buildroot sets
DRACUT_INSTALL_PATH to make Dracut search executables according to the
configured target path (BR2_SYSTEM_DEFAULT_PATH), instead of the
current host PATH (in any case relative to the target dir within
fakeroot). However only dracut-install used the variable, while the
find_binary shell function (used my modules to find executables they
need) did not. Add patches pending upstream [1] to fix that.

[1] https://github.com/dracut-ng/dracut/pull/2745

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
Split out of previous patch in v3.

 ...move-obsolete-type-P-fallback-in-fin.patch | 49 +++++++++++++++++++
 ...nor-DRACUT_INSTALL_PATH-in-find_bina.patch | 43 ++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 package/dracut/0001-fix-functions-remove-obsolete-type-P-fallback-in-fin.patch
 create mode 100644 package/dracut/0002-fix-functions-honor-DRACUT_INSTALL_PATH-in-find_bina.patch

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
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
