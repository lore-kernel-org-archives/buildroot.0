Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFEF606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YsOTLoUo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lj4XvrwN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 726B34062F;
	Sat, 26 Dec 2026 13:46:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AvqDCgymhCBd; Sat, 26 Dec 2026 13:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C6A8405F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798292759;
	b=Ihf3tlwa9JKmEAajZnnPCZE+Fc4IfJLhlbt36lrRtjhgNaX2fGLXSZe3AXMeKEYpAZd1
	 uLMN6vJaEqQR53tIu+n/HUCZJt+Y90ZKuFZVBTRFMCTzHAcb9qgbyoNG8a+BgCrj5DwDf
	 wgDUMxgdMkWN/jA5VqAa6gZ0V6zsnR8dYc4gGuqGQxQCD1At3p9pQLyeuaUkDxGtnzC82
	 QXYV95HG0CNy27ZF9VIldbL9hYT/LEtn5YEtV5WCtgNQwBVVOfUYBxeQV5TrD6xxuUoxY
	 TPjcNCbS9etaUC4eGyI8tPof/KrUtClkOXDTLDxaqawrnTk8YOl83fCsc7s9sT+AwCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ye/zc/nTf4bwuofacMVj1gGaq+fasptIkcKk8ngqjSg=;
	b=hjxYaw726TlMrCVqsKercQaYNiVSIbCtIWcxwTpYBPMJS+5AVvKoEoTq9OOV7tbcKCt1
	 dF4U0A1DYsCCYTM81qmrM2IxNxnC6bFJdgYuTksskPYtXz8Snq/cUgYz8kVjW5ppVGtwX
	 qgcax3zoOIne3+fsXpp6KYVnzLpyZtDVMT1gr4GaoXMVhu0/zciDeGyhT+plsejwcFACy
	 fxNMUUQOwzShix4dpTgVdRkO3OfTG0vjssq1EhH6kWrDSjkmKcKuQSjjlrS+zuPPhNx8g
	 reiaIdexjB4jKADzW5fxhE2ggnc+T0wSBRyepV7ItP1HDiNt+yPc4QbdaE4QDyXwTAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lj4XvrwN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798292759;
	bh=Ye/zc/nTf4bwuofacMVj1gGaq+fasptIkcKk8ngqjSg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YsOTLoUoMHHGcCMZgFaIImijKtKj0J3uDdHxiwO9HBx8uKEInRAD3XGO41t51F/Zd
	 g9OfBF61D+xThyu3Hxqk3HsBf0q+UJxhZvYzEA028MWISvzKX1xfSg4ntCPI8Xrnt4
	 vnMCtq5E1Az/hT/N1lS9m45W0fusUMSf6FRXPWi5MG91iXXNGnMxB4h4+ADjoOGYiJ
	 MEzulI5KuO9VDCwCmzb+R667qRO1fT5IjTo6WgGut2AnIaJ7+qaOUBT9rwW6hjA4Pp
	 jD0hN84J7Ou3JsXEi0hSPonE/cuLPCW1e+JIhRKDnOtkcLRu8yoiA1CUFLPLgIODbU
	 T1UIjdJ9FgNSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C6A8405F9;
	Sat, 26 Dec 2026 13:45:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 072BED3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:45:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EC7F4405F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZ-yHOGrqT-P for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A96DD405CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Lj4XvrwN
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A96DD405CF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:45:56 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so2511711f8f.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 05:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798292754; x=1798897554; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4azgdjLxltsrQJ/21y/4cq9YlHGUwP+hKtyOEIHDLbs=;
 b=Lj4XvrwNO+i+nMe4RxUKGF0Fu2LbQO6+yB16kRjFv+P2/BLhiGIuI/zhtp7RQwfxDB
 4lLpt/0B6DunWIdwLvxgleABu3FDkw9poZvd1kRy4ULnd3zgpvEWrFN750Ww0s4w1nWB
 90lOTmt+RQWIzXIKFYVzl+2m3HOEgxEDNkxcsjRY9lzADe/DaaEm3un1bEoezGyQHqIy
 qweQPg2Dh5w8cdXw9Tn7mjz/oeX1g6f4QbBAdAyBYosa28JWuG2g5VshwTbVIX6aGuJI
 /qamTkvDJxI61ISCPp54hhpGzgQZl2KLun9HxvWZHcZpKE0TBIqfPxxeryDTuP1ZtIdI
 Pysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292754; x=1798897554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4azgdjLxltsrQJ/21y/4cq9YlHGUwP+hKtyOEIHDLbs=;
 b=mzfSmLhZx1oYjhTDIurNosp4g7e1hvy9lg74crry1G4vJAymuuHaYbjq5Eus1K0+G9
 sGx73wU3qzOScFW/qdeg5Y6VyTWOj79UkNJT4WmQldQ16Zg81OV9s9s9daTyUkkg6O1W
 Gxh6CbYB4NksiENZ/xsw0fUJqOohJJJgQAPogOYrsmliW1Wkq5RNhAqj9Rpizhu2plJZ
 eFTOXdr835UnCdtAgqKrxsnpAcF6ZPdpU1hOdoMhOk3H24wuKC2udERw2Nz+sVvinZo2
 WboARdM+kwly5EGMTVdXnO8ct4kZRUkShBI8bQSL7zEROfwcwz8SA6FQuDN+3V29AQLP
 eqZg==
