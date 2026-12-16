Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBAB606A31F
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D3znR9Hk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DA0960874;
	Wed, 16 Dec 2026 11:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nz8I38gSKa4S; Wed, 16 Dec 2026 11:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 089AE60AC1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420052;
	b=rHXD4XbbNUd/pFhNXggPEgvj9erk4lrlg4W6lhRn+tfFJRVWok8wNkX6M5Y6Ej7SjRBW
	 DFs4HpLCvuwlrhvMWSEwZYHsnXG5dMmLNKzamq+sRl5VnDWSSyNNf46ZkMv05PfGPDVPM
	 1ALvWQOYrzi9kiWOluIK+RBdP8rMbLWjO5sHATq+1H+OHQ8C8ROTcPbefPRnzY0iVmn3D
	 +UN67SaE11u5abVLnrcxJTs7ChmY2bc/YGMS68WkrIK4r8at1BGMpA4V5PtCvauqrDrvw
	 6qA2QhNSvqUmQYrDg7IrGDsw/lE+ZQqEGRpsNY9P3TzJt2I3PFLFkbDeZKwpC1P1WHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=34qH9AznFf+tc8/+QkjcqvUYJpmKeoWk6LcNkNet60I=;
	b=K1QuS0g6dfeLZl15VyEhXq36Rh3Dmwfta+5Wtt2jieAP8qCnPVlnDFm1chJM9/cZwJJ3
	 SpRouUEQEJtBUB3KT2B9uLcf9AgK/QlpWvxd3CpQj6AnbBqvT1Db3rE1JdgjaCqjdGuKA
	 /DhEEVZWl+V7nnhMPunBeKoZE9242sFr+Y2zs9vQd8ELBtmTUY2LLkUsaTUL8aAWN4jRY
	 bKJYHpKvqlSD/+diglo3Tiln2L8jXmIDdyX0aHDprawKOrhLfq4MEW4b5/QMugV4EM1Se
	 ykIw25czRVe5mfT4Ozi9EpEUpcw/4N9HIIUtXU1ChLQM0uX6xOx6r4TK+Z7Mza5r5cg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420052;
	bh=34qH9AznFf+tc8/+QkjcqvUYJpmKeoWk6LcNkNet60I=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=D3znR9HkYJVBOseyISwdpACRlebcnjmdn5V1zufkpNvtnFSV1O+ByHoUSoxPMHskr
	 gQEa1DURFg1y+b4YFru003roJdcyIc++HHf9GcW9EptimdbnReaSv8A3QFsvSFV6/y
	 yIIzkmw+nHpp6+FeVy4Vqn3G1FdxzPGSdpIQxw6aR2VynHEl2GRLtBW1bjsbBilneB
	 2l49mc0HggqABWu0/HambNIvs9ucyQ4XMDLSW0AbF5JYOt4AF1y5TXyHNCiUW8ntqg
	 lMqTE0/8xPOJ3ce8iI36I32OF4Klih3qSW7KUkeCXRfA2CjESSn+VfYAaMFM8W7sS+
	 goH3taicP/4Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 089AE60AC1;
	Wed, 16 Dec 2026 11:20:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD51E372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:20:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2F59401D1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zCWKuDMZmKnn for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7CDC3401AE
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CDC3401AE
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:20:49 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so250618466b.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:20:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420047; x=1798024847;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/D5lvcdrwL3BDCpBQ/nHb6wyhUPqYH+d4Wqy0gw2vSs=;
 b=utorhgeQA+GgClQDiTwwMzKVHgHRMI4C5cuJ6y6Ke04LuhPcRHkdkiKwSGrdEYgJ6L
 CoSLnqHolwomf4IphAu7gRpIc8CfbiFZSZ9Ckrse3w2ciN5mmNe520alCYyszxHv2Q1R
 THnBl2MotELnfSAtRpuuTkTHzx5zbsQL9t0K925UuCXIU8Hqab+j7Vxg27WOBbWdvi0H
 1CMbEvpvozMKrUATPmU++FrIXuuX+U2IU3i+Fk1ue9GmdQqFJlflR4pjSd3ZZksoZWZ3
 Zx+7w7Bj8Vzb3wqgOL8N6C5/W+GlqLiHbfPqP+thkl6qnc6HqCyuCRaxb9wxHYrDzZze
 CpVQ==
