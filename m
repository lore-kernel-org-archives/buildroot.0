Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F295606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 15:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hJyVqXcj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=BqnLRisn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42632406BC;
	Mon, 14 Dec 2026 15:55:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lsupjdWqHDcp; Mon, 14 Dec 2026 15:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 561F6406CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263734;
	b=CtMbkox15xcD0ZEahaR1XvwhjPcgODXPA3QR3eTAHMgsumrDml1Iec4ytaszDc/Dmh8W
	 liFKT7zZ935Eo26js67+ym6cuCg0it9FbeSvgSsYHkJ62puEAcMsG623WORV8j99yvU3/
	 FL1G/HW1rV0cUSNTUtdZzwwwgEjU2wXWhhI2fPPMp0U4bSuUBC3cKER3NRHkJknonQBE5
	 5BB+WcZxVwYgLhBct1slJx9U82JvsAV10gA4cdpZRpKNNosVDKVNIOQgImXtPQQecLhmS
	 G//6iQVvnD6XA2WCWU+Xbz4Jen4hoG0Y7tzOpAFKbMHZU4x6gKwmnfUVoj2mOTb6dRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:From:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dZtwUBis8rM7B7qpC154ZHafYifgn/fk0k14LjHGFm4=;
	b=Ix8Cpd9mCp1m0DQ9cXM/r1wJIu8qhoUKhs2mkDLZmZQW4lyiQaHttsUoIUQwM8rSX1aF
	 01cjvO14T14Tidip/x2+8mfyMjViApBnXvSr9J+in+xPq6jnsFZqDpMSSRhDYNsASNYMz
	 MjcQpBORWqWd48SwxlXD4nrb6oQ7+HeOJN3JmINtW2cU0JhuY+I7y1eIJ9khWZIkeQuwe
	 lmzc+s8Ywbc7qjGzlTxXMxLDcAuSDBJHSDyYMwMKAV5XRIHwEtbls9proSw7qTDi6NwGI
	 uVKZdBW0PKHoyIgISpIzl5oEXZ/AWcE8/HAumCp/denS1E6LtUpVZZaC1Bu+6pfzSRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=naver.com;
	dkim=pass header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=BqnLRisn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797263734;
	bh=dZtwUBis8rM7B7qpC154ZHafYifgn/fk0k14LjHGFm4=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hJyVqXcjF4sQVY1HkHnKFHReDcPBcyTqxUiZQdZX1r99p/grtPQSUu9WTUqc+etHj
	 pCjsOlBNUrw0+ZIRe70Op+JZ5v6xGHJh46QINzNUmwO21JMeeJxdA28k/t3qQAQwUO
	 LWZwQLp1llTmt9kikUGhXohu8GCPaEBrFUr3zWDPhdtHeHu3Gi9lhfHCGkUldMSsaw
	 ge9iC3tM//JYUXbt6PeG5aVfvYrRs5VBYnZJlIE5Lk0IIm4mTZvr4yZi2y7SLDLzzk
	 WvOXroIJa9Xc3rZq7Gg/8uPZYL24HmL5fqroK+aSQCYvQ2m8d7uymO/lCh4LP//OYb
	 KFHl3uMQXxUhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 561F6406CE;
	Mon, 14 Dec 2026 15:55:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B8714372
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:55:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E2BB406CE
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hzLvojWIKHV6 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 15:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0008406BC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=114.111.35.155
X-Greylist: delayed 602 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 15:55:30 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=BqnLRisn
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.155;
 helo=cvsmtppost11.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Received: from cvsmtppost11.nm.naver.com (cvsmtppost11.nm.naver.com
 [114.111.35.155])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F0008406BC
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:55:30 +0000 (UTC)
Received: from nv1s-hmac-real-5 ([10.180.31.91])
 by cvsmtppost11.nm.naver.com with ESMTP id jecydOG6RnSOReDmgqvaXQ
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:45:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1797263126; bh=ob0+AsfXAMaO08VjCR9xz9Ea07FTMtBs4thBAVubsQo=; 
 h=Message-ID:Date:Subject:To:From:From:Subject:Feedback-ID:
 X-Works-Security;
 b=BqnLRisnI5fck0ciyJlbihhkkJpRmlfID/E3HTU2YUGUStSmpYo2KzblLBJ4BqpZA
 8QTkHXBITtHK0OeNxedovAn23dwaTpk8KpxLfhfrHHwHZexZYRH3Flrc1SKLl447oy
 1Yum6fe0b3ZrdVjrRrrnMSRYGO4yZ+hDszSt9eqo0EhefsmKI1yv+zxr6JIbwETJ6v
 sTSimq9dRVT7Wo8qT3Dh8ykTDbwUNa6i7UQ3GDe5kD2AzJEQWy38XuPdr6T4+McwiR
 CnZ3X5/uVvSq2PrxIZYGGvjDHQDr4GxFd0WCOJfpdQB/DVnTpkekFIdwG1H1wl33Ij
 rOv1eG6ag5cpw==
