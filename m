Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93219606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 18:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GmeBSGi0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nV/Qdm9C
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6324740794;
	Mon,  7 Dec 2026 18:12:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D3bkCrcBykMt; Mon,  7 Dec 2026 18:12:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3FFC407EC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667158;
	b=BiMnwyVt0nmGplMJ7FcNdQAMKtygsd9DpAcc6PC6BMRHKi1NFDe1kBdH8myBiS88BWnt
	 efmjvYdnnOm5z8k7wt8UUATkVE36dgKzQvFmKFSQ3TW1MPFaAFA1g+TA3YOi7ngiVA/am
	 wMcGR/rR18nt6+yGBH1CRtEcC5fN+Vzmq3j3zO6RcKjax56SkQUD90ZAkh9Uqbg9YjPZy
	 ihxIKBwQuDIvZwz4jBQcXmu8UEs/hzPtT9i+Vwz6zQUxyT/A+FDLWQryx2AK6J/CQbCNo
	 7ustXYBaIrk5CsQobrBV9XelZayWHt9NGanofNYCRx1wzS8tEVRmizn+AYNSWvUMmWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OoMavkA8Mm8sS4ErFNR5FOwZ2wQt8Z1we5uEBYSgc6c=;
	b=HsIwdQMvqKqdoMZbyR34CGctSxBaVtBlnG7FRh/uo0Lk28jx3hpKmqC5PHAf82TFom5I
	 8XQ0m7Uc6etBltmoHEVLUNwhbhL+lR+Miu7dzWUbCS3UvPV+RD3GmjfXKdz+cDRCEZe/r
	 rynov2mw1W43SVzX/rNZR8tAi7qqE0LVUkXPgXT6BbyrRPtgcltoM7KJJ0tXc84A8SOui
	 PceQdNCS3ef6ayMaG2ZDr4XI9+3rvOufGm+Lv2/B/cMTf1XNSPzJdIxCwZDdyYHJP560H
	 A1TRMIecLyIcfdpRwtVYxIbt2jRsIvHB/7W24AwYJ1F/S3IvWw+1nf9uUtjNEzBi2lA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nV/Qdm9C";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796667158;
	bh=OoMavkA8Mm8sS4ErFNR5FOwZ2wQt8Z1we5uEBYSgc6c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GmeBSGi0yfNaRexKR4NeqkTnG4LT6cD9HmGZFwI0HK2l5e9MCWGvqFnSv8DLWuuii
	 JDGYF59x7jIjWpw7RlsTsR+sEOfAazgLfKJZvdxt+NKyp+vT2p0FkdGqcPRfMDhgbb
	 ECGB4s9TTCrKbgA1SXNUSuCAYeClmFYS+kWYUpUJkKOvPY+7ab8FgkFm8HHi0jgjPL
	 7OappI+qv54jXt64zwBfakUq9dOPA1W8flXxN2bfh6L4W2A88WJSbrV52uflHqHdjr
	 9XpmWOwkldxTxmXetOepMCmw2u9cL/FydzW7lc+V8MQRdIkQglQLNURsdx6L7noL0E
	 ED3bpJpr8nzPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3FFC407EC;
	Mon,  7 Dec 2026 18:12:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D6656158
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD1634062A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XKmBeoL3M1J4 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 18:12:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE7A54052D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nV/Qdm9C
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE7A54052D
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so2156320f8f.3
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 10:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667149; x=1797271949; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kVfEAg8ljfiEXw2QGdfsnlAze+fAzkUZCkJwodCt+7Q=;
 b=nV/Qdm9CPkMEreY5EktBVym1oiu8XvCVJpSbvQolhtViK6L6rfKhgr436dtNFzoSuM
 dESkJUcMn+klnOdsLThBlQLV9LBaySeXIrqP8p6cBrBNv0XpcMnqcwlhp6W082WT/XHI
 RJihvz30toi6jlf6ekOCBYUCYuu5Gx2bYr1i+V7UDbzKAXz5ZgK//IiVRxb5Z1+0hDJg
 dqIi1SkNIDZfXTS6nesGl+XWph90FdoPjRsZa9C/VcFJynipobBO0h/PcHEgqtPMkrYb
 uNiLz0AHyWPVAlsxUTC8kcxWjqtESLvvrGyYOLpCTg0Mw21t2/eEhnQXnQ+90WfYhPhn
 a/zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667149; x=1797271949;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kVfEAg8ljfiEXw2QGdfsnlAze+fAzkUZCkJwodCt+7Q=;
 b=Gf30d1wH4doPndYCtND01RNMjPFWlQ2XFSoagjuGLxLf7L8ZnKLpLGLLRV88+rMamo
 nN0p9c7hBGx03oH3KeXzFggtbw3FbkOMKEC4i/aKHqGLmXDWsmam9Vsrlp6aahReAmH2
 Y61dMKzl/AK3r7rUs8vLfBmCtXDs6j6vHVswD2cC43fNzU+x9p8YlYmE2nJz/Q9rRXBg
 LpV/dCdK8Y744KAq7Z48MYi9lO+CYTIE4IYHjCBO5mHd0uslgvtKNGRcaVUjulmkBxRA
 DJtpcEaITDwCTm6RLk9N6Jz7qKfOitx7rKetA9qmtf8RaW46QBIO2K5LqbNShImsf9SD
 xmtA==
