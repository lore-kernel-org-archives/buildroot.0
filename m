Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C47606A32D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tDmrohVa;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c2359Q+0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E5F5406E4;
	Mon,  7 Dec 2026 17:52:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vsjui9BowIB6; Mon,  7 Dec 2026 17:52:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4934B40660
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796665960;
	b=bBLrVDpi1eeV/MzT/Iq0dY0bRfOY+v2kOnSTDSMUEZGguvMkpoD7OBLqtpk+7s/nuHwD
	 mvJTLw2TGUR00+w+Dwbta0NX04CF46Yo5ZHN7iN3Ct+/xxHr5HYQjhxm5LOu8BHjJaegh
	 dzN1TMi/j/4z2dJntEiB1pHdb/O8dgsi7dqcKH3jJTzhw4tYWTnR20BJ4x8FO/7Zgxxmg
	 +h01IhdrZzWyd7MTLF1/1cYprfVJ5kfyWC2KumVn1zBtUWP0RriAB+HTip/eh+555E5aO
	 H2/8LTOnxX6UTPDovxp//vh8QcxwRVvfjFKlK9Ik+KUS5tvrl5pDM8hiduAMfv4b2yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796665960;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TYX07a4Xw77nM7gJ4PsQOuqehKYSyxQrVP15XhQYM1M=;
	b=tamwDCFfA8YHRUYdQptKeI1yltTeRfeby/YR/8kVEw4QRiZHux5OGMceowFViYXDFc4i
	 OQEoqDgNlQj12h6I9AUDRy3yEyYWdVFk4UWA0trDQATn0JJylwTc8xg0rPuKQ7/uLyrRq
	 YBk1WAuGhP7SnHWTuP5RmvQXrhO8THjtEUHJ3a/OHfNBeMiigxqnIDh49PQUY3Cig9WX4
	 ywfAwewQU7s+dyV65iloCE/Wdhpi0GfCtTb9WZ2Cvu2p+mXt5JPI0wtYjTnrIefM3fhnZ
	 YaxILAm4UWR2b7jZyxV01cw0WB2BxGoesuuVMAkBgmMwpRlmv4jK9CrERs3dXvck+Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c2359Q+0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796665960;
	bh=TYX07a4Xw77nM7gJ4PsQOuqehKYSyxQrVP15XhQYM1M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tDmrohVaQMhJ1oho8/9hBSqE+1w5rU+XeEUEeDqEaGZ64VFDB+P0DyiZl8oBmNnYu
	 j2yzLDkpmUziISufqMdlwf/8OIG9UWZFTu2AMyY81tD+6GcAo8EJ7BoGLiT2VapiXs
	 dHop6hEzv39qXQJIixsqpp/5wK+wI7/KgIdutTaTd33xs9H7Jr8C5PY1HNXEDZZF2T
	 ZYjDg9PejyMrFsb/EpkLPpSUifAPVk1mLYJB3pNOIYGGae3w12gMdMa5hpQr2HIT19
	 aPZrmndKiNy2V3XMWH5FXjJuDe4dHxE9Oawehob4cneUKOww2dwRt3cjfUxAtpzMI2
	 Y5DIRID+xPiRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4934B40660;
	Mon,  7 Dec 2026 17:52:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 92467372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:52:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 77C4B40654
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:52:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y7ozWHymdyDE for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 17:52:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3024340660
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.148
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.148;
 helo=smtpdh19-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=c2359Q+0
Received: from smtpdh19-1.aruba.it (smtpdh19-1.aruba.it [62.149.155.148])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3024340660
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:52:34 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id act6xaXve1OaIact6xT8aU; Mon, 07 Dec 2026 18:52:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796665952; bh=VMGVTN7dNx7Nq2jLaFwwqOvPjT1QqmDTmS7+m/cV30A=;
 h=From:To:Subject:Date:MIME-Version;
 b=c2359Q+0bOLzDcBPE0hauRKrEX0RHr7LZsabzbm+3Ri+285tsQrJJere+SoLJnCx7
 5ZucFCCNcyEaGEDqSdgPTjQG7yrPCdNg08H21OVTbrjfz3pau93X/DEoju0C5NwiZu
 /L+BsLmIAFJ9Vmbxcb5Y/uXMcxc6BAeLAYdT4fWhaAYIZAPy9+VrRJ0UOuy4PDuYYm
 1sBCdOxa8jdSnqR4RMH/8BnWC0ip2ghrJc9iQgedQSahsGW3sROWk+qhCHUIzFCS5m
 4uUxmdTu3AvEfc5Xo3sm/oT6NGH4FltDeisg95YRCUkcG9TbHrl4L4vZ7hniIerfKK
 oa26ohyxPWuBw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon,  7 Dec 2026 18:52:32 +0100
