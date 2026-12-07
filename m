Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C44606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 07:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZWc52I2/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=gjxBKr9b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F342E80BD2;
	Mon,  7 Dec 2026 07:58:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NJTv-cqzF9oT; Mon,  7 Dec 2026 07:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C8D180C95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630296;
	b=P/hPQqNcRRMbCQj89xSGpp2e9gQq4SSAvCBDlJqSsyNbeZrEpzqARtJUdUNBi6+5Qa4B
	 ezwE+3IPY6t3wToMzhaqRCcz5g5I3Mfh6wW5ZPV3hkcskYAQc78NzHChQzq2zp/iR4V7z
	 LZ8Goy9XL/PUAi4CCSQhm6eMKVvfXp7gx7Lu5h8uygend/NS58qbkCahrVcRGYAxL/RIz
	 FzB+Hx5HQdafJdUvWTDjO771EqVSEs4biIiz5gBybZXlQxwIEIEni/WED4pfrwMWMgUCq
	 /a9KWVh83W3cR5AyI+nvK7OIF2yVSbUU36W1lVd2l/pprIbX8j58qIm1SOUuSSuRFWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=l+PJn5lChL36KvkYK4cmNN8HElWe9+PcSF7wrR7obb8=;
	b=nkHHQqnulJPB7+TZO2M/Ru3yY58/W+VwyajXsQ7pY+uxUGVMRUUuUOumEa5CkBmZ2/oj
	 o4Vxgd6DxlhukUII2jIdsOpSyZv1J5U78f0j56Eqgd2XpT+Uz80jQ0WeEATT1JHutAKBV
	 rczc+Ui4wI0vgHHQyAuU3wxtFFZEw6zzisP0bl/IHva6vwU5fh9xpytt43rYcUAnTtDBX
	 Xey6DLh69ltyH3iiAD4U/tpnVeZ6OKaoqgUDle4r6EkiPVZvecTJTtcSOG+3pLYYVkYUc
	 PvEgvNDC2pyZaEv4zbH2bMjCJREfhFLD5Pd71eWRWb86h/yghzrTJUYiXtPYUiXOpMw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630296;
	bh=l+PJn5lChL36KvkYK4cmNN8HElWe9+PcSF7wrR7obb8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZWc52I2/nQadhroPTcpYSz5wpv4o1sUC7jWZaa7W/Uh9Gyy4HeXjUcy8ecu/OudoA
	 nTHnUwCIEvHiBCQL7UF1TPASXoEzwOjhxfKc2J7Kb56F+auzRyIdrebN4ZZxG6do/k
	 id5KA49A6iVcieLstccBIWuHg5PdH3GVdEZiQwqf2I1LqR007Ipfoq+F+HzM3VXRhB
	 Q1wEmD/1UKFVJ1QIWfm7Fw8R3DyEXr8xbDT2TN7ogrNBE1XVp2a5QatK91swSy+cdB
	 iMzKZoA0kEz81tAbpfTqgxnexMLDqR8YYF5JOTnDcYYW6MH9jdsj+VEgJHPDM2XT+3
	 1baG0QHnGQEow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C8D180C95;
	Mon,  7 Dec 2026 07:58:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E510B25C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:58:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E2FC74064B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:58:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lICUBIRBbDvA for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 07:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB2904064C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=gjxBKr9b
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB2904064C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:58:12 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so23022285e9.0
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 23:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796630291; x=1797235091;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DtighUMTGDGu6upfq1Ov+5ifK1v6YPZ3nSxoSr1oPgk=;
 b=gjxBKr9biM68qnIJT4/N7MKzkHlk4Jyj+uyIxffX7d6YF+O2ODGLNQskzjp0Kr+Zdz
 la76/eZtp25QDgBUOmMzeXNxmK9ivCo281XpI+qyxtz/n/xd1TwxcCaJvIqvMwreVTwY
 /KafTKe+5JD1JMrvwhWHylOEqIDCgNGUEv0Vg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630291; x=1797235091;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DtighUMTGDGu6upfq1Ov+5ifK1v6YPZ3nSxoSr1oPgk=;
 b=1WrQxlB68oIn4saAjpJHEYUhVgZgOJw30emqHG6EsxUPa6V1JIgo/KOFSIeAgPlFfg
 DlJa8zJex5x3ccnIe2e6TQwMfOERuMjfisJc/QKX4+BPykBdMGVLkQErHvzxSdTp5aN3
 uzNFXlI4Tuy0+gpbCrnrDmXF58vDSOSrGE3UxkyDY3oPnDOP+8MZ7XRND59H+j7PBiru
 GtLkvjLwBGlEK26HA0loanHubnB+rvdVhRo9CiR2P2AkzypLq59WdaVdHIm7gvUmGATs
 hQhNh3mvXpDHlkcjuKEntPmVX79qDIa95KhgP6GszVtrDue+H0t+uV/Po+UioixEUFrE
 Lh2w==