X-Session-ID: BV9o2og7SVKZ0cDMvwWk1g
X-Works-Send-Opt: 4QeNWNkvjHwvb4enW4e0bqb/aBmmjAuwjAuraAuwaxumFqJYkEljxBmwjAg=
X-Works-Smtp-Source: gZKrKoblFqJZ+HmrKouq+6E=
Received: from [172.30.1.76] ([125.132.232.68])
 by cvnsmtp005.nm.naver.com with ESMTP id BV9o2og7SVKZ0cDMvwWk1g
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256);
 Mon, 14 Dec 2026 15:45:26 -0000
Message-ID: <85eef8bf-3d7d-4f70-984c-f2a195dd0ed8@naver.com>
Date: Tue, 15 Dec 2026 00:45:25 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: buildroot@buildroot.org
Cc: hi@senzilla.io, romain.naour@gmail.com, kory.maincent@bootlin.com,
 vincent.stehle@arm.com, ju.o@free.fr, jiaxun.yang@flygoat.com,
 fancp2007@gmail.com, fiona.klute@gmx.de, arnout@rnout.be,
 giulio.benetti@benettiengineering.com
References: <20260611130409.2841176-1-dungeonlords789@naver.com>
Content-Language: en-US
From: Andrei Cherniaev <dungeonlords789@naver.com>
In-Reply-To: <20260611130409.2841176-1-dungeonlords789@naver.com>
Subject: Re: [Buildroot] [PATCH 1/1] boot/edk2: fix description
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmtzIHRvwqBLb3J5IE1haW5jZW50IGFuZCBBcm5vdXQgVmFuZGVjYXBwZWxsZSB0byB3b3Jr
IHdpdGggbXkgY29tbWl0Cmh0dHBzOi8vZ2l0aHViLmNvbS9idWlsZHJvb3QvYnVpbGRyb290L2Nv
bW1pdC9lYTBmMjdkNjRmODQ4OTRmNTMxNzBiZWM4MjdhZWZmNDM3MDEwNGZlCgpIb3dldmVyIGNh
biBJIGFzayB0byBjaGVjayBhZ2FpbiBmdWxsIHZlcnNpb24/IE9ubHkgc21hbGwgcGFydCBvZiB0
aGUKZnVsbCB2ZXJzaW9uIHdhcyBhcHByb3ZlZC4gSSBzdGlsbCB0aGluayB0aGF0IG15IG90aGVy
IHRleHQgaXMgZ29vZC4gTXkKZnVsbCB2ZXJzaW9uCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9y
Zy9waXBlcm1haWwvYnVpbGRyb290LzIwMjYtSnVuZS84MDQ1NjEuaHRtbAoKT24gMTEvMDYvMjAy
NiAyMi4wNCwgQ2hlcm5pYWV2IEFuZHJlaSB3cm90ZToKPiAxKSB1c3VhbGx5IHVzZXIgc2hvdWxk
IG5vdCB0cnkgdG8gZmluZCBPVk1GLmZkIHNvbWV3aGVyZSBtYW51YWxseQo+IDIpIGJvYXJkL3Fl
bXUveDg2XzY0LWVmaS9yZWFkbWUudHh0IGlzIHRyeWluZyB0byBiZSBkdXBsaWNhdGUgb2YgYm9h
cmQvcGMvcmVhZG1lLnR4dC4gV2Ugc2hvdWxkIG5vdCBkdXBsaWNhdGUgaW5mbwpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBs
aXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
