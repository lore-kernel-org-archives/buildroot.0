Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AAE606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IWw+oCmE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Qu4byqps
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE4EE40B4A;
	Wed, 23 Dec 2026 11:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jZ5JTCUGLL6Z; Wed, 23 Dec 2026 11:10:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08B6E40B40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024233;
	b=a0nGLNgYLwxCjLxYoH3YACgrEhZ/3uIYk/7yvzATeICPdnI7UBH0P0N1BtEYzwpW/xuC
	 9A1S5gclFKUku3sVqkNWvEMDeNIABbsB0U8I/CXIgaAjcE1rMCsoHVK6gkNPKFJI7qYAO
	 CunAEO/a6FMtlFxqt+4u8luKJtByCcONvSjM1HZGk+d4ZDYSa3YACDU/58utm92wpUoxd
	 4+glbp4rVWxTK5XDSzUQeztXj5qm2Mra+a8sTwb3sutN8PMKRcEFZ30600djASZY3DGOk
	 qFy34luJA0uZfjV421AKs/jT1287IGh2T9aUUPuwcTkgvc3Xufe/5l6zEkuF2EBgt7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=f+1ifKNMvWdoDqOUJSuCXPMXs5fy0DNyqeAHrFagSGY=;
	b=NZzPa42+AGc2/x5jgEEv+FQcu3QW/sozYlMgoOtPv09/mrNPgzmoFffZfu3zvFBRIFaI
	 45ANF/2gT4OnX8wWm73MjuGKLYFlkm0U2aieajctiDKA2UKqFeseJ3NXasT5LQuxtK6ip
	 E2grGnFZi49ljXTPbh3ww2WfrY77E3uZ91mTDF7rvtsYVeH+5pgsocFTw5CsiukymBo/j
	 8X2Vv5WCPDyC3h8GpKjRLlJ+DWNVitUv/ag56zcVKScfN8dgdlGeuVIRiIGLKf8J/ohwK
	 lqT4i0zqXAoMrJRlGt43f4czBN1s07c/kgjtSPL+1qUndIaV5uNxJbWOgCGSmR2xzKA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024233;
	bh=f+1ifKNMvWdoDqOUJSuCXPMXs5fy0DNyqeAHrFagSGY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IWw+oCmEyPBWtA0xX8HbgTTy8+fhmkXTiLhnVltUIoY9CthsFJY1nyHjk4Zi3uTs4
	 68e8oBAyShhGWnSy6ufJTkY49TxgseIP9xRL7fsK/2axhHsY3Ul3zdPQqfCvqtmRs4
	 wL0lxzRHi5bY8luXJtZ0V2SQQUI3LzDx7KyJgVid1K95uz9w/iH/3+vRIc7UPflWxC
	 yg9kJs4m3XrGSYbWRQ9Gf1TFd2dOmn6OvICV+mehf3ygdSOKtMQXrePitTWx83cASl
	 dy04OOPfobsQxZTbsJo+/K1QBk4rc8sC4doDtc8uCfKJHN+V+5Lw1rxa9jfR3cjWOb
	 3pHi8qCjP7aTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08B6E40B40;
	Wed, 23 Dec 2026 11:10:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D88932A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BEF8C401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MgSUK_3xCZRs for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 89CD940120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Qu4byqps
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89CD940120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEhxTVL1V5J9gKEixEZpl; Wed, 23 Dec 2026 12:10:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024224; bh=dRWnANe04mfUW534Dm9C2KxxlUipnpSIxmDc2ZrXcJo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Qu4byqpsYJ0acipY4Hgot9zKb+0oT9x5TUS5sTEtan03eBtMz7a443Hm4ln4LU7tD
 c7bj4Xwyf66VUAQw4d3M2iJBf1OSQn4rlYnecImliAo2OintCAAwMu+nEdMsSadzW+
 0e1qIWmw/e5cLYsEFAfpwlfniOCAsfzlbM3tbZ+8PmHhDH4Igq3CROXEturQMkK0Ao
 IYxkjZFRbz2LxFsIG+YR3m0InN9VosJFY/0SqVJBzbBG64v5y90+6gPQajgOWWnELm
 s32yxVHhVCkV1C9qaSuHIDol1xEpKLw5SjzaL5nAmRWKyEoXgndplmgPNJ0AMxYeY1
 fVM9JHZy2BxcQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:23 +0100
Message-ID: <20261223111023.1765509-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-13-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-13-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRKyR04rLxfkM7W3S/qWRh1MvxohTsp/Qb7LrewdneTbYNPwLOmzIKlK7Wpj/YFHShIZ6KaBfO6f6ZgFHPV3MoINoaD6HHoTT2z/Nl81g0GzSIlIgKF
 C1iVytWH7/BPU5i+7Yoe/7+vTw5/Vkd6oWaeOGIWTkTd3o7Lu+AabEG6HFUUK2JWbnafV7pi12o7TbH8TZATCGdmm9waxMNNwNJ6hYXepMX63mdMn/Jd79IE
 5VXqRpwL4cehpvFTM6Csp3Sy3nHrf3KkEnpX4OjkHmzcSYp5v5esMNDOzisPsGBqgNTfdU1Pu91Dnqomjns+eg==
Subject: Re: [Buildroot] [RFC PATCH 12/14] package/freeradius-server: add
 vulnerabilities details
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

Hi Thomas,

> +FREERADIUS_CVE-2002-0318_STATUS = fixed
> +FREERADIUS_CVE-2002-0318_DETAIL = Mitigated upstream since version 0.5.0, NVD database entry not up-to-date

Please use FREERADIUS_SERVER_ for all four variables, including the pair
for CVE-2011-4966. utils/check-package flags the prefix and
freeradius-server-show-info currently returns an empty cves_status
object even though both IDs are present in ignore_cves.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
