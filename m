Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EE6606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OfZl8n0W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y+uesy82
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF4CE405E8;
	Sat, 26 Dec 2026 14:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QEt_8LWkIRfQ; Sat, 26 Dec 2026 14:08:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1BC37402DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294091;
	b=HiLbHqpy6WOhvXTlBwdPqsxIxrJV26GzlRGWWiOcnppE9f8cL0G8Loynf91ml4brmsk8
	 WiJQUKMJF1sD32FZtyii0Kwuz2F8gKmurdEptv258cFnOHYAwDM3Df3BtyjSSusUtiEqZ
	 saNgb7rt0O4tU8ZLyfxEKzuoiM6MpUPhQrLlsOCr2Gh9atepMgIc5+yuoYbyxldl8ifJ5
	 qMSpaZ/GKVIIYEajxkuiddd06ZAQHz5qHEpTI/6HaWyuWBvhZxZgrdT/7R8qEdVZTIdJY
	 rsZLfc9gSpOsMSfMtNy18OsW4WYeKzHj4oN1VFwpIkiWc3xBhqKoVVWoYfoYqdHekYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=m9lThFAN16EOXrtmVc28pF1MKqmWuOjPFLvzonaBOYk=;
	b=YbgWC9Ph7TtIiKcaLz3UhMnl49CLxsPAbc34WqDlOSMVETszS/dl3XdwfchuoJ8FSBNC
	 6KjOSVbW2YlDmByAse+vDlBVS5feIrHsLSUK4zH0NPTsz1nMidVwpAyP5fhrqbba5meAq
	 LbSmx+6PYJEA2rPboLBp5cowYBGmlZE9hVXLAFn/SBcZudoWQm1PXcHqoYWnR2Yr8i1bC
	 BQixRlgiWWr9pDKWVPIryu18mPh2qTm0BB+MQNOUBslitRC/CE+lVXfNG4qXJE5awiAX9
	 FxjDxuoafYttd8CpCWMk+/c4Dk2Li7WXk0M/+6dMDIaaylRTtACpCDSV2BHTxmJeiNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y+uesy82;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294091;
	bh=m9lThFAN16EOXrtmVc28pF1MKqmWuOjPFLvzonaBOYk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OfZl8n0WL+mQpEnFUvnppxKbnfqvnO1CE3HsXiRaTsJlvUjBVpqGurNF+Kq1WBWoR
	 rR1PmoEleFLSLrqS0SveEO+IQTUdBmaB0TFUv+4/J1Coc6PZQ3o3nGxschUujJxfO3
	 +WiIv9BiQTwg04XC5d03G/RRrGA2HjxWMfIwvwTI/3/A1nGyFNBlO+ZGR0+PBES0/M
	 FSf4r7W4L1N4AXS+K5NPmzewwqbNMVhZX/x2oQojg+tULUzbsro6+OIaF7OSBrKhf5
	 OwuUf7a9QYz6YYSbEQqH3ygNeihqKH4SW8l3UsC5SCRT03VQSaS9mDF62Wek2t91O7
	 1wD8KhRIr0IPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BC37402DF;
	Sat, 26 Dec 2026 14:08:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 157E61A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED7BC4051A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJaXKtZqH20M for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 24A34402DF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y+uesy82
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 24A34402DF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSRJx7XUkct6mhSRKxIJoi; Sat, 26 Dec 2026 15:08:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294086; bh=WL/V3WRsUx7OlXA4JNVw8h1T8NzctC58b9fcbMZJSNM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Y+uesy82mvbt8GDs/nN4noaTrCnjwpXy5+gudjHMxRs1z3BL9BWxoYBZZxcTgdvPg
 X8lQYjrxc1Ac+FAmmscuYJwyk2CmGWbwnm18+hydomyuZEJ2WL/w1M0tKo6UnVErVj
 yaQXGxk8OUAirisjq4kbpkuz++vHoouJrfIfwYjByZ930K5TaLBilh8USiHh8S9Spb
 EEr2r8CW1WVHcOiW9rFlhp6WcVws2YFedKuKDriuyze1lzwHWHNbW793Hxum9IJNK7
 4YoNCTKFdf7tE8RbejgXcHL58hcGAptBhCzg8GfdFm7bcQhPEHHIN+9WvXHg1jqRNm
 jw2BIMYaBXcUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-14-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-14-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 15:08:06 +0100
Message-ID: <179829408618.3112765.15044023641895678252@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHLJGZmX21bTYvHSTLAj18LrEkJY7M/wQHvWGrT2bAZSaiUzvcW/FUK7YYSEBY7fSeCjfOBUKkD5sz8eRMP2fNWMtTnI418ED+pYlIL3wfaJeaQdVlgQ
 x3KgZdAsbO4nX1OKJmp+FxXc5V+fy8yvuSsBffzf6NGSN04DGufvpXesqzO5o6+BGOc2fEShSAAXvvPkGb9/CaR7n/Pc6RJKUbB17y2eadDwlarZ5NajedRu
 xMrZIv4szdl8cTeMUDrF/X3omxefa3YMZfF+i1qPhztrPt286qaowYo9Frwjoahl
Subject: Re: [Buildroot] [PATCH v4 13/15] package/linux-pam: fix linking
 with the NLS and atomic libraries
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

Hi Angelo,

> +LINUX_PAM_LDFLAGS = $(TARGET_LDFLAGS) $(LINUX_PAM_LIBS)

With Linux-PAM 1.7.4 and libxcrypt on x86-64 glibc both builds
succeeded. The generated Meson c_link_args changed from [] to
['-latomic']. I also checked build.ninja. The new link rules contain
-latomic where the old ones didn't. The toolchain didn't need a separate
libintl, so this covers the atomic side only. I counted 99 LINK_ARGS
lines with -latomic after the change and none before it.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
