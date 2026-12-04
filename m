Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FFE606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dVpREsBP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03AA861C46;
	Fri,  4 Dec 2026 13:03:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W84X6xox2goX; Fri,  4 Dec 2026 13:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FE5361CAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389415;
	b=SZ+PQjLVYBgozrzzvAHdq2gO0G8eXQCXyJD18E4wRd8QTWF7ItAk2IaIOLHBEYvqRLxH
	 NLkxsgnTy8o4pA/33G9mTRz6SgY240hGFK85rrl6XZmny/+1RC9RL0bBu/LeYQc/Du7yd
	 MNOW0NgRUG39ru+5vKvOrWhbABBDn34d3WfgbXA+vq7EHZh5wbyDtpMkMF8onHjq9Mx7G
	 2utsWqDA6k0y3C28FTcApe//uwj+s5LgMwTPVKfhEA1b0h+bIShYnrITDbQj6F2iD+6m5
	 kvXohYRHS+E7uU5eAH+g7D+8fltT2q9wi/Hj8rDtvNuvxsfG9zpdJgbZEA2gVRIBJ8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389415;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LtaD1Nihy73j/8bmkCU2xQEJZVbbl9WMHnizz+jJqGA=;
	b=q5Iy073UNrHp9qFcngqOOLJEsxPTu8zHNipD6OzIsl7+UxG3uFV/0E4HX+hry2bitAc9
	 +73LR69GiS96/c4NtInX4svcZw3G/kvlqkpX1ZdcZ1K6OWq7cptbdput5HPjIQzVsh3t0
	 hHFLVNjquuMkScsedjEAghP8usVCIBd7W394aB2J3KhvnSfVHunIXiqOBSc/NDaL69/B3
	 iLXTu2E+v4Mk1tMcYixanEH0ch597mz/msHN+XNbwEWMxVicqKFb288LI0VDQduHvv+f4
	 ajksyOPZw03P3nAf4mc9CQgnCrMw4RlAD4QnSKxYlla0EWB++TVI6PGN65Ej/jx77rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389415;
	bh=LtaD1Nihy73j/8bmkCU2xQEJZVbbl9WMHnizz+jJqGA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dVpREsBPaz9Jo6kk66AAHvMMzCf0fUkHVFPD7MNJveIwcIRL4B3EHHKm/Fis+YkJp
	 Sn94r1l0r8dl/LJBEh/Xcn3kDRCIi1NXPlgMfDORjPQn6vOH6vvlM8G9l3R62I1bVE
	 ADdUbJc/NlI1MdCaxkzvZd3mGwUGFRtU/WoQRNhR4c3EaOu097zRMo3kTG+MdndzNT
	 07/XUivZYgjQsGwOCIH2J1GabdiYre7KbW1cQczF2IKEGltub5tDFUkou8XUlWEQTO
	 /NJ+D+8EO32dRqTp/1SN0xx/A64YyngNBxcCWMPaA5/PQZXcZ/rxOTWN13FRupJ4ES
	 hJZTxRgMiCYqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FE5361CAD;
	Fri,  4 Dec 2026 13:03:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B7E0E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4C99A608B1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06T0AjyWfiA3 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3483F61BB6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3483F61BB6
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:31 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so537570f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389410; x=1796994210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dwZF/rWE0oWJMKFANTND+2AqKlgFNpY8ER6mW6V5660=;
 b=WezmBlLBoOO47lMK8WnFUUREzKvIghg40AS+a4W0rNYKUyLLdCNWJHNHlx/M/AD4aO
 V2bTBIgorSDJPtPrZwOIp7Ob5o4KA4qVmrXo/j6T1Yrgk9V59r3jjSjKsuU1ZZdqzSC+
 /zKCHMnzLVRqxpkDQkwET1A1gMv4YvzG4W9gjFKs3xw3O1gM3mwYU5xY6Ok6i0B6ULrg
 t3YmjJLmPw6JvR7N6y4Mt3+25oUGx/u7iQEi0IxNKZeUbqlKeyUj43O4fBpNyF8zixXM
 0V0kxtdStl/ClOZg7jlI1t6JTMP/ninDRlbRCgCCQ2sCzAdGtY/0Lxr+Gn1DGWkeiGfC
 Y3BA==
