Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD72B606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r6jFBoXS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUwJsawi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10DC9810A3;
	Tue,  1 Dec 2026 10:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xR4ajyKeXDhv; Tue,  1 Dec 2026 10:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E29B981091
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122374;
	b=mrsvGGCh6vxriiArHKeMYpaN0au6mMA0s9qsh/druT11DyoIgYoSkTUuhEElx/aO26Ao
	 4gShSXhS13UNA+9hC14gMQwt8Ak9jjCxChx23cUAt7G0ZUOHVmOkhMbHY05J7g+sdcF6l
	 4han5i+G3bw6CoJWkvhJcasQO8Tfh1xiQ4ZOC9zzKpZ5+XomgzGNynIO6HvELhYxC/I+c
	 q9BlouURzVQR+mAoSFcvJnOeY/LklJD94nmei1mqSapnUzB3fw5mnzWZIbA+XwCXuwGZA
	 zHGyv5vmBrj2GoEdLsK4dGEJzdJZ2ZEEEtXHBuGTJp/mGnmuhOCM4q1lIJbxKPwef2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ns6YyGnhVJ0RRpXZA7cnzO1x3wlqLwJwllYmkHG3aZE=;
	b=ouWLzpcD/fBBseKNecqo7m5sFA0G6U+RXwUKsaDAur3LX6uIXxZYfkbbTnOroNIvWmmg
	 wiFvxKQ33h667eoaHeVQLFpDtW5C/avBu41ZArKwt5woYvLMvmdqIVqJOtZ0NCcU9L8pN
	 x9n4NDBqvfQCBY1fhfwEY8K6u93Kq/iys07Xff1Xzpv6hcFU4+wQTtyW9e4jMgFBiXFxn
	 jFzF6KZmaX6xURRYf2lU8JqmqcJOoNK9gldH1fuqksMMIWRwHpUprj4yQco6sb4y23mJm
	 n/6kWackfqt9OqSlAIoCbPu50Pl4wxLA9v0tqPWj0CrX97M/4qUu0zVpz/3jZBt7Ndw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796122374;
	bh=ns6YyGnhVJ0RRpXZA7cnzO1x3wlqLwJwllYmkHG3aZE=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=r6jFBoXSgepskrJv9YknyBB5zDMj2yAP5+oRuCXZo4ykOE9YyK8Ft6240Y1TT+cIt
	 5zM1M6GP/IfXlrWkSQF36eCZmN+zMBjEXVWu/XDHbxMrDSS+l73jW0BOxAnoYo0cnd
	 /7e3svEn2S9QxjDCKqYPiM9A3AIMqt3XN/Yrs70cKKzXW99k/SLTLCgwp/AhyWupAH
	 oPZYMRgPr4RbIP19w8xD4frk7L7v03fQD11AJdDkfmLjfKmenWAU7UIw7tb6kI6hHR
	 0zifJfGMQoqGJPHE34oo2Tqs3YZYNpUau7lz+pMoG9ew+2QjTIBiQC+7a4y9Jxxcvy
	 h4Fw89miWo4SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E29B981091;
	Tue,  1 Dec 2026 10:52:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE6E5A0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:52:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B48156082D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZfC8i84vU8F for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D47660634
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pUwJsawi
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2D47660634
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso1619993f8f.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 02:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796122369; x=1796727169; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rB60Ff4jmH8b+sKAw1GetVDH7FvscCWYmHQLg9thU84=;
 b=pUwJsawiU+5s4ZQOzmC0IzFcPVibODVi8IH3DHkwLkWVVMYKIy3fYbTmlj0yh17JDG
 +pfFMsBtSIgz0Aga1WzprBovqFFvJ86YTDym6CgRiT6FZsKzgXWKW7kK++4SB2YbLnhJ
 6KVyjb38MdptnrqYcL6XOUBb47xJGcDamb9zhZf+Zob5l6TxbpE6OgAtY1iTuQfml6g0
 hY6/GARUKb55I0hFFOZSOGlPPm7CIrvN7W75+e7cfsd6qRpx9GN41CO13OzzQOXcRy0/
 ZMWHOKHa3y9/ECywGpTAEjHhbMQ95d4KPoJoqx1of2K+KSuDacwNRisxvMKrekCs//qE
 GHkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122369; x=1796727169;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rB60Ff4jmH8b+sKAw1GetVDH7FvscCWYmHQLg9thU84=;
 b=eaQA3B33tqmDhHZnw4Pu6kdc8AHHOZ9taLlrHnEXBAE1b27R16tGX5jY2ALDXGRxwe
 jcalT6p/RCMeWThujpMcZcB1NyYmfLZ+HP7bBAYL76clF20QM/SsowDP4xGgWSov+dEY
 63YlI1hghSY5jyiaXoVbh7jx4LvZyCe0pHDIZhcPRVTO0U8wF7279Xxsb8xnKPk/jP1h
 8Dp8o0csRB7277VZAYsunACvpZYy6ORfOxnVeCanVeW3eOe02vLPKqvqUh8Yqtqf/mNs
 CStnVZrldGMM2OC+RVWoCMTVsYQpTtHyQt2ndso9dgUVxkq5ciGd3s3P4nfjYm6j9kQv
 GASw==
