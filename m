Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53D0606A686
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 18:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DCNxf8lw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC45140714;
	Mon,  7 Dec 2026 18:23:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZWr7m9Mzldn; Mon,  7 Dec 2026 18:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4D0F40708
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667784;
	b=Um/WqkhDTl3kJYkWObTNbiQMoiZsy6PM2zsfzY+nOPQN/cusgdIbfnpFwrocLKsIy3lo
	 6di3EbYQrcrtxQl91uepJ8CVtv15A75zyjve6zhImKU62lF7jmqvXDoZYuMnHIHCTUs04
	 GdYu4VcJq+fbAivzC3BoX+fb4yRX1RPQN0aVpA56eArAaS9R6OwYTiE6b6R9+4Slt2UXO
	 4eOwsZp442ueMJVXFr9yLEuKkNU1ctVdZlQBmpK9IH2D0lY8BYQtoks+hmJ4RlE5g63x+
	 aKNEDp5M6DWCvkb/eb5Nyu+DNOEFv6BTfwo8rq34IgVacygcKWg1wblDMQzs+zK5R4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=hxARsvo3CsevV1dQjo82ncwp1L6VMJXLfgo9Y8FxU9o=;
	b=dcDZRHH4DX9EJV60q2Egg0Gza04qHJrjdFagRKof2001UDgF0VjEa6xbQ1kxg7/Xiv2o
	 6DdkjHj8q5daN768o7FIgP7QOtlFZQDr+fWXKeGP0+tF3dnI1/keXRgrH4n88zPw7XEhe
	 zlwnOavuaqKt607avfZ2XrIMurBPvYIZ1zWnKhbXDGphSqfsDK/aDum9wPEc2VCw0IlhK
	 /dw+OXrFOAGHDfp/KKQv/GDR9vvvRSwx3KEMt2+lGzjWxOL6APv4UmCl62zhO9Sk8Iqku
	 T9JdIS00Wy6BStSCP3qTKvPVO/78iQ5Krl70D5Gqx2jgb8O6S/d1acsXGfV7eqmC9yA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796667784;
	bh=hxARsvo3CsevV1dQjo82ncwp1L6VMJXLfgo9Y8FxU9o=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DCNxf8lwfnODogggJLuYrLOj3xl8XhLEk0FH32q0mBaCLqJoH5KpKNBG+aGgmhefr
	 RhFh+A2iKF05h9X7QARQQttyQzivOQQHE37StS/LYqmRkeKvsM0xDMyIfbLd5AeeiA
	 KivyxzHaLAfl/pXOxfQLtmSb/WSJb+ZRnz15wwSqpCOGE4Qq8W190LlGWWHBbZf3Zp
	 MpKG10TkMmjyu1WER/65jo3Vj72Mywded5gjjScoJLzcVYwuBRobLCKECz7r/Pa5Og
	 Fk1oeN4ynAWNBJcmLWDWHkp4BcCWHF4NO0pAP+/AYRNMzjve8n3HIrLJBK6eM5ftVl
	 0Yaqh9I2emp1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4D0F40708;
	Mon,  7 Dec 2026 18:23:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 87A82D36
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 226BF40049
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Us4g9oxVfPv6 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 18:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CF098400B7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF098400B7
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:22:58 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id E200313F846;
 Mon,  7 Dec 2026 19:22:53 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 07 Dec 2026 19:22:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 19:22:53 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Olivier Schonken <olivier.schonken@gmail.com>
In-Reply-To: <20261207155509.3458196-1-angelo.compagnucci@gmail.com>
References: <20261207155509.3458196-1-angelo.compagnucci@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4a18eb2496f307e89641154fe15c37f0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/qpdf: security bump to version
 12.4.3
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 16:55, Angelo Compagnucci wrote:
> Fixes the following security issues:
> 
> - GHSA-248r-xqc3-9538: unvalidated linearization hint table counts,
>   causing memory exhaustion when checking or showing the linearization
>   of a crafted file
> - GHSA-xx67-gh88-599v: heap buffer overflow when decoding a crafted
>   stream with PNG predictor parameters (regression in 12.4.0)
> 
> Release notes:
> https://github.com/qpdf/qpdf/releases/tag/v12.4.3
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
