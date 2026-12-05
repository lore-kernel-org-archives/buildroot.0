Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CB2606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 12:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N8nSuzvU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A72F6605F1;
	Sat,  5 Dec 2026 12:00:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUVQlWunjGyH; Sat,  5 Dec 2026 12:00:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1B1560606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796472055;
	b=hsijhllmMVQmB/lwdIu+7qNWHzeMlsdHJ8UBCNb/CrgOb1/2dhJVKtfMXNYNefSNCn8e
	 4TGJitt9k6pC6ITfBnK8R3yladSz6RYJtru5Hc9hGknisZYFJ4fhDLnXExyC3SwsEQW7e
	 XWo4IrZIi5GtE1K9NTPiMGtYyg8fbWlnBZLL4LArw/4F+Oj7FToXgx3dFrQKKXdkrMMb/
	 QU8YyyESW+3tyr2dxaf3buOWVryFS+niqsgLUJuyAiWRa9SCuNlsBcQgM2PPFFR2b8dnG
	 ZIwz0a5M69Q4kiYHVZ1z2+As3pQmjlnepmhAazWalHzMbjPbK+eIWG2BR2WxCAqwHMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796472055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=7xJP6H0urR9hh7wmn6EFCdfBkV9usGcsIsDN79Uoy9U=;
	b=Lm6ZNZ6wkLF5vzOikvdmJNqfNiK6Y47uamUmrMRJRjKcMLHmRp0hS1WGUM43J0safv6z
	 AQB+j8Pyh9aldPml/YqGcuclnWOyJyeav6mrfGJLV4VKAJxx12SfSydrW8fDTqTQBY5MH
	 8IrsqWgN9XhuNZUfXefAIaObR9w2aNzSrCPWmXdXpN48l4sLiLL+Q+g/lSOZZz5jd5FuM
	 XSAGUkaLVbznRu2Rp6gDojgOHcBodMFU419gV3ZW0WinsJf9k4eE36CvQR9p7yJlbXXIy
	 4rtKFe4RnXAdKLqfKLtAYxXX4arIbzlO93Pkf2LyDi30/tWBiIZ7pF+t7ZP2Vb3DOQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796472055;
	bh=7xJP6H0urR9hh7wmn6EFCdfBkV9usGcsIsDN79Uoy9U=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=N8nSuzvUfkdy9dyZcENsJX7eKIaJRY1R1PIrc0Af2E/hTIrXQEnAP7yhBuxVJgEd7
	 O4nT06Rj2HUubN5Pw8945sX3oDDpuvPRNRKXWieBvYb8fg5z2oCPQaHlxqvEm2L/1I
	 3cRRiAvWSUda7NoxD/yAO80VJRS2g5m7fct2IEYKlElwiQd2S5f+hkep0c44Bm66dX
	 A+B5562mTk/RbGOYQU8EVUp2I+S2Bg+5WSPNc4h0aAVU9M1nzeOpphCKRKNfl+AFiR
	 mE3miJ/pFQ1ADTbjjiAci8NViYU4stJaIxSahbMIzpxlUffBW/QpGEyHHvo6NX/cVY
	 OHdclTwKPUpEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1B1560606;
	Sat,  5 Dec 2026 12:00:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9867436A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7DCE940072
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CtDvc4fMpZY for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 12:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CDD724006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CDD724006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id A16CC2003C6;
 Sat,  5 Dec 2026 13:00:46 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 13:00:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 13:00:46 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Fiona Klute <fiona.klute@gmx.de>, Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261201024222.1876061-1-james.hilliard1@gmail.com>
References: <20261201024222.1876061-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d4c3078b985b63b4b63f6eb55c456771@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/5] package/python-packageurl-python: new
 host package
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 03:42, James Hilliard wrote:
> Needed by host-python-sbom to generate package URLs.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