X-Gm-Message-State: APuU4Z+YcHYf7+pynSOBkXe1jKq0aIUj9fm77TrB12UZ/C5X186SGMtn
 PtxI3s9omnYJ6X9vr59Mh63EGwl/Gy5bDkyAH8uNJCe1JC7s9eoyBDOGCimzVPHd
X-Gm-Gg: AZFdTZdx/Yl2ECv9Mn5sMMWlsd9xb0aF0ClaKmnqJgcHRdtl2r6lDT7ECr5TjTPngIe
 i3oHEBIEq4a7i5YgE5nWM8rKXz7iLuI0b37/tuvZrYL/KCGQKpctZzEuYt9IxfLKPQDTcfW0Rj4
 dXxD2n/Och/6YHD/R2PWOD7Gk/6hFWclvpcKetCJD5hVNiOhtYkok2qLsd1GXpYgaB3iuzEqu3O
 LDW0dhuVgLKGo28zJFmOhMF4qTjsf3hR+VqsVRIwIQc7Q+3SMX5NdLqD8rFq+Z9TFyMPuYh8zPt
 T/KBqmLGIDzOsR/e1lAagL1MtrSICEai0ahfvFtWwaCPXl5xKGFu7xlgNMTtRGZ95tJGJc6kCYg
 TET1sngnrj6qUos74kGn1QF268cg0SvU+vPeoSEWYWxriXw/1T5cj0UJSgYaeEQ28xlsM/n6NjL
 7m4AptTDMZYNS4fOnsZ2wwN4xKVhiWXLgMEBNvI9ccqpzouliB7zW6tY1qsGvrMsV/yTy1XyNIg
 V5RskI9BD86uy9dYpEGtqpGgmSH6eTBHrX2n8IqnQ2YzgQFRbQhuUQZ4Sb8xKhdHP2b4qnjBtiG
 XBfyZp095Ge2HaZB1QYYJGRVvsqfaS+P/spWmlTIIieRkWiwImgN7gSFjerZ+tlcu72WsUSLxIQ
 fhp4H9RyGY9q+pGiHrSyhQcdcDKUf8DcD/+XlcLVHZ9CptT/o6vAbj5BH68KH5yA=
X-Received: by 2002:a5d:6f0c:0:b0:48d:db77:d124 with SMTP id
 ffacd0b85a97d-4abad5ac893mr68092779f8f.6.1796122368562; 
 Tue, 01 Dec 2026 02:52:48 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm70267797f8f.51.2026.12.01.02.52.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:52:48 -0800 (PST)
Date: Tue, 1 Dec 2026 11:52:47 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <cover.1796121869.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH v2 0/2] NXP Layerscape secure boot support for
 TF-A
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the support to build signed boot images for NXP
Layerscape SoCs with the NXP Code Signing Tool, and enables it for the
LX2160ARDB (lx2160a-rdb_defconfig).

Tested on a LX2160ARDB with SRKH fused (ITS not blown): with the right
keys the BootROM authenticates the PBI and BL2 (SNVS Secure, no error
in SCRATCHRW3).

This series depends on:
  - configs/lx2160a-rdb: new defconfig (v8)
  - package/qoriq-cst: new package (v6)

Changes v1 -> v2:
  - the signed BL2 and DDR FIP names are set by two options,
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE and
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE, and
    these images are installed automatically, so the defconfig image
    list works unchanged in secure boot and post-build.sh no longer
    assumes their names (suggested by Vincent Jardin)

Leo Denieul (2):
  boot/arm-trusted-firmware: add NXP Layerscape secure boot support
  board/freescale/lx2160a-rdb: add secure boot support

 .../arm-trusted-firmware.hash                 |  2 +
 board/freescale/lx2160a-rdb/post-build.sh     |  9 ++
 board/freescale/lx2160a-rdb/readme.txt        | 36 ++++++++
 boot/arm-trusted-firmware/Config.in           | 89 +++++++++++++++++++
 .../arm-trusted-firmware.mk                   | 78 +++++++++++++++-
 5 files changed, 213 insertions(+), 1 deletion(-)

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
