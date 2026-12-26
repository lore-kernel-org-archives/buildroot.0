Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99BC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WKm5VLu4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KFgwdEMB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85FB5605FA;
	Sat, 26 Dec 2026 15:44:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ot_NS03HqHjh; Sat, 26 Dec 2026 15:44:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A5FA0605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299866;
	b=Hoin6LkUMKYVY746h/HRwIM9t9auX0Sa3YLPE4bGPs7KRnl4oJd0oTTQGWzcOK0akMRB
	 KEnaMjIgr9fQ/2zoywAQLFGP76ou28U0yxbN92pYRyVb27lKydvEjEpRkwn96FAKWwJ4M
	 glJMcLI36sUsGkFbcK81KhH+mUnqXT95ernM2YjgMeMlmiBweXrznNXZ9GxpalZ5hhLHB
	 iGid7oD/97nPmDKRdORTrhVRdw2Fxay4tJA5PZu6/SPGSPE7hU+45Hv25gHkpMdbeSGAc
	 uQ4jFKU0qJV5r1oB8Uwgg57zZWG1UbpE0tiUmpm4eKTs/rnvELfPMOci6IBtVN+BmEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299866;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VK2QcqMqz7jlVn4vWar5sYHcUmWbvpxuIg1+DMCyAIg=;
	b=Sx91M2hTZZjUAV6sjINh5JL71+dpfhhkI3zOzHnmlZCSSo7d4WmTA/JIDoRhUNv8qrzt
	 AUDKwMA0PRA2ng+IuVYW88HYbofAGNP59B2bl0jizG4N/34iGMJc73lWxKS4CNKCkdRI2
	 MZJn6OaDuPN4hr5dV2a+Tui08g9URvx1p3g6/gIO2LjwuF73bNEHKwYQUzjWJoFbjOrQA
	 ke+UKxAC4tNcDfgcThdXKeaOi+jRPNEE9yMKxgI73Fs1GYWwgbasQ221XGtM+qXgwtPOL
	 EEY96cKrk1spoePWnOVH888OlX+5hvmjbNiBUGxeUIUmMv9eDh26ckiGIozaBOt98lw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299866;
	bh=VK2QcqMqz7jlVn4vWar5sYHcUmWbvpxuIg1+DMCyAIg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WKm5VLu4XkWiVAuEGgyzOrinDpBSVI2PUlUE4eI0eRPwMKZn//F6E7Dr8SyasAdUZ
	 VdocLx4ixZ/6PXhw39FnT3RiysjRY1YX7O98qB9Iw5JkZ2r8F7bHvZoDvmygZsX+43
	 ueJ7haohkk2ukUDpsHah+wR8jH9ji81D9zfdYt964GXkqTsohu5rHcX4N8rAA6+5Dy
	 bmkDmgwqPU/VUiLcR1M8Wq2Uka4QSh9lriarkMd3vQWj5NA4scl5/1JRmLMpvn4yP9
	 rKmHB96iPQxBrFPAxbmEwRo49E1rWyxhKegQu8VYYhn84E6oCo4XmK/L59jqU0UQnz
	 XygiTSs1YLQNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5FA0605FD;
	Sat, 26 Dec 2026 15:44:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A08622B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3079B40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cq-ZXJ1CEKnk for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5E1AF400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KFgwdEMB
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E1AF400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwRx8CT6ct6mhTwSxIZhd; Sat, 26 Dec 2026 16:44:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299861; bh=2jiWZqZ5HGZ9mgJ8eT1JYI3fV5hDftW4oodpfpJy20s=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KFgwdEMBctB8CGclckdxhcnvKNMtqaAVhmkBHp6+VsmsSy8w3hZAFPeJQWeB423GE
 ltBwXvxGy/NYazcBppcw7B0VHNJaYBfVzImNMJvU2bltcTDn/Eah/dULuIoeVe7N4l
 40mCX0rAphSxvu2IuYLvjGZ4lzKW9z2HseAI+4iL8jy2U7M5I5ibyirQAmx0AsdebR
 lhsjFoOCAKeQmoBMiZnUgFQNOp5rwbaglsbN4YXbyQpI5uoN8pav2bKao1NkvgZEE9
 KmDm1Ef/gAITx88l2Z/iwPgXTA+mMxRnpoWeSwgSi8Bno8Nj4MmPuPmdwP/Y8RPAt4
 JGd4IijU0zYLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261111140114.1786053-1-yegorslists@googlemail.com>
References: <20261111140114.1786053-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:20 +0100
Message-ID: <179829986099.3125045.17131108170650615392@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGt/ZOufmFlpSutlZTL8wZ72lHjcUw8aWLUl87iQFSTkJg5Tx+1G3mFj/E/MRX2LoiQbz+4IVa5Zw0bjfuwu9OYfBWC+lcNDVebGq/5Vkk4/MJz+1nGp
 ua17dOZjmlb/c+6bHTqfrHafSD/PdmGngdLSgzYWleUBp0+aAwPk4+zU3tTcpwew+GIYy+wVOl5niph5oCcFmDun+IwrUKM580VS1sTZSR79d8Po1MwZ0JdJ
 qrN8zUF/SwRVTc533+ksU2ig6fYKITgvPmr3/aG8s+Q=
Subject: Re: [Buildroot] [PATCH] package/openntpd: fix static build with
 uClibc-ng and GCC >= 14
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> ++       AC_LINK_IFELSE([AC_LANG_PROGRAM([[#include <stdio.h>]],

I reproduced the duplicate __progname definition with static x86-64 musl
and GCC 15.3. The configure result changed from no to yes with this
patch and ntpd linked. Please keep this separate for branches still on
6.8p1. I also built 7.9p1 without the backport. The standalone fix
applies to 2026.02.x too.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
