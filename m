Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EC2606A336
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 21:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o4KXGrvc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 659336064E;
	Sat, 19 Dec 2026 21:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FtRX06h0KkwS; Sat, 19 Dec 2026 21:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F6CE60642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797716596;
	b=pVOGPQL4Al6vavQGBGNntZWaEMvlZSZeRqVYkqyMdSMmLJVJjGyxrdj1xwP2ZnoWeaRF
	 ZYVD7cQ6qwuTkUfKaQIxzXJ9d8CMuhcnKsqSjFydyQ0nf3t/BknehiTQwfwpkBFO2lNuC
	 rCseClIF9uFIPFYoGVEcbwD1U/Bg9oLsrJfUQMqyFQyYcZa3bQv81uToATjZATQC0W3Ig
	 euQf4qmeQp6ABzoL/rJs4lCwFtR7zL7NEy8kwX215aOWlWchCLNstrZ194M6PHrSF/SVR
	 a1z1KhJdPQFWdgArv49l+R5EXRhyG8XoqyvxeGyOdVkGax3/m5smqpNmHqDwW/Gtp/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797716596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=rx1spodBQ6mTxJOisgZqSjB1jOb5XU9ZMTLZI6DZMcs=;
	b=gT4lMogEgE2yLkw7mSVuOgRH30KCPOoxjwhA+VB2vxETKM8bkOs4fKLWqxYhEfAynGof
	 CKH97Betf280BXcMrf3db155uFJhdAqBS6S5iUZx0sXJBXbC0nBywUU7mupyRCQki1NRY
	 k+KX5ZwcI2JchJWR0BhqkbAk+KcfGptMmfFWwV72AVUFboCsbTSPL0dKr3c3Fu++HWWBd
	 NPI46J1dSRF4IRdgjwTPdWChCflETUn7fDq++S78R3F2hk4WxLYksSuAnIWVyJWCmE5Wa
	 I8L9lAvr1vKnQ1eRC7lSyfrGx/vc5ihiGVLMjGXhxgxrqtG6jljv8kNHNdboqwemrzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797716596;
	bh=rx1spodBQ6mTxJOisgZqSjB1jOb5XU9ZMTLZI6DZMcs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=o4KXGrvcxIrxnM80FLb7R/GV1etc2h1vWIDm4mRk1JOE+963bToNiA39KfOVjk+vE
	 S06B/uel43TxRX/RJ/Mz0UrElrO9cehBI3eXv8mYgb1hzSbd9OUMSKHRKzLLUt7uce
	 WceWgeuk7fad1x6+I8B5rlB2i2iBqBSiP0mXLL8r6K+gBQUIszbhrp586bTQzHhAHK
	 SnVHq/HlUM7DHDvN7PEcGxg0+fdwq951d70BnRZUnLt/Dk8T11qSTRxtM4ClrBNS2g
	 9hTsv67EfP78b26/S8c06bo+t9NdDlUwYJRJvlpiTCH8iusUAnpxOitz+Dh8UWjP96
	 J7AudhpxI80aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F6CE60642;
	Sat, 19 Dec 2026 21:43:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E1976C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0438780C1C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H1EgxEmOjKbC for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 21:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B18AA80C12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B18AA80C12
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:43:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id DCE2B780383;
 Sat, 19 Dec 2026 22:43:08 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 22:43:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:43:08 +0100
To: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211092820.529242-1-andrea.ricchi@amarulasolutions.com>
References: <20261211092820.529242-1-andrea.ricchi@amarulasolutions.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <7b23aa8e206f119ba7165318a70acaed@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libcppconnman: bump version to 2.1.0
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

On 11/12/2026 10:28, Andrea Ricchi wrote:
> https://github.com/amarula/libcppconnman/releases/tag/v2.1.0
> 
> Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