X-Gm-Message-State: AB4q+uERLiQpBnthW+CHFE9e6xws6i5+XWwBvG9R7N1dD4OM0s4gBahU
 rCzWpgJrjXkOYdmHi0tbIS78zIDBvgi+lW4LoB+oZc9k7Rm4OZYpORhAYQRlOw==
X-Gm-Gg: AZFdTZdnbt2OXMheMxTfKOnFJiSH7ZjCa1DITCwxhX5ioKX3zbc5WkZy94hGBBitXml
 EStgMmdq8Y0N7Vr9Bt4Bkz1A15TBHPK/SySJRTj1A1R3l98hU0N0YD0xLQ6JzODErJTXd881EHD
 G9V28DJpmIDyBjOQ1WoN6G3aUTRiCmXnmY37c1pDvFFHywiDWZlGGeQ1hibnsLfPcc4ina1scw7
 tQAxs6zP0R5wV2+RHu3gx7Fi9Gv9tvfKlJo1KSYw5roKlVzEqDxgf4q40QWjynTI6FzsFv13v82
 pMo6Wvzpt7LO5kTnuChfIld0IV7oNXsPxDqVNK6bsvsBpR5QjcVQZlIqQCslnInRxngu8YfLADu
 zgK5X9f7byqKoEUd3V8IOPonHX7sWWcrmlzngzw6tXsjU8zRrtZ4cguMmYNVCklqIKiWSte7G/n
 L0GEF/M4DxX3Cq3nBF+8jYQUCNbrci61D8qKS4gd5IjosAZ9Nd9lWV4GeQsI2GphEgjsqNKnUUR
 pazoimcDFg63QPv0GBPSDuuo5CWVGlSif0ILpAi/whO3V9HFSgDDTfRQuimkR45u8j6cHvPPMbY
 BGKvIpNK6HdO1n0IXJIofIxnMFIufLZ6jOERDdY09X6SmS7awnj00nLRn4yTVNFkJlZdIeAs5dd
 eOwERgHr/T4R8uUZ1k2LjhkTbRU9+PY4AtplhP78ms/wolyxY5Eo=
X-Received: by 2002:a17:907:e1c4:20b0:c56:7aac:bb9c with SMTP id
 a640c23a62f3a-c567aacc187mr72662366b.47.1797420047005; 
 Wed, 16 Dec 2026 03:20:47 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e8fe36sm68835766b.25.2026.12.16.03.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:20:46 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 12:20:46 +0100
Message-Id: <20261216112046.3940878-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/fio: fix build with libnfs and
 without gnutls
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 3.42, fio's configure script requires gnutls as soon as
libnfs >= 6.0.0 is found, and fails otherwise:

  ERROR: User requested feature gnutls
  ERROR: That feature needs gnutls (required for libnfs >= 6.0.0) installed
  ERROR: configure was not able to find it

However, gnutls is an optional dependency of libnfs, only needed when
libnfs is built with TLS support, and libnfs 7.0.1 already lists it in
the Libs of its pkg-config file in that case. Without BR2_PACKAGE_GNUTLS,
libnfs does not use gnutls at all.

Backport the upstream fix, which link-tests libnfs with the flags from
its pkg-config file and only retries with gnutls added if that fails.
Upstream has an extra Linux-only condition that 3.42 lacks, so the
patch is adapted.