X-Gm-Message-State: APuU4Z+T1meWPl5NGILdUmQoVgMcoT7lyVJFr0SbDkff8pxM8ztLbslp
 AtBaZKnTEHkBS90fZw6Zm5fJ5+5QO/hejyhSYUjmR2VFgFnGhkI6NXjatwn6u5fK/ZtCNHNFzWx
 EVyx1
X-Gm-Gg: AZFdTZenBTfUCfBUMzfbrKx/5rjHoBTTopu29n1Lo+aVxJeiaBzrf/Bw8ziNpceWBJd
 dwX6o+/zb9IChArJjUvUKGoZ2gIpwtK9X8cCIz5JYIRVGrzK85BWBcTT5YFp7QcP4YE2uOkG2V4
 YW8Mvpx+vk9rKgIMKggdRbjZAzc95jdgiZp39hyxpBco3JAEK42g2l3NYCrNkWBqcMw7VygtwEA
 U5ESr/CSFDolvAzQMv5FFIsbMXmEN11SxzuqQXkdlez2wjVSxDuGPDfu+mk2QrSgETXi8MLXd+g
 uvAvUE7r5Kyzc8ivxptPDtC4+RGohtrND+hCdY8pvecTP/BK0wPK+nNZTUfxhNPJQxWijPsjfRX
 OAGG27QfvYsMlVHWHfBoHBIsm4oyUO1fNsZNaa2EEgJ/BZvq7DjubSTkhpOtWD/v1NZ0nc2Jfqj
 lJvGTmj9urGjRAsyZe6x6UC+BnVtxtghkl13YxF3veAqutcvxLjZLnjiqpZX9N12L0V/6Kiiluq
 zn73akF5j3ce71DU4upDyq6bQzpOBqCusE47wZ6ILzMUFt0jxQoJLgpEnfG0mZoE7qHlufCoDah
 h6k+GQEhtsAkhFYakhJBt6bJ7+y3hQc/AS7O7dqPh+gGLCbIVpdCI+T8khiecOqKP3A0ktHHn46
 aAUjsDf0ykWAuTuNkvXzd3xREl8iq6sXJriGtQC5FLMapxdu6siIdTBr677dE+wcldX6JjrKcyq
 b200xjz8HfSyyZDfXRl6vPgQ0fuQ==
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bbeb8b07ddmr177642975e9.18.1796630291239; 
 Sun, 06 Dec 2026 23:58:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm515412745e9.1.2026.12.06.23.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:58:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon,  7 Dec 2026 08:58:07 +0100
Message-ID: <20261207075807.2682058-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/ufs-utils: bump to version 8.14.13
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://github.com/SanDisk-Open-Source/ufs-utils/releases/tag/v8.14.13

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/ufs-utils/ufs-utils.hash | 2 +-
 package/ufs-utils/ufs-utils.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/ufs-utils/ufs-utils.hash b/package/ufs-utils/ufs-utils.hash
index 9f497633121f..4d090ebe3c46 100644
--- a/package/ufs-utils/ufs-utils.hash
+++ b/package/ufs-utils/ufs-utils.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  ccbeb98c8a83a95267a96e98600e8d41c6ee860f20ebc17be02c97376802e99a  ufs-utils-8.14.12.tar.gz
+sha256  df24cdb9d49ea29a3163c4e2df2bf6398e782d7e4f45327fb11b55ed757542d0  ufs-utils-8.14.13.tar.gz
 sha256  231f7edcc7352d7734a96eef0b8030f77982678c516876fcb81e25b32d68564c  COPYING
diff --git a/package/ufs-utils/ufs-utils.mk b/package/ufs-utils/ufs-utils.mk
index 5f805e559477..679c9dfddebe 100644
--- a/package/ufs-utils/ufs-utils.mk
+++ b/package/ufs-utils/ufs-utils.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UFS_UTILS_VERSION = 8.14.12
+UFS_UTILS_VERSION = 8.14.13
 UFS_UTILS_SITE = $(call github,SanDisk-Open-Source,ufs-utils,v$(UFS_UTILS_VERSION))
 UFS_UTILS_LICENSE = GPL-2.0
 UFS_UTILS_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
