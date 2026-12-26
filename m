Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7EA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tJdzU9vm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOqPYvtI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F04CC40AD4;
	Sat, 26 Dec 2026 18:24:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qp_9SjX05ZPI; Sat, 26 Dec 2026 18:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1F7E440AB5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309466;
	b=GYuYKaAiKEMeuVOUd4kbZfEzDjfRbD/u7hhkZTQjOMa7K+Ztn06zLHXqrWdrCHzQRHRv
	 7HCcfadGcKbu4I72+sOjmR7zGeOKUZT1v3/FhLTMjd5zhfQbKc+C4+cpfROk49MdtRMnM
	 gkF1Z/a6fLT1IJGfBfDucvG/8iEzKYyNYRJoVyp9c8iwdOoGoJ96ijxFId6ZQkeHWOW3/
	 g55X2BLPP0IhQgDItk+OZODmNezY/Vma+xttDERBgNiKjNLAzRkr15i4qksKepPDaY9K2
	 5B/0HchAxRMbidad5+Ghp0fr6jy/JaeOkYeYT1Ymmrgwjl04AgfrOeckaPdZSFgoclA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ns9gNZynWFGvzDmBNTPyjdwR5PZFw2PB1ldHWUjCpyo=;
	b=ZaynvPs+PfAiRU8FTsFLxPHFsPouS3vfqg7vPSvHt/WaL494K+k5D8HmhDPaI+bODdke
	 3HogPMyMG+K/DcOsZiZwvnB5nFgcz52NK8sxtQK7WIg/QMouAlerasKq5QtCKg1+K6c2O
	 W3Zf8BQr0Wwvm+VDFI2KvSPCzq4UaBjvSHB8F8I/62jwYi9m2EwbOSYvxmjT68UWfszU8
	 zITCdqrvIV7nUnRJMKh+FTp0avAOOa4BvYVI67JbKXvN5U+uvzZeZ+LG0iz+DSaMyA8c8
	 JgoKqOpRuz9nFQjWFgFqwO3aeJty2wctsGHIRnNiOaXUjDZ1tnKspYSKMQ4JIhba1Yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309466;
	bh=ns9gNZynWFGvzDmBNTPyjdwR5PZFw2PB1ldHWUjCpyo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=tJdzU9vmJSNVq4EuZg3e7kG0ycUFhd6s+6x3KxuKqUM8n66X5dLq9A54wWe26trA6
	 EhmXlaDyKfuHkE0tv8tlCmBTxQIIx/q3FjXVPYMXwAY88Mv71U4o+wNA6db3rbJaYK
	 QhLk3DqzOAPJdgTKOv4tKpdwM4ZAe74hK+vuUJw04gEzbPxndxx+8R5RJ8N+hQoKEE
	 i2XbwkiLAG0BsJkA11iusD/g7Jvt93RUDl/2ZD8/WwOFruOm1SE8nH9dDYzByTMx05
	 LssEMUmkSJcQgChGHOdn0319CDkjfa4McqPkLuf+LClF60j7tdEYq6TvtLs1yH9yqu
	 utsFbSZ8nl1vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F7E440AB5;
	Sat, 26 Dec 2026 18:24:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 502E322B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 35DE4400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1K1YFpXTYc-g for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 33E304004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IOqPYvtI
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 33E304004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:21 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso3058087f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309460; x=1798914260; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0J/FgpF6Jsf+FAAf6ubkP2o55OfcYYVJbJ5IczJ69dE=;
 b=IOqPYvtIbjN6xlB7526+1OkpstsbySfWw5c6OoQuUeBFTFoiJEw5q0MgFiqEi4xOPZ
 vkRWXBkZKi6XlIG1F1C+WNaqiSW8YWF3jVgt2QEaXzHp0BVpQNCjuSzUQRepoFJOHZa5
 pi0o8Gk28Req/J27rVEstHA3UaI7Hl/jD1VebtmJWrJM+4uuNruRybiQTLaZ1T5eDZVZ
 N/S/FLah/0xt78OiDfcZXIWQAi2F4OuZg9034euIj00QqrEiKn6IXhaX5IlbyR80gK1G
 UKoprz8qQiWUy15cyWjnE5F+XGmYmlyeQLX3NwhH0gxQbwRhMy91DCRrzCULPJrXI4WK
 RTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309460; x=1798914260;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0J/FgpF6Jsf+FAAf6ubkP2o55OfcYYVJbJ5IczJ69dE=;
 b=B/Q0aw7Ro0qnhnzeLmASNawasSknoSzFm9IKJ2g2l1QejrXMN4hHZM54vBqGFIICdz
 ZK9cCxw6DswJoroLeRkbwibswneX1mW0Byqn/EBahU7zcVQzjwwQVgN+RlFaJbHarXx+
 7ueoaTKkITMVubX2lcAbn7iRqjzay24XkzvgKP5y7UvtCVMJhH5I/TA0BTiJBR2cRsS8
 i1GqU2I/u0YGz/l5yvJ27T5odjs+tDS0y3JE/KcQVxrLRl5Wqh4Q8HMRak1TmCnO2j1C
 D1sV6Z5AQy6pdey0FXlT3N8L6MIZu9AYRa7dRGCfDE5Pp42XhRASonNVO0tJubMII/Ok
 nqiQ==
