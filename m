Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FFB606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MP8RaZls;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNEm/wia
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F1EB821A6;
	Wed, 16 Dec 2026 13:28:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PRNDh12biwLw; Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 526C28219F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427710;
	b=lQidvQwH/iI0xQ/ePg4p4nU90MHnn9MuyfXk6J3Kqu4wQwKwF+0MpdizZ065dIrP/xww
	 Ii0bSD47icELTzq7PvDl88lH1eHW0c+lLveM3KTkXqWC1tRZWSilZH5ZVBDd0XNxGLGJw
	 Bk58dPyM7aaGd7o4kQoYIiw25bA94MUYD4th3UPUfNrJNfvmM6anhOfO42oxXcgn6tO4U
	 aWMJsBoFZk9+oN/IekVszvHEyWKl0cWI/KWzRqK1WWUr7bozYlAHjJ5NcpIpAh8Z1a5DH
	 ouXeF3MyNgFQ2N1efsJeDf0kIJCCeHxWR5LWcpS7CAlkVwMPgjSt5WnffdD2wORbX/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+iN/RO4e27QXI6maTAqEBejkEfOYF9RXPmdnzs2O9MQ=;
	b=AlaxskUDh4w3GSLCABHAU7+7hSfrllR34EqeCAVG6L6G1lscNtpciwkkjS0ZKz1quf86
	 Zdv3tELlcVhMCX89TekmKxU1EwGIL3kGbArsqtxkV0ZyZTFUyp4NDo2gDHbWDaN4YRCKU
	 d4CfT73RUDCUzFNl3IysQixb8K8CTy5HBYEwOQ1FG7ezObScj90hqbcP1fVaPXW+rgtDy
	 pvZaCrl05iUAk/bHnXGSCM+sk8UmgQPV+kQuVWQmOreB+M3pKcnwFD/tdgJrO+sKSSslC
	 GW5I9lg0eaTHnc5M1zRvhnSl/pxkz0QhmFvdyd8ygD05mZ7ejsP9SNxmJAhF+7r4FUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QNEm/wia";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427710;
	bh=+iN/RO4e27QXI6maTAqEBejkEfOYF9RXPmdnzs2O9MQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MP8RaZlsEYySJm3rgKpNlsLvFHgdvOhqORCGQ0xluajl7HGSB1drFOP4CgGofuAua
	 oD9S9glQPXAWh8AkEu2eMtrZcUw5T0DI2YkIkrlPRJ/3hlAt+jKxCv1gMfGrx8Lmz2
	 VKAE1yvvWNiz26ktaj07p7MsB31KxToiwovCEhuJ6ciPKhbpSrIEvaprHSMeAYnwqV
	 YwFk0aOAmYG+t9VPWGkhgmZwvhOQ0Yn6qG9Vob7zyVMDNs5nEse1+XG/eyyRQ+6/Lb
	 4u9leF2LzDjFg3XhEFHeG39VdP87Rvnr/RrZOwpIduJC0W/pAZO4Nl+rBn0nrzx0cl
	 fgRK+jPIouHbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 526C28219F;
	Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF43B1BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C5A908219F
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zg0LcWl4dd9S for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1FA08219E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QNEm/wia
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E1FA08219E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:27 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so7071455e9.0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427705; x=1798032505; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O5pjol+0AgDdeY65Pefvh3sQfnbb0nz/pZ9IKJRYDns=;
 b=QNEm/wiak32ZXmccM9cz3naS+fST0zdodcthMj3GLmz+reZZccG5SC04RuQZmvN2T8
 24+zBCwf01OBYpiARh+42X2pyjLCasFjnFMr0wtpVV48WjU4EE9686MJhRh4auHXBobB
 0qzqKGSlLpsWsm2bxtom3V31hN+UQ+uGehtCFxCQGqU1GaFJ3NPEs4Pj1Pxf5jqLbPXM
 87hbMQKT6Yg4BAtL3hJfelXEFAkuWe92Wy6wLs46w0eQl0LYEhDneYRzjmPQIqI5Bblb
 SRjZYMITLSMgpXxX06aCFiMWyq2Yhy7fNyMIB0giKpbq/nTwLmbemhuwO9ke8QdfKH29
 murA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427705; x=1798032505;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O5pjol+0AgDdeY65Pefvh3sQfnbb0nz/pZ9IKJRYDns=;
 b=UpcCFBmRAZYflaSkl1tXzB5HRLJvIUZ/GJW5qcwWq7qWaznL5+zauXXJWHN1J9X4b3
 Cf2x795QquWLaFCs3Qbuc+knxYXRAjfi6jUAMLUOCNit3yM8xC4tMOkf11+1jyae/PCh
 99PwJ/o45AtrlAeX5Keiy0sQSSA9mm/pZfNgg60xo+SlNZd7mD2J0o2FcISl9YUa9j/m
 +afnBmJ7uqxYzIfCdj+AAi9YVkvJmztX8278YjdVuWuV643qgJY/ywZrteo9jf7G5/hT
 16lie3KGsj5J4F6fjr73rKZlpqbgDPzKg6+iWB6FBeGL9XYhSgDjEMFpE08h6lp7EJFf
 88bg==
