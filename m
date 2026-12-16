Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E771606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mD1pb9XO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuD6UwhJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56A7840EF6;
	Wed, 16 Dec 2026 11:25:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PkbyVVpbo6Ce; Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 486CD40F35
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420310;
	b=fl56M7xh2uITn2XBZBhRYTkCyiuuA6DifD0SdgXTGu9T2K57+IqG7ybA+6JtPV++XIW2
	 ZeJbOHfZVIeayuHXxGVXxPzodLstRz7ctxMYTfJWhfL0NhG/Qr/20azCIOc9bnwnkyABJ
	 msev92jMNMuiMkXgcUOntOHOREtU4jRL2LiUR12EQAMbxMDP8XRqYNCTNI5Kf3E4b3EB3
	 7oRh0Ac1aUx6e23LFEGEJ3ycA09SJiBYjVLD5WpoBzmQcBF/k/lYNQoHXV0Pa6eqKGcp9
	 QqAP/pyrnn3S9vTaVK3PNWQBNdMfBX+bAoNlgcSeeneKyH8JZtGEGI1esDgtD/AgxRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=SK4DlM9l/doEDLkNDbCjHtBY8fn8G3Mxso6S/IcyIh0=;
	b=l0L3+UKVsd0XZQ7pN3HOxBeR5EJOIz9XpVFYPNzTKUnV81bxRsRO8KX5bzgD6ZiKB8ad
	 5Qvkfk/eQ/SFbiUiG+sXbmdBlh8kJN9/ww0rz2XGzIsBASFouDlxbj1XlUtQcAAhKJmFc
	 omFth73t5SVCOpA0nyaZUSO1hJQtobCLBmtgGfumZ0yQpEPHSxUzJ1RGrpzMy2i9Q0qZI
	 tLYNXX8Nqihn8hpQly4FZw3nUqy7EJScdoBPRDE2kevNJO6llypl0iHVLTyUfObeZo96w
	 Lv23u8QviCZ8Bdaqwvy3eojb1cdWsotjZtljGnSkVaGVt7VzZ8uAiUqoRAi/FlxP2Hw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420310;
	bh=SK4DlM9l/doEDLkNDbCjHtBY8fn8G3Mxso6S/IcyIh0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mD1pb9XOPGxuXWWLeBSwhlABoqYMKZZq2yY+NyxHX0MrWNAltVevUT0jcc/YLKxWw
	 6JLqsu74M6mYljHy5VZLah4/Tf4xsskKfTMiDWp3Uup0Lij7Z+ZEsLirWMtokVkvza
	 H/xjNCJR147ardHeOtlwXSpnz4Tcb2TICuQINpP3HZCZuovwiD/wdlDbkMXdf/OVS2
	 J4qt4qoPus4hIWo4P7VnrR70ujRK2ow0+cw3yfiObiqrmDvmyJrfXkXV2tnfZBFfLe
	 Dd/IsN3HI/cOh7Vdyg6UIxkJSfkGhvewoD97COt5k1Jyi2GRgXPf1KbFABHYbNvr7p
	 0xZlbH1bchScA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 486CD40F35;
	Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A4A0372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6FA2060874
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wlmxk-vpIbUQ for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61D8360672
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NuD6UwhJ
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61D8360672
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:04 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so1200478f8f.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420302; x=1798025102; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Aa4m93EP0KPaVswJupncElbrq5UEPs4zHC3HZUtKpBA=;
 b=NuD6UwhJ0+0hpx/bv56rySqO+KWyHx5xGchOENV88TeR8yuBeg+ZXCGTevdAcBq0fK
 af82wtCuZKd5Jypg87hqblCtPEmiThj+JmAaw27VsMx/4LSMM56TIlyZW1WRJ5mGCd3n
 mOS5rhruLLM/hbxNqWNamdgiXXbqKNcKit1eLBAW3tanYSC/bs6SBldkUC4J5A9DxgWw
 4XobD6hpwrBz+kQX1wLbr8NtTzh5LwgpIM36Zc2GJAODfZVaoRNqZA6SK5IpqPBB7IuF
 CGK5o4Tvy9nYSaAygNWSuWsHQOKnO1xGACcs9Xgs+A4zG2bPq3phu32J64e1TgPeUdFn
 KeJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420302; x=1798025102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Aa4m93EP0KPaVswJupncElbrq5UEPs4zHC3HZUtKpBA=;
 b=hI/IILd4dsAWzZZCOOX4UqOEbcW5tRiTiha+Vl5UsgCKMsfRwRNC81gORACgP+BZe0
 1Oml8oupZti5CM6VGyyLuYDyjtRAo0yJvxG7I0++Gzol1g7ZbH95pfWOjPXJ7A+kJyWg
 vhNf9Gv42/0lE11enWNVLnYhI84YGlMb+EvUmFIY7A+pEyU3diml1cYXFfNG7T9t9Ux2
 ulU35sDl8mYe3MVkICNY5iHAhVllKSD9eUISVt1zmM5CezLNKSxMkbLu0HyjkjmO6cNH
 fWO9/fG8tbaHhWFoEemJad6er+YGKP8bz6LuiZp3EhoWW5Ay1UZniMQkZHoVL8FNc1Z4
 decg==