X-Gm-Message-State: AB4q+uF0z8lnTsGNfB/b3IzYVaBpOIo9aKHtn79zrVkb2MD/PJOJvyO7
 HyLvUMpsLhdC+llQDXbl8FH4z1l508sVlzwsnmnFosXx3qEoMR3r+Agk0MWMD5gv
X-Gm-Gg: AZFdTZfbhGMikJoM6EFmP5mso7Zci2tKJcC71oRwkfqV+GFrO21fgL4OOpUCVaDOIis
 5ScOd1JO6j256ByhmVRJkBducWlEVWS90pt2GiKq7rHlv3mZ5vDnKC5JvaLlhvBJg8QVPypLy5g
 d7Iwf8t0jJNpb0/Ya4fdrnRCZK0TFfMk0dOmQ0a1NyTE2mh1kxDF1lRvJU38IIHgT3ax0NtimQL
 YGBg+j4+cY0CjZThUcsHo+n+N2nGsQA7N0v2CHUp17o6LVWItmUQQ074NZpefa8LmZjQ+hJDo6L
 0Nied9CoDh+jspjTpoG87TobPtsDcjoZBGpiALl/IkopQMQrxOq7rEGQ939XHvWZeOhzsoHpBi4
 2GCcdnbY1SQi7CPwyyOs+lf8r7B1JgTeLqdBwTDLVE4AqtEcqbRTp5villfemDXgIHVDCBT1NZm
 tke87o7hUiIR6/9cahyrUG1L0XXuz0yX98yYoAdPfxYYAbJfsIwFE/q3mTCj6HWT4yUYDBvXcvp
 Oye1yokbR5tiotQER2Acu/u9LmzkJVjftoncic9tU17RHIRNyDnRd6QIWIAXGFKKi8QIZojCxsv
 L77WAT5pPdLvcRqvg5tpxDYmsbDxbHQzRDcsL9kKZA/JO3Ql9K8vC/dc8MxOvX4CU0qtO+IJkQ=
 =
X-Received: by 2002:a05:6000:260e:b0:4f1:3775:15d6 with SMTP id
 ffacd0b85a97d-4f13775189cmr24629948f8f.10.1798309460068; 
 Sat, 26 Dec 2026 10:24:20 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:31 +0100
Message-ID: <20261226182332.679010-18-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 18/19] configs/sipeed_licheepi_zero: remove
 the Wi-Fi packages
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

The board has no Wi-Fi, and the kernel has no Wi-Fi driver.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- add the Reviewed-by tag

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-19-angelo.compagnucci@gmail.com/

 configs/sipeed_licheepi_zero_defconfig | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/configs/sipeed_licheepi_zero_defconfig b/configs/sipeed_licheepi_zero_defconfig
index 0c60a5c763..8e83c5c1fe 100644
--- a/configs/sipeed_licheepi_zero_defconfig
+++ b/configs/sipeed_licheepi_zero_defconfig
@@ -18,10 +18,6 @@ BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.43"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun8i-v3s-licheepi-zero allwinner/sun8i-v3s-licheepi-zero-dock"
-BR2_PACKAGE_LINUX_FIRMWARE=y
-BR2_PACKAGE_LINUX_FIRMWARE_RTL_87XX=y
-BR2_PACKAGE_WPA_SUPPLICANT=y
-BR2_PACKAGE_WPA_SUPPLICANT_AUTOSCAN=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