X-Gm-Message-State: AB4q+uGGW2q+8Ia5eq1jsgDuKykdo6TS/MZmcIf/rMoeKI/etYr06TNp
 ZnAdtrUMB0dFuY16oDcxW3D8p74bw3a6h5X80F0spl2sLRT1o0uesnpxl3e+b3ij
X-Gm-Gg: AZFdTZd1Q4zxac65IFzFDHzP1teCDwXUgqPdxltqkMiSZSikAd8nBuIBOeDGIUfD/1v
 d1cPTOCU1F8+c+Q0jewzutIVZCwSA+j0609BGLWwDJ/MfLtzQnuVNYZycFqCjFQUF6iXKhdUIR+
 A3jRBaFjvYRBeCRMkbor3NuHL3utc+r5B2CQ8YEBWi6KLmKwdEtPHMc7jmqzVOhAUi2ZxzM244r
 X1y33GbEZOrIMAYpYnYHpbvsN8n6Ffutc8DUacC8OjtJsrDYnzm27J6EGlU9iP3QkJ82sa6SZl7
 b9NqNJLvN0M5XQketNmiVDf1JgvdrEcDxjR1AuxqFOvgxs3XLIw7+JIUW51wBkBEo9mLTI/oi77
 z5DI8hxdf3LWqcVJPPgGbgCHu2zvKTWuUS90CpolAVjmFHKqHJQeAKiYxcwxu4iEze+wHlBl3ft
 EmY7ZJsWx6go7PEDOVb0CJJjNGbaZSm3manYaUHdN8dQMTYYNQw4N200ZU/5Q99rZq1r2gT/Q8A
 INYrK5/Pgd1rmFaxpHm5Q2101jnlVaviWrRmMxVRCc+PyvtxjSvAuRjntyUtaMlKYeOSadEA4dC
 6KD9GJtSDjEI4R1lryxlQfy6eTFqvp9JxmgwTwpPTjcLVgrxWlU=
X-Received: by 2002:a05:6000:24c1:b0:48d:f95e:6e8 with SMTP id
 ffacd0b85a97d-4d1e291c317mr23669278f8f.1.1796667149401; 
 Mon, 07 Dec 2026 10:12:29 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm25331734f8f.49.2026.12.07.10.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:12:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Jean-Paul Etienne <fractalclone@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon,  7 Dec 2026 19:12:23 +0100
Message-ID: <20261207181225.199487-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/4] package/rockchip-rkbin: add a USB loader
 option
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flashing the storage of a Rockchip board in USB download (maskrom)
mode requires a USB loader, made of the DDR initialization and USB
plug binaries from rkbin.

