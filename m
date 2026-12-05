Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781A5606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oXfl9HJ9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=cSiTjH9n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4848860669;
	Sat,  5 Dec 2026 09:02:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CtDRywxcqBQK; Sat,  5 Dec 2026 09:02:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B50860658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796461347;
	b=Koo/GwbTydUc6cbisXdCMdbb8j1eWbC20zpzoLXBudHafNv9Q54nQp//oa8bR7ctsuw7
	 DM2ssapDyYMenJ+eV6eCcRR9ff5+LPdfHAp6GoAsCFUvU2VDw/plo3HhxyD7A+3I+8E/Z
	 tUdLkSRJgsYU91NO6n1KBszPs80LVrsDpS5yImTI5lDGhr6pruAqc0/pw1XRiLF78AVMx
	 dUMkKWllNlyAw2BaH06FChd93kwn2ZsTHx4baGymmesGTLDuVx5CmtSw0orIDfTyj771X
	 ck2QWSF10L/4yx0CZbCczzTNOSTQ5VD2NMFtWwJLGF7fGlS2kSwk4QMJ+qllLLTB8zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796461347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lCwX4Q1ztdrd1p1L5Hu7tY349Pl1NumdgFaoY3GjXh4=;
	b=eUsv737Bu4xzhjqLTYvn+SWcmFW7MrWH/pfJdkEpi8y6PWff+n1+LQFWHH7+xl44bXaA
	 X1m4E5SnTqJdIUG6Z+23SWsrOBCKMTm11Vtp4i+0pmAKVXrk/U3+N7qZu1wryaR8aauOB
	 pwsheP1/Q2jgAoU/1Uceq1WGA4VTUYoUrQpXliGRpWiPGxtFck2lr38KbzP2JgHbzSDR1
	 vHZbzNS+IYC/UMdGM35OYwP0/bgxSW9ZGn/TvfxY1TOtEUgYMTLYf76xzcsMF8/6x3p8A
	 8K6JKL7Mtqo1Lo6X1LN5rM8whvrtFM1ReXgZRRplgSdRDvg0pxRE2mWD2o4o7D/37/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=cSiTjH9n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796461347;
	bh=lCwX4Q1ztdrd1p1L5Hu7tY349Pl1NumdgFaoY3GjXh4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oXfl9HJ9drR2O5epS6HIIYJFpBMIpPxFP11oTTCsxo4jKm1Sp++RZBIplEtOvZ2pi
	 bftvP0byBhJvu/tD8oeNjKVN9hM0KyNDZRp0hm1/HHWQueNM61jStoZeeo8aMoKODd
	 +dcOQmPAH73IkZIGTYo3TnMsKuo2M49pp9dBDyjiEeKaTUVzsEw/XDG/vcrlcjlwUu
	 xpjEww5bTORfgcgMHmMyr6u9NSqxIWRB7g8mAC6DixRme+KR6VituHl3ji3Mk8sKeY
	 aGSyZTuJK+vjYZKGdpNvULugZc6PW3r8nKLyFtxgPr5sqAKBC2uGmov7khtSBDOSAx
	 hT6NoohuowqIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B50860658;
	Sat,  5 Dec 2026 09:02:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A53F158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:02:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 08E9E60658
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:02:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t3CmeF-1yuID for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0818C60635
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=cSiTjH9n
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0818C60635
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796461343;
 bh=LoaAsfTm30mbJ6fjklTVaNF0Cbx6C7WO4o3V3tRpDD4=;
 h=From:To:Cc:Subject:Date:From;
 b=cSiTjH9nUhhlqK+HUbdaOu7jSDHbnJ91gCuEjSCs4ia72aJPFlwHPQYvx30ZRcnAo
 MeBnyLEcdz06m9NGN2nTgkDG5+5pDYMUv0mzfo3D+OSlqmCh21+Bx/drlPitxBCSyx
 3q/WB0wv+OVobJmbkNoHGW+gv4PAl7l5CDIaI4gh1cwSBeJ9dTSUrLvaN4HlnzlXO5
 BlUySeFP3g/NCmk63g0tqnCWKhFIyzSyW1xiuWGz/tDD8UM9ak4I3GQsVzfrn1gyjR
 fvI/oQiKKy8zmk2NTAqGbuEzYzbiiy+2C38OZlKvfr/ueWDqKDwQBFh9k/iko2/YGY
 NcH09iskjcQqw==
