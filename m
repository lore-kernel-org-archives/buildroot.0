Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943EC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hHfiYJV+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTmDqsmd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DFCB80BFF;
	Sat, 26 Dec 2026 16:39:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pe1uhGcRPMnf; Sat, 26 Dec 2026 16:39:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8B83B80C79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303163;
	b=oxbFY/R69bNi4e2qAbIJrRfCPZadfaDpGy8z52DrWo+6JjaWoDCP/6UZVv4N4xmMDHPB
	 uY4Z9mmS+dZgE6a5nBtfMlI2hiR1wOjhxoWLh8LujAvL6FVSZbTtdW3Zc3XNovpjn362f
	 7e6GErAmDlfeQ4v6/SkLPPE21WTVScEXatSQ5AMPkC69mGjnxnSLQeNDSax9bIBgCZfAN
	 iwp6OgKCfPCQrNy4Bwky41LwxFSA0hT2TQBkt8fSf7eLe5m9Hk6X728h+f4kPRU4w660r
	 STStBR9yAkRPyA8OXdn/DT+Dh4soGQ7MHod2BavuAbDqLZHLK8P80KCwy9AJNWwCGiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CZJJrZxv+Wfn/9/6pfboR9VmJPQOvHHD/SO2v/Vh+E4=;
	b=B+VmmAO73ASZnAIChNkuv1k1JgOkBaFi+t8FFyz/Yf4xvVcoAc1ykZl/PJO66+42F9kT
	 lUlP1TcNGQ0h79KQLNaO0/61O7Rvxw3FTczsUh8dJte1LZpY7uL9F90lScc5HZRlgQv0Z
	 WsWSlPUuYKAfkMVnOV/PupiRhuue84sPUR8NbKWstccH13lLnV7EWU0I7enSqtl8j85e7
	 e7L2DKThWIU1ovbgG2pzwEtbtpKELxyh7Opj3Hw5H9lKoDH5nUZgu0utQcDWKtxv1jxIS
	 XH0K5SSH85jEYS7UhN9mkrjDPk6s8G+JCNswCLsLeu+Af3AM0LusM106J6s5rKtGQLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTmDqsmd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303163;
	bh=CZJJrZxv+Wfn/9/6pfboR9VmJPQOvHHD/SO2v/Vh+E4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=hHfiYJV+WzYThsSV+90Sm9QyR0K9bUwKZZgCZNrAEMGlzpfIxydeABhQtE3I0Il4A
	 EZWlTDW7vMRpi363IrREh+KLcvfUVdItsKaODL3kG6U2u2hB5rG9YCp80EXhI9hWQt
	 CYJ8C3nOv2Oo2mRa6Afgz4Q5ixJvTmfBjdbgtHxh7rA/76yr1mDwKue++F2hzUpMMG
	 4/6kJ/Qkh5O7M5ASOi72mAZIpeu7jjTvtvqheuLzm/KbZ76aypNN0R5BYtW9fVzOES
	 2eU8h2QH2x27f+PmDE8yvVBpAjmXqxY4FfoxJWWzlh1Yj4vHwI1wD3olrdcpIdQ1VR
	 aj6O5HeMn8X6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B83B80C79;
	Sat, 26 Dec 2026 16:39:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BFF9266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 602C080BEA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4MRKr0myoOOF for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 477C980E8E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iTmDqsmd
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 477C980E8E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:17 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so29979445e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303156; x=1798907956; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6uA6QiyQWoBjnBWxH5zqooUygMi4nFLvru1kAX9n+d8=;
 b=iTmDqsmdprwcemqU9yOSq2qvv7hIW4mXwsvkKUySarv2+9xUITox3czGbDe0BZasXW
 2gxw01kx1c+LMZDegq5mZkJ7lYwRc8UeVOanUfF4X4Vk9zZJ8wJHMNHMvnRbehZ4w65B
 k8/hKpFbsYxKVIe70v7LqwYiI/sSqRgJy2qWeWco31ONRx37ct3+8aksO3d6IdWgIXzX
 vaeQuj+Ki4pAsnzbjV3xye/iP21b5EP2tFQP5EULKnm79xkWa0Q0TyhHfzIEnmAZlsgY
 8sOgvM0dN7wX9235wsjNAJd/veuQlAumq13CxJBrjWOd8FwFMf0jToVkNhQ393b55q1h
 AkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303156; x=1798907956;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6uA6QiyQWoBjnBWxH5zqooUygMi4nFLvru1kAX9n+d8=;
 b=z01lwEzx86QznEPbaSJ8NciTc6kcJqCmZUDlwD8QEOoT0Vah5vskUgX3z/A51CKwuC
 Jy3oK5Wi+i+IkdAnQO1SzxFW1lVUNVh4wVAJoI7Si9K6ERaRRo01jCh6QZ1chpYxDsCI
 K6BkJptFawviZQhzgxy/ahyNyqFIbsZ/PzG3eH9Okich1vGkBewV2DRXFkiBIP4WMPmW
 miWIoRXP8CXsrwrICjcoi06L2LVE6OBJeeEal5LPkzt0FaXzHX3iPgj2CvQnRQVQE8y/
 bSYrGGoFq1oc3kBAyLBkojyd0tSxzK/N7eBJpTZZ/1reyk34ecU/pw0sQHO7Vbp4xZnP
 69Ng==
