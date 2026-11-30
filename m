Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB7B606A32A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jq53+4Ut;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IZLrurT0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C60C606DE;
	Mon, 30 Nov 2026 09:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QwACtxJQnvSd; Mon, 30 Nov 2026 09:59:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B873606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032765;
	b=fNJjhtYaOXgZVcJDw8SwCMqiQYcFD7Aw/wxVtOEW6GsmJA8M4S8eqA/WVY6J0WuPGv9J
	 PbSLEZfu2osvsnSXb3MuK2Y5YbCXO0Bh88P0VIYVr39oQcSZLLLHTuoHbuNmTZcW/6UBs
	 1rw/w2FjVpavOXdujl+W6bbglpitwvFXjrTaThwW+s/z5y4TpBAYtGLYvsvNrgAYbvvNi
	 9Y/kHkwhl28sjeuV11l5lpbDuqKvGMib8SzCT+2KV+0mE6AQfN+KOh9QNcAS8GU1zWQ/C
	 JPfV2C5BBhXWh6S5ik8ZuTId1LkwcXiX5bMm5QHpzczXt0xUdHZorzgA3vaLmsbt3Kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=PUgJiwQGCYhEPpp+aLR55tLpYvFgpCEM+k3/49awiJQ=;
	b=LtQPg4LxLUyDW3q1tEAABr8LVDD1/nBFB6Shf1Y8qZuESzoUu6QJ12YTHqIGseieCtW5
	 pflv9u2N15NFOdad2HcyDmXOJ7Ni+JJgJ1RLd6lhPARrEJGWtNM4hyl4dtyLMLHWtnNkt
	 1C4vwA0h6xNHhG2nV7Dr2iXQX6YZb7qAEdVJCkOk6FLniSCjRdN2QjXGXflPU6N1itoqu
	 HizrVsbAPRLUw9PCZ+ug3y1JgpvcB/qGBbrDwvgCsr9yhQAw0YTGA58jRp4fzP5F85lnq
	 ysRNrUdDoKfyptHcgSo6BKJtkK/aK+zof11O93sVgnNZJlJpZK2aFZTt4CQRS9O9qjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032765;
	bh=PUgJiwQGCYhEPpp+aLR55tLpYvFgpCEM+k3/49awiJQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jq53+4Utp9oNFye9FGj0iDODv0hEqtuUiYD1/lv/2KHDp7UQxX2znDU9ugBWio0lu
	 s6O5IhNJIm7lRFO9JB9PrhUzXlxQrV9DMDuwRzJ1bUq4YUWmNBmI4J4a+Lz/uB3oTB
	 EMov9/emOQWQhdPo+0S+uY5o5eJLEuqnnStYODP37ULPw4h9f/28OK79XMOSgMo0Nd
	 BtIiigRLHhmGtSKI29E/LlEqWQUcMqBoQmJh+LEdAg+XyXeLkhOnI0OBMCbf+vQRGI
	 SftVBsQx+Bceqlr+Itj59l1l4zlPylXT4ZGL1GPbmz4UXnwkGsU/RZsS7FcMtMhZ09
	 kKd5NaEq2TF0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B873606CB;
	Mon, 30 Nov 2026 09:59:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 12DF9373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED92240064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1AZzOeMjiVjF for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0338540072
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IZLrurT0
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0338540072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA2xu4yS; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=ZLUXEGLIJqQ/rWIGkj3R7+4cpWiiEgTSVw0jdk3wMGQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=IZLrurT0arHY/GYrHDHm7AQBVBf7qBHwOan+8Sdyl8eN3xhvzDcQGTlEyU0/4O0Ui
 lZNLDTlR/VvqoJ6DjtFBy0SPNPu3e4/PzauhSPXTWKVcGO52OvtJ43tRhfQnOBFLnM
 Mnk5L7gAh4/nB3CI5GMPvFuX0FCplyu/n6TOEYeWjpstJsm62pFBOicgyI78VgC/ch
 eDkUmKAI8SKVks2BJDf/GBjg7Gjw59XjJurYWvV9rA8A30jXHbCEkaymEaeUi2s75C
 lah+c7IN6LTzD5v2HzifsrKGRpmmveSlVj6LjRoljPy/Nq7lq13BpdL07TIYxB65/R
 lqT3X562WfkKw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:49 +0100
Message-ID: <20261130095900.2656857-16-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 35/46] board/qemu/aarch64-sbsa: fix genimage.cfg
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                  | 1 -
 board/qemu/aarch64-sbsa/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 466c2f81a4..fcfaeaab64 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -39,7 +39,6 @@ board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-sp
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
-board/qemu/aarch64-sbsa/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/arm-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/loongarch64-virt-efi/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/qemu/aarch64-sbsa/genimage.cfg b/board/qemu/aarch64-sbsa/genimage.cfg
index e7ac7f2ee1..d5daa5fbac 100644
--- a/board/qemu/aarch64-sbsa/genimage.cfg
+++ b/board/qemu/aarch64-sbsa/genimage.cfg
@@ -25,7 +25,7 @@ image disk.img {
 	}
 
 	partition root {
-		partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae
+		partition-type-uuid = root-arm64
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