This issue has been present since commit 215133c0fc28 ("package/fio:
bump version to 3.41"), as fio 3.41 started passing gnutls to
pkg-config together with libnfs: without gnutls, it got no libnfs
flags at all and failed to link with undefined references to the nfs_*
functions. fio 3.42, from commit 722c2f30ac4e ("package/fio: bump
version to 3.42"), turned this into the configure error above. It
therefore affects 2025.11 and later: 2026.08.x and 2026.11.x have fio
3.42 and the configure error, while 2025.11.x, 2026.02.x and 2026.05.x
have fio 3.41 and the link failure.

Fixes:
https://autobuild.buildroot.org/results/dcab5079f960434a8f54ff991aa879a6dd0e4b3c
https://autobuild.buildroot.org/results/f8ccb70c47e871964af4d7ecfae686efd1d5eb12

Fixes: 215133c0fc2819f059fbb35071ab2e0987f5107d ("package/fio: bump version to 3.41")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - replace the patch with a backport of the merged upstream commit
    fb9594c8dd3b ("configure: link-test libnfs instead of checking its
    version for gnutls"), reworked after review by Vincent Fu
  - mention 2026.11.x and add a new autobuilder failure

 ...est-libnfs-instead-of-checking-its-v.patch | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 package/fio/0002-configure-link-test-libnfs-instead-of-checking-its-v.patch

diff --git a/package/fio/0002-configure-link-test-libnfs-instead-of-checking-its-v.patch b/package/fio/0002-configure-link-test-libnfs-instead-of-checking-its-v.patch
new file mode 100644
index 0000000000..115c5ae08f
--- /dev/null
+++ b/package/fio/0002-configure-link-test-libnfs-instead-of-checking-its-v.patch
@@ -0,0 +1,85 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Tue, 3 Nov 2026 23:34:39 +0100
+Subject: [PATCH] configure: link-test libnfs instead of checking its version
+ for gnutls
+
+gnutls is an optional dependency of libnfs >= 6.0.0, only needed when
+libnfs is built with TLS support. Since commit ceadd925 ("configure:
+conditionally add gnutls for libnfs >= 6.0.0"), configure fails when
+libnfs is found but gnutls is not, although such a libnfs does not use
+gnutls at all:
+
+  ERROR: User requested feature gnutls
+  ERROR: That feature needs gnutls (required for libnfs >= 6.0.0) installed
+  ERROR: configure was not able to find it
+
+Instead of relying on the libnfs version, link a test program with
+the flags from libnfs' pkg-config file. If that fails, retry with
+gnutls added, for libnfs versions that use gnutls but do not list it
+in their pkg-config file. Only if both fail, libnfs is not usable.
+
+Suggested-by: Vincent Fu <vincent.fu@samsung.com>
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/axboe/fio/commit/fb9594c8dd3b54b2aa21767f6535730c4c7a2949
+[Yegor: backport to 3.42, which lacks the Linux-only condition]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ configure | 40 +++++++++++++++++++++++++++-------------
+ 1 file changed, 27 insertions(+), 13 deletions(-)
+
+diff --git a/configure b/configure
+index 664ce29..66650fa 100755
+--- a/configure
++++ b/configure
+@@ -2392,23 +2392,37 @@ print_config "DAOS File System (dfs) Engine" "$dfs"
+ # Check if we have libnfs (for userspace nfs support).
+ if test "$libnfs" != "no" ; then
+   if $(pkg-config libnfs > /dev/null 2>&1); then
+-    libnfs="yes"
+     libnfs_cflags=$(pkg-config --cflags libnfs)
+     libnfs_libs=$(pkg-config --libs libnfs)
++    cat > $TMPC << EOF
++#include <nfsc/libnfs.h>
+ 
+-    # libnfs >= 6.0.0 requires gnutls for TLS support
+-    libnfs_version=$(pkg-config --modversion libnfs 2>/dev/null)
+-    if test -n "$libnfs_version" ; then
+-      libnfs_major=$(echo $libnfs_version | cut -d. -f1)
+-      if test "$libnfs_major" -ge 6 ; then
+-        if $(pkg-config gnutls > /dev/null 2>&1); then
+-          libnfs_cflags="$libnfs_cflags $(pkg-config --cflags gnutls)"
+-          libnfs_libs="$libnfs_libs $(pkg-config --libs gnutls)"
+-        else
+-          feature_not_found "gnutls" "gnutls (required for libnfs >= 6.0.0)"
+-          libnfs="no"
+-        fi
++int main(void)
++{
++  struct nfs_context *nfs = nfs_init_context();
++  nfs_destroy_context(nfs);
++  return 0;
++}
++EOF
++    libnfs_found="no"
++    if compile_prog "$libnfs_cflags" "$libnfs_libs" "libnfs"; then
++      libnfs_found="yes"
++    # libnfs >= 6.0.0 may be built with TLS support using gnutls, but
++    # some versions do not list it in their pkg-config file.
++    elif $(pkg-config gnutls > /dev/null 2>&1); then
++      libnfs_cflags="$libnfs_cflags $(pkg-config --cflags gnutls)"
++      libnfs_libs="$libnfs_libs $(pkg-config --libs gnutls)"
++      if compile_prog "$libnfs_cflags" "$libnfs_libs" "libnfs with gnutls"; then
++        libnfs_found="yes"
++      fi
++    fi
++    if test "$libnfs_found" = "yes" ; then
++      libnfs="yes"
++    else
++      if test "$libnfs" = "yes" ; then
++        feature_not_found "libnfs" "libnfs"
+       fi
++      libnfs="no"
+     fi
+   else
+     if test "$libnfs" = "yes" ; then
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