X-Gm-Message-State: AB4q+uHtmN5iuIhzgeFSZbG4nRZdNXKVli4D5OW8wQ6v46kCVROMfQtB
 URJGNtfwUc4U2ya3GvR1tk82Z27HavnkGPC38fYbL/OVb+b0w9Nuq1at2P/Kb1Yr
X-Gm-Gg: AZFdTZcznb25fZojulFVU2kxrzXgMfvpHFpZykQOsNo29HtzkJ6en3DeF+mTN+uVc72
 Edb1XLBYYLSf8jigIIc+exxh3xJU5EPERlfIz8bQ8H+6N4CPOiCxEXoBPY2Ruspwl092oh0hGxU
 vkVujwDt0E9Q4PGIIsPa45OPpdmomDd65+ldFMDuzJXISFw52rO2edskd4UFrtsiHg1JDPX79V/
 Zh4abdJk+rLXzp7krXOfKN1XzlbQZ0VhU06D4UxFYMKtXGBgeiZv5CoaIXpi1c0BDvMv5MLsC7U
 CIsbLuqTs/omLobRdjekT0r/5MyLbBXimhfsRw9YfD00ciRL9SHQ9TXYFo3JmldiO+sge6sjDO+
 LKtAqFz+p5l0ZoIFkx4AkfbC0JQXfbYw7EWGGeE7qVZmiLEDRohzlaR9grN1IdJmzBy3pDR+ip7
 jk67newDamci4vMZaEP8vgaziLV+SdstGHsT2bgmobOvpAb3hbILXofKBXYfAeueTlzYmS9djQp
 3uLLN3cz1xHAIEGB4/3DvgtinTICgPFdgor+ieqpmLACBKNHJ5Shr4Qq2djeRv51BDWzSHAkv9d
 ba51dpsfChpDJjLh1fLH9GiuQDPBKkG/hX0wSPxYYplhMCAnN/7BNKW6X6gxwC6yUodGEMPj
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bdcf895cacmr244500015e9.9.1798303156128; 
 Sat, 26 Dec 2026 08:39:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:37 +0100
Message-ID: <20261226163840.397707-17-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 16/19] configs/sipeed_licheepi_4a: bump Linux to
 7.3.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
board.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - configs/sipeed_licheepi_4a: fix OpenSBI with gcc 15

Not run on the real board, a test is welcome.

 board/sipeed/licheepi_4a/patches/linux/linux.hash | 4 ++--
 configs/sipeed_licheepi_4a_defconfig              | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/board/sipeed/licheepi_4a/patches/linux/linux.hash b/board/sipeed/licheepi_4a/patches/linux/linux.hash
index 7835000bc9..5fd3ade857 100644
--- a/board/sipeed/licheepi_4a/patches/linux/linux.hash
+++ b/board/sipeed/licheepi_4a/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  beb902a5f69d9e57710112203db38111dad6d30556ea8ce389284c8077fe944d  linux-6.12.18.tar.xz
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  8113b22d40f3b971283e134e5c666b3ad7f3874d9c1e9bbc0356ca3ff6cfc65e  linux-7.3.11.tar.xz
diff --git a/configs/sipeed_licheepi_4a_defconfig b/configs/sipeed_licheepi_4a_defconfig
index 602cd50e0b..a85bfbfb5a 100644
--- a/configs/sipeed_licheepi_4a_defconfig
+++ b/configs/sipeed_licheepi_4a_defconfig
@@ -1,7 +1,7 @@
 BR2_riscv=y
 BR2_RISCV_ISA_RVC=y
 BR2_RISCV_ISA_RVV=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_3=y
 BR2_GCC_VERSION_15_X=y
 BR2_GLOBAL_PATCH_DIR="board/sipeed/licheepi_4a/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
@@ -12,7 +12,7 @@ BR2_TARGET_GENERIC_GETTY_BAUDRATE_115200=y
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/sipeed/licheepi_4a/post-image.sh"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.18"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.11"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="thead/th1520-lichee-pi-4a"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
