Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CA5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B6RtMrCH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NEa/lZSI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 929F580EBC;
	Sat, 26 Dec 2026 14:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cL2h_RYzgyzp; Sat, 26 Dec 2026 14:05:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CAD5080D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293899;
	b=L2O6/9Eu234rxd8k7L2ww4sWFRZRXtoxtsqkIBHwxMasffj0pjr21hg1O6TMFUKpOTUu
	 efoAr0ZS4fXH1rq/zLSA2NxsklzW45mENguwGylc7BZFUC1aoBkjFyv+KS6/PlQLHLdI7
	 aHl1mXOqkPByQyP/uHAQ6vy2HczpfXo+aFaTjSIo8Gzc10S1TjUk0x864E2N+HGQTlW1y
	 IE/GRAecO9I3T+005isrhJ8H1GLoIe0Qw1u+KlJPded68stcKhPrxTjCtgkxjx6zcWr8s
	 fQV0Bd/HktujQ3TtBU8hALWHtQEv+5jOfhiEW/JYbNMNwhibBXkdDjrr1jgYLGDst/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293899;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AxsJnn2tGRtdFD6k/MwF/xng/K5zmNy8LRxxUY277FY=;
	b=fcUo/1SQyUVKOChamfFlLf9NjA/1FgBu7U61L70RGZrCM62MSFELopGT+h4OdK3gBqNx
	 e6K5IS2HWOkPp8L+anrsDUnyvwP7sCgCB3bmi52tw1h/Lvafqb+B1vGzqlircXG7jMjMR
	 XMKBoMlEw8dFCo6mj4NhkpXewupvGrtjME2q+omz+We8fmLXNfofYLR2nMr9ukDwwQUza
	 /IL0q5xtSARq1vxtIbIDRdDxcUX/1IMZ/z177lpWy1vSOmsXBvIAU74u7d0AfKxoryGky
	 bcrZxKyXCqiHXhfKobH8PBQ+EweA4xtB4YZFFzCT44ag4eKhv0hyWL4gXahQpujOaMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="NEa/lZSI";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293899;
	bh=AxsJnn2tGRtdFD6k/MwF/xng/K5zmNy8LRxxUY277FY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B6RtMrCHiAmYYjbpF80SZNMzqFK0pzydnCfiW6xHXHsmzgzyWFsgKEmJPIrbPyZbn
	 ywfowPqM3Yu7CTjm+L55r6g+8ZuAGeqwHNsQAQIVaeoorNLXpBRb4KF1yT19CiJG4h
	 PPT2whxO5IkJUHZYgWuoJyqfjHCmZGJVgajycIYgODbBNNl0RgiSqpYbwxOb9ey8La
	 8lvB28QZWa7/N4Y+l+EFIFovhfWQWfYQ6n7mMjgIb0l66nABA3vvSHMNfZZdpUdEmR
	 /3v/FeIHIrOOE6ftUJHXoy9Mm8/amn6eSs1Cnk5Cd6F2fW4uOa1BnLjWYnttUmFTyK
	 fsFUj5g/rt2Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAD5080D36;
	Sat, 26 Dec 2026 14:04:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8654C1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C4C780DE7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kIN3XvMstFKV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 918EB80D36
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NEa/lZSI
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 918EB80D36
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSOCx7W0Oct6mhSOGxIJD3; Sat, 26 Dec 2026 15:04:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293896; bh=wDD7+p5RfYACn0A3DC4UdtOwTj2JfSbIARqA12vAY1Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NEa/lZSIM4wdPfnexridCuOGz5dMjW2XG34NcdiUkYFdN6QFzFEFQ8EPsAc9lECIS
 sQ1psqmmqVx3IzyWu8Qr+HQYwDFKJp/1wADAsJAmkAfMTuAUXJ7pTmii0wk//ED9t6
 iVTRsCAo+CLt5Fi+rNbiT/D72U+ZvawwhBF6nnQFhUj4qbawTbLec8P5WcWuIkdf9n
 CoBHpT9eN249S1lYLZDwwCJu7HxDvLcDskw64G/UsV4D46BW3QDNkrremXmr7jEwz1
 C8oZDe0Iqe4NDqegRAELx0QF3ndf0adYhxYBjYIBWs3avlP05BIWgszYpO2kQYchIo
 7uDB2OEWN5n/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-6-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-6-angelo.compagnucci@gmail.com>
Message-ID: <179829389622.2885404.5182549267584437467@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfASyRlQDr6Y3z3USQYAn+O1d07Fn2xyRDcZdOdQ7Ae3qV2rbwWsojgY3Z2ZGDJ9uscz10c55q9/GommpmdoaguFQTz+dzlBICqfZmEpC0rf+WwTxPvq6
 TxtLxvhrvt2YKQdjoEYdBz96t6w/fd6Exi/w3YhkyimWH+o7fuyxmvtn4yYVDEY0ktUa/LBF/E1xJKyI/244slV5w2EvQgtdtpJT6/CWASMHPPxfTykT2QXf
 VFks+oVAe5i7pXinY9rZdCnSHz26fSqm/+C9+knW9xlJk6Xj93dAQqf4jl5nFBIt
Subject: Re: [Buildroot] [PATCH v4 05/15] package/fbv: drop the unused
 configure options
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

> -FBV_CONFIGURE_OPTS = # empty

I built fbv with both image formats enabled and again with both
disabled in a minimal configuration. The first binary needs
libpng16 and libjpeg. The second only needs libc. A static musl
build with both formats enabled also linked.

The switches still control the dependencies. If another package
brings a library into staging, configure can detect it anyway.
That's existing behaviour and independent of this cleanup.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
