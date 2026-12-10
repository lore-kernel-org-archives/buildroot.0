Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6AC606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PWlVY1xH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AoS8UZUA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A3C6607D4;
	Thu, 10 Dec 2026 15:41:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kz94nlDo_Wbb; Thu, 10 Dec 2026 15:41:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A72D2608D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917286;
	b=BwcVM6hNIDKJDM/WBC+79vg1bSjJqGx9ePBxftUUMXx1T5nHaMwliEmsZ0HE78FMyZL8
	 g11ORK1Zvo9jLUsrxcqzHZRu/dvAJK6JqpLtajaJmjbA18DdZs8htg5aEgV+KDDYvCI+4
	 sZUGa4ZJOOyJMp0sL6IX2kHnPzhlAtMKcQCfwDCo1uIhRAtBj6Z83WjVLYQJslXduxJ4v
	 J+WybS7EGiS29grbC0ZY4CYNzmGWbMsNrNPpzzYHIYkVSnsOeP92aoD8Bc+j0Io6eXCAV
	 O1vYtKYLxPzlNH6PmQJssqPiXLTnmdemAjxWYSwBn9+qg/NPi+gaP/d5sdMdHxu/7ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=RvFse9MS4MiOw1GABNXF25SuXSI/JesliXAD15HsxVo=;
	b=EPcHc22baqc03tHduLRVeVRNxd+7YTFXq4R+wA8tBADkxMD2/E5rrOxzgB9E8FBf6ZJN
	 Wb7rSOnpa424GU6MXcTxIl2e/4GdfRLXWzlUeEgyWh/7yyNqLgdfwQHjPJ+ECl6atPQRk
	 q3jktUV9L8CuuoREkUaBGhis750vmoyJ5pFQRKD7mSbf3YfBb75DXcp2YTY5c/JJGHOX4
	 Xg4N7MDObM9vYk+/FW4yjrhdfu7AE5636Sr732883VtRtMCPfCwpo1uk6ubStTM4Ww7v5
	 7/hxDOQBPCCyHXcwueEuUsr1cZu8va5EEizWmgRWUAEps2+lNkgSIokNCmpjzClUh8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796917286;
	bh=RvFse9MS4MiOw1GABNXF25SuXSI/JesliXAD15HsxVo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PWlVY1xH1wWBe7f3yRiITdMM14psrjG1b7fD22dQiG/1mvTO7qQdPS2WU7TLm6aIb
	 H6tNItd0xaUKeNVpH20fzWNzTRx8UB3LNXMSu0yVXv6p0H2es9u10Mn1Lkc+fAK4nw
	 MI3HE+q9561S3cwPJc2MQ9SOLj6RH2gbe7oOsSscoiIw8BPwrqr8u867zMm78+zkD4
	 FgbsYoAwnHgElmhqg1F8OPDQxcbpDdecYZKNpmPwtPFddXD2mVkKIJClIkTxkJ3YKa
	 AUwMjnJiohyBVwvvVZh/p0yHTyPHGznUizw/SrWpaJllWdc5QQI2+0gf73sA/+/BOt
	 XTLS79X+XMFMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A72D2608D1;
	Thu, 10 Dec 2026 15:41:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 19CBE36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:41:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F031682004
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:41:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YIopLwE8YPiq for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 663AF81EF8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AoS8UZUA
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 663AF81EF8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:41:21 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgGlxB4knFYYXbgGlx4dO3; Thu, 10 Dec 2026 16:41:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796917279; bh=Taq9OP2Vx0HOyGa14rfMlxjNzzxgvUPQdjm8YnhqJAc=;
 h=From:To:Subject:Date:MIME-Version;
 b=AoS8UZUAR5kH8n7lU1uHPxTI/rzZGh70+qYA7+SpQi/AeOmIz1P8zxcQlRz9iopmR
 Q3A+h/XxkFNnAvUGsv16AKZSyYj5ggvCu8isLEXIpIDFwrkn+0XH3T+fkAJaxIgge9
 zeNFJOucz+fL3qmfYLCObPZ8m2xbZHj/Dxw9FYpAg36WHg94IbnErnCRI5EzPvBQ0E
 a3cFi+bz9Mxe/Ga7BBzZHAyntXiKZpjae/e7QOAA8fAlJVxlm4rNVYyydnAtQVgCN0
 ekIVBPIxv0SUYnAvkW2tAahlcXQOmfjPJAcRo5q4pFN5qam9lBRCPNSQPZVN0+Jx6w
 7pziqHmD2owvQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ferdinand Bachmann <ferdinand.bachmann@go-e.com>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:41:19 +0100
Message-ID: <20261210154119.249941-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260330115702.1451432-2-ferdinand.bachmann@go-e.com>
References: <20260330115702.1451432-2-ferdinand.bachmann@go-e.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEZwCKdSO5KltrZ8/iXcx68MebptQVea3SusWUdbrQ/0/DUgDpib2AvATozR2OWXV2HqurCVCdsNx2iLJPfOc2VQszz2d/kXr9FLRHJW+K5nNsdUYP2D
 S1yWpga8eaJ2bWFeGDMNb6nJmxtE2aHxjLRK6uxRGN2U0lj7m4BPDmfh49I2crndxcolGcNchEyCpU2hlfm6P8i9TGdFVbElaH9gd3Zm5OKNQeo83R8iUtBj
 sdzabbNErNkDwxSThdczCNWdhxvWbkK6HvNLW5AKKNA=
Subject: Re: [Buildroot] [PATCH 1/1] package/uboot-tools: fix FIT signature
 support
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ferdinand,

On 30/03/26, Ferdinand Bachmann wrote:
> Specifically, the CONFIG_FIT_* macros are now called CONFIG_TOOLS_FIT_*,
> while the make options needed to compile FIT signature support are still
> CONFIG_FIT_*. Additionally, CONFIG_TOOLS_LIBCRYPTO is needed to link
> uboot-tools with FIT signature support correctly.

This has been fixed in master in the meantime by:

  6d666b46f2 package/uboot-tools: do not require OpenSSL PKCS#11 provider
  d7ccf54d7f package/uboot-tools: fix target FIT signature support

which add the CONFIG_TOOLS_FIT_SIGNATURE*, CONFIG_TOOLS_RSASSA_PSS and
CONFIG_TOOLS_IMAGE_PRE_LOAD defines and pass CONFIG_TOOLS_LIBCRYPTO=y,
for both target and host. The patch doesn't apply anymore, so I think
it can be marked as Superseded. If you still see a failure with current
master, please let us know.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