X-Gm-Message-State: AB4q+uHVkpM6oheOt9DhjSXtgDotnuJ9JIGdshmI4mHbJ5nFPff32Flg
 BZNpkAXpjR6qOBRBVTanIcY55INh4QSfYVafhtE9wunhTcwwmhD5XvBGMV4HtNy9
X-Gm-Gg: AZFdTZd1gFsx58OxRFKt3QdaO97Ts0k0AK7ITA/D/PCQQgBGZOjcYimLnT0I4sosogH
 MzJRAiNWbE5oxX9y1sLtot0DSu2Tc2TD6fGEvT4eaS/WL0fJ6fLbkKmYzf18Ma3R9Q5hS1xE8EC
 pVu3bfBi93mBWE0c5oaCAHBkNrdFhUqM7uxDG6/JtDp0BoMU8EqZlegr3TzsULCDLxeiBj2GWfH
 hnEAmLnX3FiJof4jHQGsRqLjOCBuY2lEj+b/uHnp0wkWku1dTBSPUvj7fV2do1zH1VD/IzFyu1L
 3hnqIyGqu1dVOfaz+s4I/S7ZXVNC9cCmUhLBRwTSjXwhJB1Ycc5wcV3ys/4k1prYUWUrpd+No+F
 sInQm1C645Wk1ySMjjAL1FwIWzX1jm/S6jfDpEplEV4Fn66P/9IV9TepFRC4oUjZcraP5CphB9p
 CAdn0kQx9p0xioLXltFFaYHebaZuRPFaRBWb8aqDzLTUEwOtYFzcykPxkRNTzQbsaqOOaAFit55
 AsfkcizRqmyPIEZ3qyYjd8Vx3K7t6kbzFXKxWp7si17RVY/CqZPT5jbT75/mk5A4XedNhJuzMbp
 wjD42radVmCPNhae89zhgM3xLx6a4T09KNEf+spO4cWfnoTZpQczL7kfh3BNOSrTxxC11Smrd1E
 63v7XcFNkd4qUvooSbceozK/0YbHPbQuL3lGDKrZup/dLmzEt5UTHc08=
X-Received: by 2002:a05:6000:2508:b0:4a4:f86e:d90 with SMTP id
 ffacd0b85a97d-4ea80006c89mr3607328f8f.52.1797420301861; 
 Wed, 16 Dec 2026 03:25:01 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.24.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:25:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:52 +0100
Message-ID: <20261216112456.1333587-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/5] boot/uboot: add a signing key directory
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

U-Boot reads the keys to sign its images from KEYDIR: mkimage uses it
for Allwinner TOC0 and Marvell kwbimage images, binman for signed FIT
images. Buildroot had no way to set it.

Add BR2_TARGET_UBOOT_KEYDIR, passed as KEYDIR to the U-Boot build.
Signing needs OpenSSL, so it also adds host-openssl.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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
