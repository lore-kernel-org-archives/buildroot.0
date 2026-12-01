Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A961606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CxnmlYMy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E846B81ED8;
	Tue,  1 Dec 2026 22:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJ5TT0TzEAZc; Tue,  1 Dec 2026 22:26:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CB6981EC4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163976;
	b=cFZ+gwUmUXNdLisb637FpH0b8W9qx0Z5z89NrAz9+meQBjl5FZkY5bZvRrEdXIMYiqVs
	 S3INKKUd0K+ohGQyclOqttzFU1Hv+zI+4Qr2EubN6EKW5ZmfH+QK0ZJ/ezf1+p6ZQZXCd
	 8DDyIBDHHURbikcvOMj7AcjSAPG0F6hdR2XhoTwfkp55AeKVxZIzZUeCERCkuQSh4D+/w
	 2fiqcnIAyS+mvedrZ0z79UjUBdD35mSZF2rSZsMH9qC28dWHgcyaBI8ZBn4om7S8C5Pal
	 js75LDw9fL0fhHg0X2yb2msaeWYNnhoFNu+k17i2RlCxr2nbwyhMwg3OTbK3oOIeyew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=JoSvqE9nr7qkihbvOiej1zryBqjUeaHHlJu6B684KZc=;
	b=S4fhG2l27QRDsKK5jC+Jm3ryoqjD6nUlF3O7kW5dGnNjybGm2ybfiPzkh+cYc14TlWAD
	 1n8ohlxrbdW5fF0W/gMG080ZRuZFbExvezf15lMY94j/8NxyDg6mk9kN+KO4KK/EzY+AN
	 E7zryi7LR9PU//LpaUbmhL8u+/N0FxyzYRwYP7t+NTYmdW/boG5LqbqywYA1O0XtFFPt/
	 /TJG6CnGzTvUBX7s3CVeLGgy7ikaYtH4fZB1tfxxPJPMva0Zald5G0UGv9HAvkEWEmvaN
	 QBfXVoN4XHwnUtLuIbXm+GMeP5OwFDSoR6NZ8y0C010qf315pwoVV+mPiAZBJYPjTXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796163976;
	bh=JoSvqE9nr7qkihbvOiej1zryBqjUeaHHlJu6B684KZc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CxnmlYMyH5zo56CZTrwKGtPmJVcdcxmSostxjfg0182Um/+2uXuy+nwwojq3g2Jsf
	 nf34wB9uvDtfYoPPTldYbq3QIa0+qRI0cBzDiRn7bfx9hgRFOA5z2Ik0aUPkQZX2d+
	 XUcZJxIRwG0N5DfmCVgnxaM0IO9Kmt2GvprqtRqOUrYBMlEoHkuVip/HzgAGqmyy9r
	 pHpzVXQRZzc25ypKHQKvfqZ37j2hdTS/vaFYoZjT9b7FgQFjta0SMrrhKzZPHeaFfl
	 vQ5WYTi+CxSOKnh53dAwgc5QPG55ks4P8fvV1In+eaSm81Riuaw9dZdlpVe0dhDQOV
	 25jCmTG0dBoww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CB6981EC4;
	Tue,  1 Dec 2026 22:26:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D9592E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F40284018D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x19pGb-A4qJp for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:26:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F3DA34008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F3DA34008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id A60EE19F58A;
 Tue,  1 Dec 2026 23:26:09 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:26:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:26:09 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201002025.1461003-9-james.hilliard1@gmail.com>
References: <20261201002025.1461003-9-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d849665f2c236f8400707c2d8996785b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-telnetlib3: security bump to
 version 5.0.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 01:20, James Hilliard wrote:
> Limit memory consumption when processing compressed or deeply nested
> data from untrusted clients.
> 
> https://github.com/jquast/telnetlib3/pull/152
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
