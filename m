Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D8A606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qX0Gl9QR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HTO9LvDx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56129406C3;
	Sat, 26 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qkha20bN0WRU; Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 567CC406A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293896;
	b=CIM0CHWOO2B1eKGMlyXp2+f48Iwi7N6RgFYHtqiHmomfckfwoalXe/SV7nFUUsOYbB53
	 OV5FtmRHZ2ycLSSUAcbMUZ4nnvl/9W8iu9WAOTABWz0wTvtljrAsKRjd5l9us07E44zgW
	 YftEgATVmmSbhtgPljYY00nbMrHqaMmGyE9KMLSeTQcXfT52uju7quK6f1wJ1BTwFipLI
	 b0myrhv8nK1eIiDJWQG3q7IJ7+qR9g1i+Mhjkh/7s3jNgj7Aky6ekx8WxzOA18azLZ7iI
	 5ah8shui0M9bxG+BTrWAa1qZ7o2ptEZoDDm17nbJvnwlFpeHWIL2AlkNRawbp0nhctQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8q5ScZgGWdHF8yBbpfxi4cUeoNeSTcNnWrbmwX+hIkI=;
	b=FR+8jw6Pef8Pdyr9t6E3FzG5kSe0ZKykskyLnHvSODtaw3TBc7zqJtzqM4EtaDKJYHPj
	 JUWcU/+69bng3pwgOhIxbeIQaumMKYSEtFQPY+OeB+/IqgCRqxFlirwLaLhDbxW2bP4AZ
	 3DfwpQhrKQF8g8XvsiC051gIoo8f6VQeADffJLQeYc8ec8HLraZm5JFyBvhgCbnPo1ShU
	 z5xZJtpKGtA2osSggRdQtb+8rlabtX9jDKkAOMwTMiG9x3zqJm/we4mWbikCrM3act5XW
	 nSs0RlumG8jxOavDJWbuS1rhI9uSTcvz+bmq+45jhr0iND+K5g0+uK8QHeygCQbxZuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293896;
	bh=8q5ScZgGWdHF8yBbpfxi4cUeoNeSTcNnWrbmwX+hIkI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qX0Gl9QRqta3sQIYbCb1nFgwOkxMN/aHB8dfjDBsr4LE/ReIo4Fz69SIZlAgBrjqU
	 ciZCPkaJ5ZNuA4hT3tUFtuUvy0mUhNhn6OcKZ7j1mBehttKRwPMA0dy8hgJpc0czgO
	 sktZnfhvu7h3Y+evxDZyPrcXz2/dndWkGHoUacSSGDKvpeJP7s0GtZviYN5o3NOwOe
	 S1pJRQ7/zaBCZ+JYvHmaEVq0xpd8o/oQSfs8TpZ55aJRUlP3dmFHbgh0ZR9A8b3YEq
	 Sv+hvL7YQnAE0OUHFgyO+G1LusxBUEirmoo1p+qcEE5t6Pn40hdcYetcFNbPDuRgdL
	 xVIjPaSnApbbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 567CC406A7;
	Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75ABED3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 682E980DE7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQwmZm8dO7KZ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A68180D36
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HTO9LvDx
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A68180D36
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOCx7W0Oct6mhSODxIJCS; Sat, 26 Dec 2026 15:04:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293893; bh=H2AbPQ4XD/DyKn701eJilBifJ/467zBvxEksAnAef/0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=HTO9LvDxAhJyl8cd6OgUT2wykQllQZmRZEnzVVmufdO7wOxOYilomYjBSlZAb0uM6
 4c7HhyCb9LqRCDL3zGGwD1bqgfPq0mWAWgipE6vxiG62Fhkf572ftGox3WaMkGr+4R
 mXI6tzMZSwC9fdEel2OM+Px2HX+Uk5yTCFbR8AThjEebQZLvorgCpjVEfJzSWf3SW7
 MNLXlwx9UgCITiG8vF+W39hTGj5KLn+W8fJ7N4fPL8hAqXvLoxAt3EI6Ywapkagrvi
 jkgobkONZlZZSfeKYi6ZzaddGG17UIbVVG0v1cIeI7vOH2llyU0mZRATGulYJTX45r
 F7wjqSmSDNKfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, ricardo.martincoski@gmail.com
In-Reply-To: <20261107163414.560896-2-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-2-angelo.compagnucci@gmail.com>
Message-ID: <179829389320.2885404.123229049507174280@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNObR8lo6Tsr1eo7juRfW1EyrkkuiwjOOCfxWKw5/3eNtaT9KN4Pm6ytDD8+M5aQmnIv9plp7NIxXwBPdhABm9ceab1BxszRnXILL+cQqs10NGuFH65r
 uIzirOFFnkkU54nRvh88ESq4veRMv9DKGir1VgCsXR2+pQv9hia6qXbA4PW00PsCNQcfVGcn508XSNYzco5UD8HJNR4zUZgnT7jo1h4dM3QilrY5GbEhOjZb
 0s1BK/FFqm21p8FwynLTih+WEfZfbaCDrsPZZH7Ykvl7RdObcn2RVr4ATxkZWBrlTL/Wv75cxWzCWyWYI+EvGrox0wy381YdTbpTOlnsC4g=
Subject: Re: [Buildroot] [PATCH v4 01/15] utils/check-package: factor-out
 check_disabled()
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

Hi Angelo, hi Ricardo,

> +    def check_disabled(self, line_before):

I ran the checkpackagelib tests with just 1/15 applied. All 366
passed. I also checked the two callers in utils/check-package.
Both the per-line check and the final after() check still use
the previous line, so a trailing suppression keeps its meaning.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
