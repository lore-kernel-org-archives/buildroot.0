Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F4F606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=acC6JPNA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ggGlDCrM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C094607D7;
	Mon, 30 Nov 2026 09:59:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpQ1wojY9QTx; Mon, 30 Nov 2026 09:59:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 296EC607C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032787;
	b=j+e24cE9NbZoRYLhWTSmwflGPmEI7t9DGnwEuX39X8KWyO7E2OrHc/6Kb00mrCkrJEoF
	 djdmjKiXgYslOXSxQCgLKKXTBAArxHugxrxb5nWKo6sboCW545ElhXirp022SzSEDsLAj
	 KYsy5wbc7bqBrHlEpZCXVszBqvgcMJ8wPMN7Rd04NQ15O/cdSd8qd6X4zCN5gJGFT3jKu
	 ruPS2XjSkSgoEinbMB2J8I8oel3I5PZGcL+WBN4+ajl0jt0MvvYnc+OZsm8Zjg5HifCYt
	 pSASSDX/ppteeHrLbOr74RMmB617hu2oyY74Bb8PKhFYhLwo8IT37RBShESCv4dVNng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Cyn5CdYdV8NeIBva2HLM5ueZGESv3sqq2ZcQNWuAaRM=;
	b=TQB0OADaYyPXkx1J+9ZvKilXt0LQF8XJPppCfSnjuxwEkKMw2bpLzBU5OQ6VI9FGVSm9
	 U81zS02+jDbECOtqGF3RU8VMWu/nF/tQzMi+5rVjMGTZG8WjfzxSGaZGRPhkJv3qwmtJa
	 FGSuk4lqAzAJHE+wLirxmwlXK9xFoI5j3QufokPof38TMrLaME9spJecTNCBDHL0UTeb2
	 9PqTJO3upQSv9CXrdymrProqP2GNMSrEtd7D777iq5+pykwPNsqhiekZR2tinYdsfCrvU
	 EQrS1AvZFHFp5Vblm2vNe9q9BR3Haxq9jo/6a7ioduPTu8rWDKQrGrsB4ycLoBIeN0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ggGlDCrM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032787;
	bh=Cyn5CdYdV8NeIBva2HLM5ueZGESv3sqq2ZcQNWuAaRM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=acC6JPNAmw3yarju34TG1ucjEdj5KaGoBlTwR1ChAz4FLhbAl/m8dl3/2ZxnhtvSm
	 FFZJMNfgqMnCQJZRUjWtFQbZduYelx6a5UJC9XGNcIuaf9ozuFbqbCz2LVAgV5Vbtr
	 9oMJCCP7nMNmKeEWU8vfhtmjg776OtkqeqFp6wwGqTGegU/Q+VPnGbdtdU2zPf8qr1
	 UpiZN1e/i1OwYLWrlabdf1KdqqYlsEBXZrFDXQQ/eIFteDMEslzR/NqFvBAOjfnBZM
	 PW/MUXwKG1ANaeV3JTtbsm0TwEy2+aAkRKETkJZy7Dk2AJqF6Ih+RouYu7YiWh7mj/
	 UhyolAW3jLVfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 296EC607C1;
	Mon, 30 Nov 2026 09:59:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0835849D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2D2560763
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KND6XOSaUNcM for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A262E6075A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ggGlDCrM
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A262E6075A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54G; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=vl7N3xViOERYtfTU7A67o7YEAbbCeCI6K6JMqF4CSL4=;
 h=From:To:Subject:Date:MIME-Version;
 b=ggGlDCrMOcJFzGQGUaNeITtId0vSCYf4g4hEMD5HLUe4fTmiL9ghzm1Pome+k5XG7
 z0NOw2nZCGmdrUW7QspozrH3C9t0dA9UKOXC4/QnQIltZiu7RS+HHmj2HpxV9oCil9
 hH/IUMQFR2KtaLnx8BKUIo4A+Av+VpkpFC3kL9wdOrY48qdT7c+8wxP9sJR3d5hou0
 M9K30MLp6BbVQrc7OhT77bqJOdUZl+clCYTn5TxjLURwE7noJjAlDhc5sZlhwd3oFA
 m6zDzZsjiZ3zY3zvMN1FfxR+7g2YmWyJQHRcR25WuD2TlxxbDL2OzQ7kVgfB/LLVyg
 FSnwqlQqiBrfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:54 +0100
Message-ID: <20261130095900.2656857-21-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 40/46] board/seeed/stm32mp157c-odyssey: set
 partition-type-uuid in genimage.cfg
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

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                          | 1 -
 board/seeed/stm32mp157c-odyssey/genimage.cfg | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 206e30c55d..3efa161c9f 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -41,7 +41,6 @@ board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-ua
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
 board/raspberrypi/post-build.sh Shellcheck
 board/raspberrypi/post-image.sh Shellcheck
-board/seeed/stm32mp157c-odyssey/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/seeed/stm32mp157c-odyssey/patches/linux/0001-ARM-dts-stm32-fix-stm32mp157c-odyssey-card-detect.patch lib_patch.Upstream
 board/sheevaplug/patches/uboot/0001-Remove-redundant-YYLOC-global-declaration.patch lib_patch.Upstream
 board/sifive/common/genimage_sdcard.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/seeed/stm32mp157c-odyssey/genimage.cfg b/board/seeed/stm32mp157c-odyssey/genimage.cfg
index 4c18a2eb04..b80f37d4dc 100644
--- a/board/seeed/stm32mp157c-odyssey/genimage.cfg
+++ b/board/seeed/stm32mp157c-odyssey/genimage.cfg
@@ -5,18 +5,22 @@ image sdcard.img {
 
 	partition fsbl1 {
 		image = "tf-a-stm32mp157c-odyssey.stm32"
+		partition-type-uuid = L
 	}
 
 	partition fsbl2 {
 		image = "tf-a-stm32mp157c-odyssey.stm32"
+		partition-type-uuid = L
 	}
 
 	partition ssbl {
 		image = "u-boot.stm32"
+		partition-type-uuid = L
 	}
 
 	partition rootfs {
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		bootable = "yes"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
