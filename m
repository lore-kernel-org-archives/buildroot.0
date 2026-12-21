Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A4E606A68B
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 18:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Or98TWUa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1236404EF;
	Mon, 21 Dec 2026 18:54:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rLWp1nabK0YI; Mon, 21 Dec 2026 18:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D08884051F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797879288;
	b=kJSF4WQOxanO/AafX2L9ubwn5eIo1tUsDo8p6Y6ZUTFyPHQQf4ju4AABs71CNGnJ+AF4
	 aPmqRDZwyDcR/MnfOSurAKhhF2lmlOHunX8LCc6nibl9srgMlCFwxJkiSjrjI3XGxQXmU
	 9AD33Ais1ABi5I14T/giDS3u8WY4RM5Hrq/co6OopXd+SzrZqloR8MOQSb4Jh1TRIbpzQ
	 RcaB1Ovmh7C8OCNwxWJclWOpbhjOybVIpKX9bJ+utJYl0RdH7oVeGSO4vW0HnLvuKxGK6
	 U4g7B6QZeiFLLflnJpxMzSkNJUA/JSL5FZ5J28diPZ6kTBLasQlShevw/yTvYPv5wgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=xc5ZRQCr0/HQHH9Sy9W+Vpc4cQk8zHcG0bpwevDohRM=;
	b=PhyafRtQNY88ajCTazQYz3M51RMpeF7e2qBh375l2iogxQQcopojJNY56fpPM0kHIgHF
	 EZ1wFPYJksEhr855Qnjchh0BghiyCOxU3zSl5OFc584FEwLFtHcOZn1KOMgI3b5HiXCYY
	 jiiakQ05HBqKhKiIcyIR47Kcwg96kn2TzcaeHaDyu/SqYifxLVCNndM/E/radfgEYzp6l
	 8t4pKJ4J0SgXVW5agyYSnCGwfMTcgiZ9UbCW2lqsdYG045t5/bfsEA2Kgptw6ol5mAna6
	 9qAWP4NMvWbDYe5uWYiFG4sbpwW29Ev8ML0YwusNPlOSz4XHi4qXfhb9WJfdVWQ0XjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797879288;
	bh=xc5ZRQCr0/HQHH9Sy9W+Vpc4cQk8zHcG0bpwevDohRM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Or98TWUaFs5X37Egrav+2oXHzb5lvescX/NBLQ78tl4aJjYVn12igLwNM/Y0yCR6f
	 ZpYIpM+rF6jE3AgzkQrT6RdKuJXQddcNJslUgXEDEEnzsybVrEDKxmFpXIKRsuWyH/
	 42tksIK/7imCSnUC/fpLyXuQ0Zsi/X4qPdHL/s3d1VJmn1TZ+6SN6Oen+9MaQ0ME9J
	 mB5hbEpPpqUSSJFke986UoM8em4Wo+e0Wak2lwevgG/cU/tnWV6Pxf4QQVPHH1Gsq7
	 4Hn4fBrh68pw+wzCWEGv4t9DdUQLEidkTmhhbp06PfBVP4rM4hAIvPpCJrkLw8Jolj
	 I22Mse3nWYdiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D08884051F;
	Mon, 21 Dec 2026 18:54:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E93330A
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 18:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8C5580C6F
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 18:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tbi8uiovrsYy for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 18:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 474B680D5E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 474B680D5E
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 18:54:44 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 6FDD56013A;
 Mon, 21 Dec 2026 19:54:41 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 21 Dec 2026 19:54:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 19:54:41 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261221091657.179589-2-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
 <20261221091657.179589-2-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <e696e04c59cd4101232b0fc554770aa8@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/8] package/qbe: bump to version 1.3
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjEvMTIvMjAyNiAxMDoxNiwgRnJhbmNvaXMgUGVycmFkIHdyb3RlOgo+IGRpZmYgTElDRU5T
RToKPiAgICAgLcKpIDIwMTUtMjAyMyBRdWVudGluIENhcmJvbm5lYXV4IDxxdWVudGluQGM5eC5t
ZT4KPiAgICAgK8KpIDIwMTUtMjAyNiBRdWVudGluIENhcmJvbm5lYXV4IDxxdWVudGluQGM5eC5t
ZT4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBGcmFuY29pcyBQZXJyYWQgPGZyYW5jb2lzLnBlcnJhZC44
NkBnbWFpbC5jb20+CgpTZXJpZXMgYXBwbGllZCB0byBtYXN0ZXIsIHRoYW5rcy4KX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcg
bGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcv
bWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