X-Forwarded-Encrypted: i=1;
 AL+hErEM/TOM/tpAsRQvsS7NHuxSkKo1jN5AdSWQJ6Gn1GVx54/yPM6GTAB0i0kFmo/OvtlnYAbtmYY3lGU=@buildroot.org
X-Gm-Message-State: AB4q+uFCZdtsGnvC91lTCZoSBsZDBNpIrC9cYZWSnHfYvVsNA8x3u5Bb
 UldG9CgPEJC8MkfvDnFzMHhEfRJxnXadt+2/5s8gHAiG6uzPLzXX39Fi
X-Gm-Gg: AZFdTZeU7pTVbqBpIa6BtJEBSopqkd83E/mH2CwBOfo6Qk6LB6VC4VgxJHKXztYVHj2
 Sl4jY3TGSUXYbHoHH2vsGM9UG/5WOc21OTmzRNDmPp2vU+49VtU5YAt8PHUxscF91956W9jV3qc
 egm0Sza7Y+45orKmN/49Ct74mx5UbumOD/TXFfEaeLrgXulG4pjSY5iFsdpTe0lJC/bZamkEv7t
 Gc+UOhNzl2KN62hCyOZ0xbUXPZFlprKkijuvAgxp1zupXD+v9uVUGYyaIoLTr6OPQ5dClla5T31
 A+fDYozqKw7VO1LmKnxb5RKZw6poiJ9Silg0hHmOBycDATZsmMKwo7Fv49fcd86KMDdoxgNMkTj
 Hbefwgo6/mDMLNSdSbt26wLdvuHyfjnY9NbaXmiVbUabHUoaP/c6SD2QgnPn7nBrvqmd5xXns7o
 kLHiScI6JX07nn/Qy+agwzWqnWrSemRYnmXFacdPMR2GGwkFqd4r4mTMP36XS6Sc7q7ne/y5nGI
 Zu6CYvVSHFPM8hccZuq4/ncjdcB2idz91fHbDHlbUtfdCRSohkxMPwIiF8GGYOXm0rXvusCCdnh
 YbKVHBUHFZ3cM7CIyhT6Wz0VybilF4m31tigpid+Wj0sv2O1ZatN7VpGzTg351c628NSkejq
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id
 5b1f17b1804b1-4bdcf8d69edmr232715515e9.20.1798292754311; 
 Sat, 26 Dec 2026 05:45:54 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm23227681f8f.39.2026.12.26.05.45.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:45:53 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
Date: Sat, 26 Dec 2026 14:45:51 +0100
Message-ID: <20261226134551.3423936-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay73U4CKcoPlP9KB@windsurf>
References: <20261030091538.1773417-3-angelo.compagnucci@gmail.com>
 <ay73U4CKcoPlP9KB@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 2/5] package/libcupsfilters: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/26 00:09, Thomas Petazzoni wrote:
> > +LIBCUPSFILTERS_MAKE_OPTS = BUILT_SOURCES=
> > +LIBCUPSFILTERS_INSTALL_STAGING_OPTS = DESTDIR=$(STAGING_DIR) install BUILT_SOURCES=
> > +LIBCUPSFILTERS_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) install BUILT_SOURCES=
>
> Could you cook a fix to be submitted upstream to make this unneeded?

It is already fixed upstream, after the 2.2.1 release: df7e1e70993b
("Makefile.am: Only generate test_text_lorem.txt for make check").
I'm sending a patch that backports it and drops these lines.

> > +# Ghostscript and mutool are only used at runtime, through their
> > +# executables, as is Poppler's pdftoppm, always enabled.
>
> I understand what you're saying here for ghostscript and mutool, which
> are handled below, but I don't understand what you're saying about
> Poppler's pdftoppm. Could you clarify?

pdftoppm is used in the same way: the pdftoraster filter runs it on the
target. But it has no --enable/--disable option, so there is nothing to
handle in the .mk file. I'm sending a patch with a clearer comment.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