X-Gm-Message-State: APuU4Z/+Afc5oWl+tC0Xq5Eno2R4F9LSFHNh4c3hVU/hU/o8VVZSsuq7
 SX6XDANxtIJE23+mfB8HsvJ2gv8j8vGs7WgawGe437/I+LgFU8BBbXieaSn7smv68r8zcwZSGCr
 WK6g8i3Q=
X-Gm-Gg: AZFdTZeqVMUIR69MpuaeCe9hppmcrPttXVsLBg0anqImtjZ1jedSOarGa3JT4DS7cmQ
 Qr/qqSzkBmSJ9xgvt656fHR9nSfe2GRg+qHXRX52W2F7i5tPkk7Ym07817ygD/eG9qvCrr1D9+Z
 Yt0rDKBiFqrN5OW6BwE+1klPgOOSP5Ydun5kLbAWftGZzoAdXrumBQnyEKYfQTSn10T4y7qMmbo
 brRbqzFV7YdS5fCXKJvZzKod2JP4TD12EfE1NBg14sRjeo72Lb5ef2hGwxlX96sOHjS1WCjOxoj
 zCxrAe6B20WKSBRNFq5+g9yzUCBMrJW1a54KovL89jIo//75u1pNZA+YzGW0hzvnXQK8GoNGqsJ
 X0UofYVpKzWKyk2Z97LlJJBLjg3JDRGHWChOtMG27qHCwwwGTSY8AwseWX2F36vhKygbEeriQ7k
 CTvPa+qYsuYVRHqKZMHWtS7vqi2XUsZdia4HRCjl+zvNXc2pPwymdl3Ak4dleQa9rHfhkn7Po9e
 DzC1ILPH5Dtj+bunSk60F3NfVtPm1UmXH0mBJMWX8hnZybXjFyMDFg+BGAdiDY3vM5UAM9kCQud
 3FJQCd5CztP3XTtnZeVJmYpkYnK7y9qX
X-Received: by 2002:a05:6000:1a8f:b0:4aa:842f:5f78 with SMTP id
 ffacd0b85a97d-4d1ea4b3a15mr4208640f8f.46.1796389409951; 
 Fri, 04 Dec 2026 05:03:29 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm4964834f8f.45.2026.12.04.05.03.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:29 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:26 +0100
Message-ID: <20261204130328.1526381-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126192435.1826415-4-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 03/10] fs/cpio: set NM_VERSION for Dracut if
 network-manager is enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> NM_VERSION is documented [1] as an environment variable to use with
> --sysroot. The network-manager module uses it to determine the path
> for NM plugin libraries.
> 
> [1] https://dracut-ng.github.io/dracut/man/dracut.8.html#_environment
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  fs/cpio/cpio.mk | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/cpio/cpio.mk b/fs/cpio/cpio.mk
> index 7647dda676..a87d4d7f9e 100644
> --- a/fs/cpio/cpio.mk
> +++ b/fs/cpio/cpio.mk
> @@ -85,6 +85,7 @@ define ROOTFS_CPIO_CMD
>  	)
>  	export DRACUT_ARCH="$(ARCH)"
>  	export DRACUT_INSTALL_PATH=$(BR2_SYSTEM_DEFAULT_PATH)
> +	$(if $(BR2_PACKAGE_NETWORK_MANAGER),export NM_VERSION="$(NETWORK_MANAGER_VERSION)")
>  	$(HOST_DIR)/bin/dracut \
>  		$(ROOTFS_CPIO_OPTS) \
>  		-c $(ROOTFS_CPIO_DIR)/empty-config \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
