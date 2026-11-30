Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720CD606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VyeusArg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nD1kgZT4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 288A46069E;
	Mon, 30 Nov 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FNG4kIo25c6P; Mon, 30 Nov 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE2296071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032772;
	b=tDHDDylMT7Y3InybYbhHH8frACzZ726kAchbzvPIeTWdP2WQGQAGbxG+Nt1BC7G/pAxk
	 LHA7+hXQHxmDYP6b8HhzbUsTdrRsifyzqAjwhSB56LWvDf2MFamrNXsBDWRsdbxAcHWsW
	 FJMYAIBX3owwwiu+nKEHJf7Ff+xuZEWv1DfKptUCtpO2cpq27OirSdztF5ilt+ZHadfrQ
	 IU2OBRt9edhmbSQiP2E8jj+KnjAku1JykY70fz3nwLAVMpZENsopbUWXLnhdzAYBnGZuK
	 ZUHl2jvWKJYbonKa4hs6Xnv79qLMSvI8/9gnn/WWC44COCFMLx4REhlkyNWmi+/BaRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kmFQMWH4x1Lbzt2gXP/gRjQP94kn6nUZQ3KtI8PfAVs=;
	b=fi2J3oxohotEPY9G2UctNO3BT3g4ecM/z85fVvKYWm5S4cUsibhj86JvcKHF+vXgMbxp
	 +k7yrvvZ9h6TmGStWxXDdnbLBAlRkdSfeiZsR2x1C88OpWFc1ElGCnAgFCt3v0+ebey+A
	 R68BKrXP6Rss+lqSkiQt36ryFtAvlv2VtfsZxSoEP9FWt1Q4GbRzknjzXLX8lM1AahF4L
	 i2hElDtNxG8DObgTvNflDR01d73Hq0MOP6dRkV8cqZuH1UgkEGpoPCRVpO4wNxmtp653F
	 UprGRtQQXhLLZw0kSlYDwBZBMIT2uwQfvOLM0oK+WpTb/+hR3E6pdUkewcgj2gYLEIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nD1kgZT4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032772;
	bh=kmFQMWH4x1Lbzt2gXP/gRjQP94kn6nUZQ3KtI8PfAVs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VyeusArgPXYQvx4GEk2N1o44hsW7UxIDpcDeEqDTjQaNGjNYzAjxmlut6Bly2KuC8
	 dR2eWzrLRVb3G2/Wa4otj+ZatXgCdY6rmSPPs9iVIQCT3dOShF5ZBUQZTj/uQkSkls
	 +6ggfpTZT/bzKOztaW+HuYPMY77BkK8bGTutz+vW1IgHGJbNHKy3o/lK8cBiqvsijj
	 l1EKc2gqzb+PgL2t/tUo1fNaEBltSscTyoEabkVlQdf/rJPjrioehdaOLeFboqb03W
	 1tHNt/D+7ZUUpgm+pEFUAPOnlfKgLvwXb1HFhXu8CBg/2h/ti3QZHlp03TmVZtTsuT
	 uHOHhaxrRRUuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE2296071C;
	Mon, 30 Nov 2026 09:59:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95306B6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 863A56075B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lu1SNFcctgyx for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DBDA60749
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nD1kgZT4
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4DBDA60749
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyACxu53r; Mon, 30 Nov 2026 10:59:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032752; bh=XR2E+E1f2cEuyajnrQxOCr2SYsqO0SPT1aswtp6yhf4=;
 h=From:To:Subject:Date:MIME-Version;
 b=nD1kgZT4a2E5E/paEBp8WDdUPpH/QLCx1W8H4JIOaBrwygLcjbKR9GuOJh5LfyX3C
 OvJ7Ed3JGFHEXTaG0xL47m1xKl4Uah0GPBzQ3Te/eXPPlcL4Mw6q6aFnBJTHx89a+d
 /K/ca+gY3e1cPTlXoK/X2q+S1wNpV1HWbYwONS8U264dFH03AtIVNNHd987E5nbL8J
 mhExlQXwNIMPAWcL4KxYU56SoWMJhzkGif/sjy/MpZD+WSIR5Lkorpc6DmYgzNEDr/
 6J/W+kQUwaII+1GM3hrAiPmS2HpDLt2HJAYCYnKwLgFsrjiLb05d5JfOHxELZEGSKd
 cRzGeup6hnu8w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:50 +0100
Message-ID: <20261130095900.2656857-17-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIGC14O3PLRcZpMDhJQa8ZndmOqQvaXAFfTdOg+cJW1TKSOyFX/X6TPoRuxZfU6GuO2EFqeRTFnWiF8nI9FOYaenlVZVYYtPDk0Ad2D9K39+5W3Lj5Qv
 sxOlf28C9dglYSht3GJvRvGxD/QrtZh38ptKlFlpcw2jp5/0VHCcAuNZb1BszwZPeV5C3aUNMhfBl+/H/27JuVLczSOUwK3w5mqhArRcvQv+USeywONnYpWh
 LfXIyjn+PMC2p/+wOGaKQ4RwOotNDcVWS+ZZIZEzzULnYCcYA1l0nZP1i8vC5O4l
Subject: [Buildroot] [PATCH 36/46] board/qemu/arm-ebbr: fix genimage.cfg
 coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore              | 1 -
 board/qemu/arm-ebbr/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index fcfaeaab64..ad5acb1b7b 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -39,7 +39,6 @@ board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-sp
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
-board/qemu/arm-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/loongarch64-virt-efi/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/qemu/arm-ebbr/genimage.cfg b/board/qemu/arm-ebbr/genimage.cfg
index 3d4c9cff1a..988c6ec386 100644
--- a/board/qemu/arm-ebbr/genimage.cfg
+++ b/board/qemu/arm-ebbr/genimage.cfg
@@ -25,7 +25,7 @@ image disk.img {
 	}
 
 	partition root {
-		partition-type-uuid = 69dad710-2ce4-4e3c-b16c-21a1d49abed3
+		partition-type-uuid = root-arm
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
