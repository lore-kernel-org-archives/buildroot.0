Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1901606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Cz+7Fs87;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AakHcBq+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7835060763;
	Mon, 30 Nov 2026 09:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fVuP2WsFbm9H; Mon, 30 Nov 2026 09:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54FEB606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032770;
	b=OUWEqs4QDjU6OxII70jRniuc7zxoTM9qCfB8B7APZxmzkMkJw0UtwdW9Q13H0tRK6eUb
	 V4pwgofg+2aiKKc7nlP/nzQaQe9CU517X+gk80fgsggMWx2RcQIfRXyii7Q8r7s9eQrmY
	 U82z2dSJ5WOcLIrEcVWUzeL2Lat0CBA5z5UH4e1UHhtTUndGL7TrzoKldqctJNSO8QA8+
	 5bUsBlrlqmdY9are58dduXf3z/Lfrk0UUkcZprWIXEz1wsmc/OPox43MDUeIlTFfMtxBa
	 Hkgpylv852+qMvBcaX3iLR6kc2DQu59qRHu0/bxdnm4nyycSK0ONOOqRGluKQTSVm2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tk8CLMyZud804aRaC7JEJJu4bZ1Vgn3pYDVxeF5lmiw=;
	b=CSA2Z8obxbp39YnBdbemr7+1R+UyIuvVM62vOuT+gfUAiayEtlxoGNBLk7OxGKrgJOeO
	 d5HRF+PqZoXhCjAXRWk/vo2EGdX3QBShmQBx6Wz9bdO1FsxxVOAHTQEkXkbimwxNJcnjJ
	 S3Rv+p2QYlArqFa1IXLuTl/tR52yAn6DLecbhczxup12jp3LYcKA7hXjckkqpLxvpxxu9
	 iT/KW7j9/3TxMdSV4KkMQbNpYBq2O9gA6vxwp0t6iH+Not8c8dbR9dVk11BgOVWcEkysv
	 GdHRohEYTJafGDQrsPM9CTd0bc+XHqQ3arfD7MVBD0GJctW9YCMmkq6ptNRNgN7zcHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032770;
	bh=Tk8CLMyZud804aRaC7JEJJu4bZ1Vgn3pYDVxeF5lmiw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cz+7Fs872cHnMZ/c7I9gQvydIoqsJnwmETGiAg4cHp0ypzjqKK83ABG0oTLmMee6v
	 P/FVqgL3ZBj0eyyH9+RNE4srsnl9s8JQMKAEAsOf9DrkBhSztFtyYsyHEd+bKzsN9N
	 TwefDLi8uFwdwMVdYxacTKq3PHituROKiA7jNHNIPKMewC6qPErb9QYGiI3xh//Kut
	 t7hIJIxe9jg0gH4MwIFj9iy2hZ210Gfcrm04tjOSOLjkFmp4B9clG5DeXlUaAlkKSz
	 5jxi7cdI+spDXqnl8tG8AwROMdwEBrX9gcijQx3jTVeARHFkpuICjTLPBgGGVkt/Vx
	 2Cxen2nhURvow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54FEB606A2;
	Mon, 30 Nov 2026 09:59:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90E70373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 81E6780BC4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9hpuONwbMABD for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 83204809BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AakHcBq+
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 83204809BB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu545; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=hHA+r5foc8SsWiMZQKHvrHTLQ/o1WcZKs8ii0tcp/mA=;
 h=From:To:Subject:Date:MIME-Version;
 b=AakHcBq+njtxeCG6ByOOFPSXFwnlmletQ6H0O5rwL0hHPpZt5r2fy9tA5jLuSGSAs
 vK2BUz+pvPa1ApYdEXBXrLKQYbceIj4YDLXhYvPHRp21j02AqjOUlQL/8DlxmbzEkv
 ImchNSr1mAGY4zZQkJ1A0g3mfVBtcg5gPBQ+mz2fTWKdo/XWs9olmwTafsi8ZgHQL7
 kK/Ju/+FscIZefxvlBuMJRlEP1yEo7PjU7T8Y0Dd3T1ponWyZlNJISWYMMgEkeJFin
 4dbUhC5sf2QMhrDWGgISXCY00QY9QBLvyT5fZWUpMOWsvlvRhPtG+tf+awLnywrlNt
 C1FRZ/EfcBkHw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:52 +0100
Message-ID: <20261130095900.2656857-19-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 38/46] board/qemu/riscv64-virt-efi: fix
 genimage.cfg coding style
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
 .checkpackageignore                      | 1 -
 board/qemu/riscv64-virt-efi/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index cdc2468d80..ec2dcf7cb2 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -39,7 +39,6 @@ board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-sp
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
-board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/raspberrypi/post-build.sh Shellcheck
 board/raspberrypi/post-image.sh Shellcheck
diff --git a/board/qemu/riscv64-virt-efi/genimage.cfg b/board/qemu/riscv64-virt-efi/genimage.cfg
index 46950591e0..a7d5420d78 100644
--- a/board/qemu/riscv64-virt-efi/genimage.cfg
+++ b/board/qemu/riscv64-virt-efi/genimage.cfg
@@ -28,7 +28,7 @@ image disk.img {
 		# For partition-type-uuid value, see:
 		# https://uapi-group.org/specifications/specs/discoverable_partitions_specification/
 		# SD_GPT_ROOT_RISCV64
-		partition-type-uuid = 72ec70a6-cf74-40e6-bd49-4bda08e8f224
+		partition-type-uuid = root-riscv64
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
