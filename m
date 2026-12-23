Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF9E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p4FMLL6e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=e8q0PQLl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBAD7608B9;
	Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwDzdPXjFoJ5; Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF39B60AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062663;
	b=dskbCwBslGzQbsTokOI9ODSwW1xNjPZI8INdISkxKaQti0bpddt09t/ESJEPPGwQ7pTt
	 EmaxMGab17owHZ9J0Xbjq+6upq6TRfXDz8tdIojyojgsES9BXnIGNxFR6kyYBxKslr8WV
	 EV6V4Qce3c4mXxmhE6s+IPygP1tI7e52BV5gPqFcOgz6kf/lo+9CHo8InE8wnH4nuDey8
	 4Nvs0nfuWrQtBILCPMvfM7fBClEQaSGyxUOnfUwkbcSwYYPq/oBdS85RSCKThy3NIBhn0
	 xrD7uS4Mh73QTL94pGFgIHQMZFfbtA4JxNmCgH/IjYk5VrYDocc6iPxIFlexm+LJGGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7cft6r4Phofc6pofUYzaeVlJVq+Po5hzEgskgpweirI=;
	b=da33Xzrln/VEfkew1rxdEtX7ZJUVWKFg9Y2A9A5hzHzEKsk8rvcaoYnhdY8jT4adHDrS
	 u/HKmC2SDj4C/RmvUzvhZL+8kdOooLDNMJ/n5dPFMZWZ3s1vS6xxtEezUGN4SZ+DjNt0G
	 qth4eMr8m90V5bQGQK2dRC+qdbfFldLk0cHx4hUW3qEiurzvTsp+VK0JDeIroBI/t5Nfn
	 XeP3UztYUiRZ761aDuG15QDuOh5E3DTvkgTM0iCN0SzUdtBNwLZgB+sDGk/Tevn3J4lfJ
	 NoHssuB8mHCJdzpSluNbho98gE0wR2aNpj4Sfcso8xt3S9rwgL0S4aPBMko5W7egz7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062663;
	bh=7cft6r4Phofc6pofUYzaeVlJVq+Po5hzEgskgpweirI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p4FMLL6ehVoEiDX/WfowMlNyWqk3RVMp71uqQVvHmymrDk3eAG6FGB55FTm8Dgos3
	 erDc++El1uzB2Tc2Q3/GsYJ2FMyApY8I0B8BTpJLnsALBagKD+PQEuzRjots5mMQH3
	 Ylmp5D1DvW51yi1HaEBKXMroJbPU/SEvkQlSNedMEQyzbYZZOxPaVPUb3/78PF5UxE
	 KUXoAQ162Li/ELbrTCmR5nmmooag4elFM8HgkMT4G92XYA9Etn2266S3IEnHRa1TA2
	 +f+rcq4L4SZXtuGCz4uj4jsBZ7cPAqvTLlQCC6IgyaFEBlCcal/m3z9MICPqSO2V+p
	 nA2KzRwIxpxcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF39B60AD6;
	Wed, 23 Dec 2026 21:51:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BD362F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 12501400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PB_JiQ-vy5UA for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2488F4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=e8q0PQLl
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2488F4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:59 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEdxpeiEkTaPgUEdxQkXF; Wed, 23 Dec 2026 22:50:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062659; bh=G0xlraJKeWaghihXvurHq/Du7kJkXFPFt5+y9qD0BMM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=e8q0PQLl65s47BToIcuw53IzKDfjn70YSW42pIIWcPAppKO8zjmMoQ4qnsWRvXLep
 fDOOP/K6vlQNZ9km8NEtZ3rJvAhGfabOjJhv9C3aowFce+3nNJ6OzwT0ZPulF8MjPL
 2S5pOL5tR8bBDxbkT/U/YlGKgYHWgIvRmNqiPeeGIxRx/Q+XnEoOcowT+GAyUNphB2
 EmzlnkJ7cFSoF88FMEgp5M1WjOtYYTkX7Y1bHnFdfmyUspE8nwHjUvidiz7R9job35
 oZpTb6+gfqQjHHdykw9B83gu9LPaaWqBnhxvR07nMaOkYIMILUybw7OliaXu72gojK
 n7ZBQRHtkKbsA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <a3ca11ad3e18a764e8bb4f4df7bd488f07ba88a1.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <a3ca11ad3e18a764e8bb4f4df7bd488f07ba88a1.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806265974.1821916.16316450646601743007@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKPBftRh1WZNi9wekeOlvM3RBv7hWMeXGAvBHyUqm69kGMpNrOVhUixci46qE17TW3yRwTh28aPvBkWJE+O0HD4f5WEPtF0HZs3897BQualH81nWssZs
 mocj8OXFxU0JyyZVyLnKd7FoVQsJfJDOPZf4xe7aoGfYqXTOzKbc29hHDEPIKhgEoFPDjS/1EgGEuOsXbtxJi+rRYwRaRVTwmXtEHAFS9McC9KzyoF6zKtqf
 STKORhxLdGPyjFHRNfJ+ycYUAm8jbwsPKwWcsapVpJs=
Subject: Re: [Buildroot] [PATCH 05/29 v2] package/some-font: new
 pseudo-package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

>  config BR2_PACKAGE_FONT_AWESOME
>  	bool "font-awesome"
> +	select BR2_PACKAGE_SOME_FONT_AVAILABLE

With PulseView and Font Awesome selected on master, I get
SOME_FONT_AVAILABLE=y and Liberation stays disabled. Building
font-awesome installed only the four Font Awesome webfonts. I checked
the character sets with fc-query and none includes U+0020 (space).

Could you leave icon-only packages out of this selection? A user can
still install Font Awesome alongside a text font. I also tried DejaVu as
the provider and confirmed that it suppresses the fallback as intended.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
