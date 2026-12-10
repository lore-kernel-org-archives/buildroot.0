Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0BC606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ISWFIWDy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pl8aZpvR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8A2482056;
	Thu, 10 Dec 2026 16:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nyWhnCje_8Dx; Thu, 10 Dec 2026 16:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A74A8204B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919326;
	b=iCaLq4YAIkzU7M7kuf7swe0nnaiyBt6tUMIUfYwSppGrtP3ld4oQTCsD12wjMWtayBlp
	 BSs7Xf8qyZwddsukMetzG+friR1NtCdLsdiewA8Z/6lVShBUCk5trkFVcRFMBWtPkumfc
	 hrLUqIBtiXpRnfRlgfH1FkRaRFDnBjr9sx3mq3XW3CHK5LhXODlmDPP/eIh2BgYMpSAAj
	 UZYGcvFLEYp+lGmlfUHh39y6wrk5kgQxM59gPLBFnfd7YCP4a29LYMNqwKOlFJm1zvVqf
	 fX1PQdv1VjXQOreCWYimBTeBi/bNy/y5UECJVmyWyZLWFbNV1M+te7yGuj1Tz8axLEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qiC9192+MSU0+TaGot2SZirglZ1jbwL+VANq40hP38w=;
	b=MwOdeSMZQ8yIO0q1QQzPNSLEo2/aHvgaTGG0BWGVva9oKOL7oQvdpN20M6zEvg3flxRo
	 tS5IqB7w+4J+1qzsclV7BUZvs6GGQXmnx4E8Y/A1rdrEAHHmwADum3XH/57MDn33FaGY4
	 pvwZyql0cYH1tQybFv93Y5SyAnZ1F9bZyiea7i/cO8t6Qgv31Kmz8KsQG6Lph8yZ+lXg5
	 SFjIz39VH3AUr71knvQVN1QHEJGAt28R6ksa7f7771H7R14rOkqhPH1bN/oTmK14KSZc6
	 34TaK2KLwZeIazk2pEO5jQ7Ax4Z//M5sIDr3iEOJjRZB683ZgUqlwa2NEdPDPRtBylQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796919326;
	bh=qiC9192+MSU0+TaGot2SZirglZ1jbwL+VANq40hP38w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ISWFIWDyNQvs6aV4WLONm3t3wJBAyOlkFEHNnRNobx+7eYIPIy6wrlmElKa0jJopb
	 UbDYq1yJ87pH5OmsApKRsTU7psvt3VDbYsYZgdn5tHFpovlGPt4xrMwp6U0qZqOQs4
	 mQenJf0kWfxu6PKWqcMUbclFqEeHBsuv4mNaNKG2OytLsxz6CVRw+YgWQN6nksMHQl
	 6c/feWZ90RmIVV3Hp7NQ4VpwhoXDCyzaMZSpJS8ZurRYLWEUeCr3lnZ92D7RC675ln
	 UCy67y7kjYmGfalg9/Ed2T+6OCEWJ+AN0+sn9HZmzt8kg9nL8Ll9/hapqT/YCQHXw/
	 C3QUGgp8rEKBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A74A8204B;
	Thu, 10 Dec 2026 16:15:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E91EE76E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:15:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D9E63400C4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2meNokQ_cs5N for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:15:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B090F400BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Pl8aZpvR
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B090F400BE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:15:22 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgngxBRPVFYYXbgngx4t6T; Thu, 10 Dec 2026 17:15:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796919320; bh=PEDZkzizjMyNZyEjKpwO5WYO8ICXfFsWuRLCKovRQp4=;
 h=From:To:Subject:Date:MIME-Version;
 b=Pl8aZpvR39QkJ+yddMP50GPPiMlNb0SWqLWZ/O2pN5juv4e/FXa5h7BMupWVZgzEQ
 WtBtdMy3UVvMbcI+l4xmdyvGbRz6bSi94VTUM70zJcEVqtUrJIcyU+b41LInPJRE2a
 ODOkzdMrShf3a4iJm3UaV/FByJiUO5+8XTrBsAgFK4xAQ5+EMVMrlC3ea+6RB5ha1B
 Y6fjbTfvvMj0Czm/1vAdbx6iyh9G9V00xkRJeiP3Hayl2m6kqoGMjJz0U3CvHcGVME
 7d3i2Vzw+WNgQAc4u6O9QBCYLaEYh9D3mzk1PYnE88qT37ze/ZvNun1/QF2Uv955jg
 JwmcquM2CKakg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 10 Dec 2026 17:15:20 +0100
Message-ID: <20261210161520.1594200-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260204192854.1471862-1-bernd@kuhls.net>
References: <20260204192854.1471862-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGeC/QMKeiEQLJuz9+0ahMJoKzCsA5SQ+zi7agjm0xzt321OYH734M3rCKk9mTMadx3HqntPj93rYVC0aoVaIbiNtml2vsUOflGYcJI3iRhVIXLJhc1S
 wQN4bfXvzQBESkZEX/XRIB2oYbbC11ZhrSv/bjfH/lN7FGpgoqxmQ9ehb6Liak+jGYVTI+FnHJJdf9Gx5b/SIjvpxGYD1Mf4BZY+Cy3H5eB8vneaDOHH95SN
 19Bi+L76GTflPBIrloSSxl0IwxNZasLd8VUt2NI08IlfJEKwwjnOE8qXN2TAJDtP
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: fix cmake 4 compatibility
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

On 04/02/26, Bernd Kuhls wrote:
> +-cmake_minimum_required(VERSION 2.6)
> ++cmake_minimum_required(VERSION 3.20)

Buildroot accepts a host CMake >= 3.18 by default
(BR2_HOST_CMAKE_AT_LEAST defaults to "3.18"), so with a system cmake
3.18 or 3.19 host-cmake would not be built and configure would fail on
this line.

Either:
- add "select BR2_HOST_CMAKE_AT_LEAST_3_20" to package/ne10/Config.in, or
- since this is a partial backport anyway, use a lower version (e.g.
  3.10, enough for CMake 4), which avoids forcing host-cmake.

I'd go for the second option.

I've build-tested on current master in the Buildroot CI docker image,
aarch64 glibc, with the system cmake hidden so Buildroot builds
host-cmake 4.4.4:

- master: fails with "Compatibility with CMake < 3.5 has been removed
  from CMake."
- with your patch (3.20): builds, libNE10.so is installed
- with your patch changed to 3.10: builds as well

> +Upstream: https://github.com/projectNe10/Ne10/pull/296

Note that the PR is still open, so it would be nice to say "not merged
yet" here.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