Add an option to pack such a USB loader with rkdeveloptool, which it
selects, from a boot merger configuration file of rkbin (e.g.
RKBOOT/RV1106MINIALL.ini), and copy it to the images directory, to be
used with rkdeveloptool.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/rockchip-rkbin/Config.in         | 20 +++++++++++++++++++
 package/rockchip-rkbin/rockchip-rkbin.mk | 25 ++++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/package/rockchip-rkbin/Config.in b/package/rockchip-rkbin/Config.in
index 6c66acb7e6..58342782e3 100644
--- a/package/rockchip-rkbin/Config.in
+++ b/package/rockchip-rkbin/Config.in
@@ -24,4 +24,24 @@ config BR2_PACKAGE_ROCKCHIP_RKBIN_TEE_FILENAME
 	  Path to the TEE file inside the rkbin repository. The
 	  specified file will be copied and used by U-Boot as TEE.
 
+config BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER
+	bool "Rockchip USB loader"
+	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-rockchip-rkdeveloptool
+	select BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
+	help
+	  Pack a USB loader with rkdeveloptool and copy it to the
+	  images directory, to be used with rkdeveloptool in USB
+	  download (maskrom) mode.
+
+config BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI
+	string "Rockchip rkbin USB loader configuration file path"
+	depends on BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER
+	help
+	  Path to the boot merger configuration file inside the rkbin
+	  repository describing the USB loader, e.g.
+	  RKBOOT/RV1106MINIALL.ini.
+
+comment "Rockchip USB loader needs a toolchain w/ host gcc >= 4.9"
+	depends on !BR2_HOST_GCC_AT_LEAST_4_9
+
 endif # BR2_PACKAGE_ROCKCHIP_RKBIN
diff --git a/package/rockchip-rkbin/rockchip-rkbin.mk b/package/rockchip-rkbin/rockchip-rkbin.mk
index 7d1459128e..ccff459e6f 100644
--- a/package/rockchip-rkbin/rockchip-rkbin.mk
+++ b/package/rockchip-rkbin/rockchip-rkbin.mk
@@ -16,6 +16,30 @@ ROCKCHIP_RKBIN_INSTALL_TARGET = NO
 ROCKCHIP_RKBIN_BL31_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_BL31_FILENAME))
 ROCKCHIP_RKBIN_TPL_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_TPL_FILENAME))
 ROCKCHIP_RKBIN_TEE_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_TEE_FILENAME))
+ROCKCHIP_RKBIN_USB_LOADER_INI = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI))
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER),y)
+ifeq ($(BR_BUILDING),y)
+ifeq ($(ROCKCHIP_RKBIN_USB_LOADER_INI),)
+$(error No USB loader configuration file, check BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI)
+endif
+endif
+
+ROCKCHIP_RKBIN_DEPENDENCIES += host-rockchip-rkdeveloptool
+
+# rkdeveloptool reads config.ini from the current directory, with the
+# paths of the binaries relative to the rkbin repository
+define ROCKCHIP_RKBIN_BUILD_CMDS
+	mkdir -p $(@D)/usb-loader
+	ln -sf ../bin $(@D)/usb-loader/bin
+	cp $(@D)/$(ROCKCHIP_RKBIN_USB_LOADER_INI) $(@D)/usb-loader/config.ini
+	cd $(@D)/usb-loader && $(HOST_DIR)/bin/rkdeveloptool pack
+endef
+
+define ROCKCHIP_RKBIN_INSTALL_USB_LOADER
+	$(INSTALL) -m 0644 -t $(BINARIES_DIR) $(@D)/usb-loader/*.bin
+endef
+endif
 
 define ROCKCHIP_RKBIN_INSTALL_IMAGES_CMDS
 	$(foreach f, \
@@ -25,6 +49,7 @@ define ROCKCHIP_RKBIN_INSTALL_IMAGES_CMDS
 		, \
 		$(INSTALL) -D -m 0644 -t $(BINARIES_DIR) $(@D)/$(f)
 	)
+	$(ROCKCHIP_RKBIN_INSTALL_USB_LOADER)
 endef
 
 $(eval $(generic-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
