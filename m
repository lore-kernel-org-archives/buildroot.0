Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D394D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CMUx8aDf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KNzd6weH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A59D540CE1;
	Thu, 24 Dec 2026 08:06:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GhN9kHTrtVBl; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B88DD40CE2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099596;
	b=PY0ml5cy2OPKRjrSbm9BUyxClzUTlB5OhlLhaMPMqYqor5FJelGTs98eku6HW6PFyH+O
	 O5Vuo0jIOjqSYckr7SPChwTXUwErqKgGZlsdnsqAnvtbnXSSFHJudQRuEN/m5T6RVSjgc
	 sBt8TjhF1XnWvPa4Ccu8mYjsD2pQsp9Tb4zChfQJVzNUqN2Kz681AASIiZlTzVBk9Gaf7
	 +83e5ZhFp/ARo2xBG3zedBaF0yfNkXnDS/GZGjE2iIqtguKAZtYadE3yqC71S/MTPTwh4
	 2aCetsIwNTdFhRPEUqV5dvL0g/RAgHmHBkQ+afW4yRa5ycClM6cwy4HPwKjBnXihIqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5KhmXUIHs1KdKp61Ip8oPMv62r1IrVsjqvgd4oehiRc=;
	b=MD8glDnPNysQ9JO5w4vuT1gYhB9prPCUQKGoY3w0Av6ITGG2VBGk5eeLD9aLzzV+GpJw
	 VP246JJF6zpKmBOTxL74ZfYZIXWVpXNiLPzc5KImz3KwN+O4fh9MSoupNKiMUdUdjncyt
	 l96ws2xG/h7KVzN/N9xT2KMNUvO+zporNEBlQzcirFstSJMZ0RwiZw8AIL2UR/gm9HfpN
	 a2CDEmGmCVvOAjeZkXwPS3dydKwkwQuM7Mme10KNdyO0GMsXcDut4QG0ocAMuqXcCwgs6
	 /zGxVzpxpFrT2Ih31nYKjnlW6hoWVnVW+4h1DjbtCg4ZPxq+yQ6jkK5Zb1jVc4135Pw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798099596;
	bh=5KhmXUIHs1KdKp61Ip8oPMv62r1IrVsjqvgd4oehiRc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CMUx8aDf/gp2vYNAFfi5MPUxRNIwdUQ22ESi7Fk75MkW3qts97hiH1BdA/eO4rhE4
	 olerg7qulsLzVrCph873XgygiuufDsTqLmG/ILk1A9OVxd0K5JNmLylkqQnk7vSA9S
	 EOp1DxX+yK41UgjBeH2t9I1defLqpWvJI52mauYUOHh9jc+RI6Eifqo/khUSFY38yk
	 /qkGvdYvp9s5DePkXJ3MmO5J93lvFkg3XPJ1MqB4jlt25p7NAJr94nw5N7MdvlXCUa
	 9AuOePcMvm9lCfHu877mcDzsdoCLPe7ziqpOBeI6ORWOGaiiwBKeWqOXWl9btOi5Uu
	 7lQFfdmJy7UEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B88DD40CE2;
	Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F11063A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E224A606EB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pv9faGu_r3wX for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:06:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 45084606A8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KNzd6weH
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 45084606A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:33 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdqIxFYmT6VShgdqJxmZ93; Thu, 24 Dec 2026 09:06:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798099591; bh=b6hv5cf9lc4BsrniU5aOP9gImH8jh2A/aANjPtiinS4=;
 h=From:To:Subject:Date:MIME-Version;
 b=KNzd6weHNUHdW8h35bL1hCLYXCZ502PNIxJSF+maE7zlq6mcbW/5jYSmyWHZvCTz5
 OGRjwuM8aIMub0rC69DYw0xDPmrM7IOqSt0vpsseRoS71WKzVsMbVHubmSJnGmapVn
 uSFvMCDCV5idAxx+2gK14aQZvIjunrYvAZ/02wHOlSgLTV3zvb7l0f88xUm6VVoOHW
 4zN+oYvGBKykMGrHW1PF8q7o+5eOPCg38LVLpFDtbB9K3l/OUYUuhiICL1kObUifXX
 lMO/sg679Hid367vkIlU3btGMhMkryoVkUeZHAk7YDpfRCT95/oRFNyP91jbmtOoUC
 4JIJPcVOp3nkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 09:06:27 +0100
Message-ID: <20261224080630.1883925-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
References: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK/DxJ60DZ2OzYBHClSxt3IUd+T6HBJKQ9y2r9o7VUWoW1zy0fBLzkGP9ALTZqeDjKYm3kshH76p+Hg5ozp3cm1V61XsfhrNhZYFkWFVdtIdY/x1JkeP
 Y9sjkVdAHUU/FlXJkNFA6LcLzCwSdQQIA21jtUy0alPGVMrMi2hHLCr9JNMuBTT3uT1v/v99EcQmk2ODjmGOHhw+UGPj/KeUu5irTELD5IuLhyrwLVNaShxH
 7k3mMitORyfrI0YRnp0ViSmY5oeR+AQulcHYISeK74Q=
Subject: [Buildroot] [PATCH 2/3] package/sunxi-mali-utgard-driver: disable
 lima in the kernel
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The lima driver of the mainline kernel supports the same Mali-400 GPU as
sunxi-mali-utgard-driver, and both match the "arm,mali-400" device tree
compatible string. sunxi_defconfig enables lima since Linux 5.9, and
when lima gets the GPU the Mali driver fails to load.

The A20-OLinuXino-LIME and LIME2 defconfigs already disable it with a
kernel configuration fragment, but any other configuration has to do the
same by hand. So disable CONFIG_DRM_LIMA from the package.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk b/package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk
index 25f7400c30..fc8b17a86d 100644
--- a/package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk
+++ b/package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk
@@ -35,6 +35,7 @@ define SUNXI_MALI_UTGARD_DRIVER_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_CMA)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_DMA_CMA)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_DRM_FBDEV_LEAK_PHYS_SMEM)
+	$(call KCONFIG_DISABLE_OPT,CONFIG_DRM_LIMA)
 endef
 
 $(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
