Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A3B606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 10:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iN9zuU8W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59F3060724;
	Thu, 31 Dec 2026 10:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DoPbUHyIkVoe; Thu, 31 Dec 2026 10:34:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B82F660668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798713258;
	b=pQPQNzgw4tu9Ef/QpHpzku1Ayyp9JMKZW8bMtbrowfS8zgGkRDMXW61VTsdIWKpmEehl
	 6S0OG2LG/uyfmlH7amvwV2o2keD4bz8Q9J3Oj/zjynkJwdwqRv+jsG+MtO9tqsMAwY3u4
	 fNcNaYUg6i7377hMpy6+Y0OopVj9TYh51CKzZm5cDrWtwTZIIz7MaWTKt2L1Jpu4jjQQa
	 U86ZFpdWQzKOy0K7tfG/WebIrGnigZJ4+bCHaM6dxTQA9vx7//T6utUzMQyYGOsBdVqDy
	 cKIqL8sg+P0z06MnUWYyXuPerjvcemBKhCZGFejjnO8/C+9niulanouPGA1hQ65Up6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798713258;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=RFy2h/aZOspNpW7eVUO9z1J+guV98U2QdgxWH1J7PqE=;
	b=C2T90czapG47/bOlju47NiIPikWUMSHtNHd7sabts504qobOJ3Sj4phHcQvDMrwRDXVq
	 p/GWs7HNl90/w7iJZ7z7nXhkoJNT+BHGKxZoSN/RlvfwUp8y1BcQyveblmYUlbO0pPHEH
	 LZIT9l+qTdRhvhXs9un0Z/CQrNmgYLB/aZmvm97ctpizzkG/Hok0KU3vgksng4mJ2Rmsz
	 buK3aGgtYp+YCZDXRJbZQrHVAYeLrFOyEKoQRJCfdG4I4+aUJP7slJHIsbXRrV1KO4Fnr
	 dNGLLZHe62GIzSLUQamgNLlo7KF853kwbhNik5n8tEmNq3uK4io+09nJIeeQ2qsWeQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798713258;
	bh=RFy2h/aZOspNpW7eVUO9z1J+guV98U2QdgxWH1J7PqE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iN9zuU8Wxd5r1bQ559hG0dEOi3hlfu4dESi23g4+1Yx876AIe75PIU7C6lFrGFkoq
	 Kno9Vxxnvmou7DXDu+/UkwK7nne7Sv6Uc+OB4PLceq9Pe1PM6IjPQQHngOW3DO5rLF
	 8H6fnmi4Z47QK4MmEh6mI235EyQoOM+bmRBT6zRnpjzXYkIIBrrHjm+7WljcMRGxgU
	 PdsTjomDVtyS2LKA/1yIG7qv6SsW2FEfCjkNCkbzoibHAPXSm0dxWTSBCJEx0/IDI2
	 KaDDjPbPs4g1MInpcA02+YBHb85ej5A8F+hmyH4nC+bgZfR1dSFOkEIWrvjEwTmumd
	 5anB9lw9uvY2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B82F660668;
	Thu, 31 Dec 2026 10:34:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DD05448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:34:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F10040627
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:34:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YhS-_pZy-0Qr for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 10:34:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 49FE540626
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 49FE540626
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:34:15 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id B1B462003DC;
 Thu, 31 Dec 2026 11:34:11 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 11:34:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 11:34:11 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
In-Reply-To: <20261231082316.1176978-1-bernd@kuhls.net>
References: <20261231082316.1176978-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <9056bea09e17904f196a50c265983374@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.4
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

On 31/12/2026 09:23, Bernd Kuhls wrote:
> https://lists.exim.org/lurker/message/20261228.122452.cf8d0ea5.en.html
> 
> Fixes GCVE-25-2026-12-93-1.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
For info, I fixed the hash file spacing.

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