X-Gm-Message-State: AB4q+uGK3XtHSFllOtk3qdBNjYCOlU93u4DBaKopEkSFUkIWfxzmUAJ3
 GvczhRJNtI84JHCJAxhUSYlJbY74rr1gJ0TH5mhn8V5cmZ0JmN0hBfuD8ovTbJ6w
X-Gm-Gg: AZFdTZcoNwB/e+TykfN9SSJISHzAyq+99m4wCcZJFSlZEn544115IeqYoFdFIGTbpoI
 WkV4OUA4FTkmKonm+gKV2lpV37fDREZKYH0J2zSuT/Dift/quZf/+8UZy/80rjUn6W3IQvvF1f8
 RZIoPvxAur0/uVmOIhKUe2+ws/4U/v+Lr0YMvT3HsRoRNpdqltt5AN8cBaqZuxNOfPB97asvu2B
 ZV9rhhCmOAZRJom2ebLmMddebGzJtDrBlwv2mKxoozcpr7TMXe+1pvl3W3D6nYHrXrOywSfpb/f
 BYA0lEXNVEkoq5kckoDGRwf9ieEYWrfHp86n4kI+iMP/2U6Og9b9/ad/TOzy45tBqBXMrFcvlH+
 8qw9xMzs1NKqozt6c6Ya3swh614e3bt83WtLhAsi4925ZZqA9gSbX8iLIx0PQ3DsvtMBn5rLbVC
 vUM1Epk/gNH/Zh8s17GjAIXNK2n3755+6xs0YgCxVahjxyzjIdS6hN9M2zEJCb12leOu95W1z4/
 PXH036vLBT/ka5zO/5xBUT9rOEFp3VpWAgrNhc4EaDDoDTgseA0Ct5K6CcgyUSSN79ZI0X6Jg45
 cLoHUo/5HWvsQPnGq2DQ/CCen/u/CmqBjjbxrojm926lZhAWAfuOpHJxj4k4h9LsO3uD8W2D
X-Received: by 2002:a05:600c:8519:b0:4bd:92a2:7456 with SMTP id
 5b1f17b1804b1-4bd92e49c77mr47359375e9.32.1797427705462; 
 Wed, 16 Dec 2026 05:28:25 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:24 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:18 +0100
Message-ID: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/6] boot/uboot: add a signing key directory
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

U-Boot reads the keys to sign its images from KEYDIR: mkimage uses it
for Allwinner TOC0 and Marvell kwbimage images, binman for signed FIT
images. Buildroot had no way to set it.

Add BR2_TARGET_UBOOT_KEYDIR, passed as KEYDIR to the U-Boot build.
Signing needs OpenSSL, so it also adds host-openssl.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

 boot/uboot/Config.in | 10 ++++++++++
 boot/uboot/uboot.mk  |  6 ++++++
 2 files changed, 16 insertions(+)

diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
index 691087e9ef..47d263b41d 100644
--- a/boot/uboot/Config.in
+++ b/boot/uboot/Config.in
@@ -218,6 +218,16 @@ config BR2_TARGET_UBOOT_NEEDS_OPENSSL
 	  typically the case when the board configuration has
 	  CONFIG_FIT_SIGNATURE enabled.
 
+config BR2_TARGET_UBOOT_KEYDIR
+	string "Signing key directory"
+	help
+	  Directory with the keys used to sign the U-Boot images. It
+	  is passed to the U-Boot build as KEYDIR, for example for
+	  signed FIT images or Allwinner TOC0 images. Use an absolute
+	  path.
+
+	  Leave empty if U-Boot does not sign images.
+
 config BR2_TARGET_UBOOT_NEEDS_LZOP
 	bool "U-Boot needs lzop"
 	help
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index ba6f608751..20d3aea64c 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -291,6 +291,12 @@ ifeq ($(BR2_TARGET_UBOOT_NEEDS_OPENSSL),y)
 UBOOT_DEPENDENCIES += host-openssl
 endif
 
+UBOOT_KEYDIR = $(call qstrip,$(BR2_TARGET_UBOOT_KEYDIR))
+ifneq ($(UBOOT_KEYDIR),)
+UBOOT_MAKE_OPTS += KEYDIR=$(UBOOT_KEYDIR)
+UBOOT_DEPENDENCIES += host-openssl
+endif
+
 ifeq ($(BR2_TARGET_UBOOT_NEEDS_LZOP),y)
 UBOOT_DEPENDENCIES += host-lzop
 endif
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