Message-ID: <20261207175232.3227088-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207132902.215401-1-giulio.benetti@benettiengineering.com>
References: <20261207132902.215401-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAkQKalXN4dz8BPE2lN6bosRJKvE0+TP6BPwrdymt1u5HkT5U3EKbOqrjS/KKik+j0hwjDNHppIjxrkOA2498M+PQVdv4dcwDK2fYWNH8vTFhMJ5atqr
 3yV+WdtG8MulF+oqttFUY7xw5TNCtEgKxjuJoZFZN6/JkjEk98z9/oIA14OoiX8FzfkKwnPBGE8/RpMsm5eCMDsYV9muxp3pftEMXkQ8tFwKfMwqTa4wMr2F
 Pwb8oFveCXCdFD5fvijKre/yOOiNvCnrU+ggwuSHfhWnKhT9I8X5lqbeRJI84+X4uFa4mmmCDCvEyzUK1RwtaA==
Subject: [Buildroot] [PATCH v2] package/rtl8192eu: switch to 2026-12-05
 version on branch 5.11.2.3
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

Branch 5.11.2.3 is the up-to-date one, based on a newer Realtek driver,
and it supports Linux up to version 7.4. It also detects from the kernel
headers whether struct usb_driver's drvwrap member exists, since its
removal from Linux 6.8 has been backported to the 6.1.y and 6.6.y stable
branches. This fixes the build with e.g. Linux 6.6.163:

os_dep/linux/usb_intf.c:309:17: error: 'struct usb_driver' has no member named 'drvwrap'

These header checks use KDIR, which defaults to the host kernel
headers, so let's pass KDIR=$(LINUX_DIR).

Fixes:
https://autobuild.buildroot.net/results/d01/d01cbf9b68c74fc72ad5939c4dd8724982c35073/

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* switch to branch 5.11.2.3 as suggested by upstream maintainer instead
  of adding a local patch
* pass KDIR=$(LINUX_DIR) so the driver checks the target kernel headers

 package/rtl8192eu/rtl8192eu.hash | 2 +-
 package/rtl8192eu/rtl8192eu.mk   | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/rtl8192eu/rtl8192eu.hash b/package/rtl8192eu/rtl8192eu.hash
index de11e2e5ae..a08f33e2bd 100644
--- a/package/rtl8192eu/rtl8192eu.hash
+++ b/package/rtl8192eu/rtl8192eu.hash
@@ -1,2 +1,2 @@
 # Locally computed
-sha256  2e4310f7a68f93b50a98792cff8a3ab78bde92f611cc9e20d03bb53e5c9212fa  rtl8192eu-c9314e0d846d2823a81f7e896016b4122d7dfab2.tar.gz
+sha256  ad2b4b0c850942111cbf45e8d6c56311338f94fc647f6f5f6cdb9409af1d825f  rtl8192eu-c1f8f7c7095985c007c2da627d8339a1b99aa46d.tar.gz
diff --git a/package/rtl8192eu/rtl8192eu.mk b/package/rtl8192eu/rtl8192eu.mk
index 472046136a..963c8ea77d 100644
--- a/package/rtl8192eu/rtl8192eu.mk
+++ b/package/rtl8192eu/rtl8192eu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8192EU_VERSION = c9314e0d846d2823a81f7e896016b4122d7dfab2
+RTL8192EU_VERSION = c1f8f7c7095985c007c2da627d8339a1b99aa46d
 RTL8192EU_SITE = $(call github,clnhub,rtl8192eu-linux,$(RTL8192EU_VERSION))
 RTL8192EU_LICENSE = GPL-2.0
 
@@ -16,6 +16,7 @@ RTL8192EU_USER_EXTRA_CFLAGS = -DCONFIG_$(call qstrip,$(BR2_ENDIAN))_ENDIAN \
 RTL8192EU_MODULE_MAKE_OPTS = \
 	CONFIG_PLATFORM_I386_PC=n \
 	CONFIG_RTL8192EU=m \
+	KDIR=$(LINUX_DIR) \
 	USER_ccflags-y="$(RTL8192EU_USER_EXTRA_CFLAGS)"
 
 define RTL8192EU_LINUX_CONFIG_FIXUPS
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