X-KAS-Sym: v3:f51bdf72230551df:MZ6eItdVvxbCZD4tEOpGLwgcXW+yhGnwVhWBrYGupclSx
 B+hjv5PV1PG/OfBS/txICTafownpT2tA2hty1Gol1JU2WS0mKEtY+bTn2MfWs33YVP9Ki3IRpO9
 4eW/4py/+18NSAHVk/Kfa6jHfs1WdqHCzaK+u6nnSFo/WhdNeMU+ka1yZ/nlwVCIii2qK9Eo1/e
 V2NUKJ3sBsgpMzKVgAFjAqWK4Y45UOy1Mo0zUdraVJXanNReL7Ct7fG5Nh9iHfD9QrZN5WqP0jz
 LNTar0/cTpZxHH5/PJAVaW7HzAfl0qjJYJAgNjU6xuUy9Nai40HJPrEkbs8lxSttltA/LnEg==:
 yeX6jA9MQR77L8xG3nlk8BBM68CxBcP9h+VWfky0z4PKLT/VPRlgMIo0BjD9UMGTdb/HS9uBQmU
 l8fQgSmX7mmyt/fHgwx8Sgfl9fQo7yy5psXQlSGLgDeBWIixwsbdCM4WuwhRaE1VI05Nyqfr5GT
 8QtKtx1+PP5IeMzId6oAKtyXanaJI4/jpYTKm9kXPqzlRuSH9yPO3gs0WtNGp+x/f+CxynzJSDo
 JYBotttmUVOyzzSFIUNAVdaEWkWDUSPSm3dl3MRi+/VUKr5bVxCPl2vaHBSxRfJkhfmkfN20ujb
 xfhlkctoh55+NVEN7Z1CRt0XcEKQd4Sf0hAxq34Jd8uyxijHJtfrjdn/exws88B60uoc8NC0ejh
 hiQzuDi5hMAzTG6DFsITFN06hzvFSolpHNr4TzrXWBO0dJgBeo5ENxvHKIVXQrh3YNB3uCS2sA3
 3ePgWZhSRCr95waqB11ppbN5+6ANG9GLYaDxYbc9Xy5A8RDGnUpfsxl2Ngj2IJFuwUiJYWIsmpk
 VSIpSv7OoZeKmThTFdm+MaLLOb7P0EFcCq0f21oeCBegZf+wUgRNXj6W+W92K0JRCDK+VyD8Zgu
 +n4LFHQ1xsa1SsHSJCZcwsoosNYfnzp9bb3Ao5V/aA==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 1489DA4C58CF;
 Sat,  5 Dec 2026 10:02:23 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51746)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlew-000000001La-20Kk;
 Sat, 05 Dec 2026 09:02:22 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 10:02:22 +0100
Message-ID: <20261205090222.21171-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/linux-firmware: bump version to
 20261124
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Updated the hash of the WHENCE file, due to firmware additions and
firmware changes, but no changes to the redistribution/licensing
conditions.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/linux-firmware/linux-firmware.hash | 4 ++--
 package/linux-firmware/linux-firmware.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/linux-firmware/linux-firmware.hash b/package/linux-firmware/linux-firmware.hash
index 52397aaf09..fb36069923 100644
--- a/package/linux-firmware/linux-firmware.hash
+++ b/package/linux-firmware/linux-firmware.hash
@@ -1,5 +1,5 @@
 # From https://mirrors.edge.kernel.org/pub/linux/kernel/firmware/sha256sums.asc
-sha256  a10d1ab5baf2c74ba92e8c7cf313e691696c26bddfa6df00db795e48d70cd4ca  linux-firmware-20261019.tar.xz
+sha256  2cabe10253005f55bf4bbc0ebb25c0964d66f7c4121ffa47853ff1e70ea1aa54  linux-firmware-20261124.tar.xz
 
 # Hash for license files
 sha256  8116433f4004fc0c24d72b3d9e497808b724aa0e5e1cd63fc1bf66b715b1e2e9  LICENSES/LICENCE.Abilis
@@ -50,7 +50,7 @@ sha256  8542aeabf2761935122d693561e16766ce1bcc2b0d003204f9040b7d6d929f2e  LICENS
 sha256  be904cd28cb292b80cdb6cf412ab0d9159d431671e987ad433c1f62e0988a9bc  LICENSES/LICENSE.qcom
 sha256  fc6223d4bfe9f2f9e2eddc44b9fe5721d0caf49f01cb08d602906add686d8c6f  LICENSES/LICENSE.radeon
 sha256  2bdd2e716f05d9737d3f9a20f9a3a3c0caee0e866100ddb0673f1178e42f92b9  LICENSES/LICENSE.sdma_firmware
-sha256  0dd59e46f1e5d33d112236b17cb6de9d8f46fbf8fd09685cb474eb70a55f4da1  WHENCE
+sha256  783450053f1668b80783e50dc84ddc1dc17379ee80cd3e7f55e8f77d5359cfdc  WHENCE
 sha256  fa43e1b9a13b341a07adca9dbe73d0f9072d7966fdfe811c01f0dd2872d7309a  LICENSES/NOTICE.qcom
 sha256  bef9c828e84f21e7835b4de7daf954a327e1ff777871b58e116039b684c0d604  LICENSES/LICENCE.e100
 sha256  26b3c946f1f378ff25bb3bb7c365d108a2bc0bf08619e5e08bc0e4f9aaa6ee1e  LICENSES/LICENSE.xe
diff --git a/package/linux-firmware/linux-firmware.mk b/package/linux-firmware/linux-firmware.mk
index 18d88135b5..2791ecc214 100644
--- a/package/linux-firmware/linux-firmware.mk
+++ b/package/linux-firmware/linux-firmware.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LINUX_FIRMWARE_VERSION = 20261019
+LINUX_FIRMWARE_VERSION = 20261124
 LINUX_FIRMWARE_SOURCE = linux-firmware-$(LINUX_FIRMWARE_VERSION).tar.xz
 LINUX_FIRMWARE_SITE = $(BR2_KERNEL_MIRROR)/linux/kernel/firmware
 LINUX_FIRMWARE_INSTALL_IMAGES = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
