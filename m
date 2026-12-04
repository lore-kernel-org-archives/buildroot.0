Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B35606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 20:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XXeJGSv7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B8A740ED1;
	Fri,  4 Dec 2026 20:26:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KaSNAAvxyuVz; Fri,  4 Dec 2026 20:26:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4224240ECD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796415974;
	b=pkDqAmcQ5DTNKCcEcmUj5qQkObc5BE+0YrO8/WUUokmD9ZHEWFT7B+5LcqJXOkW0muql
	 3IzSfLfFcP5WCUPXKVkLVXWevCz38usYsatsrTSHY07nkACB7HwRvc7Rl9y6Ux6GPXy5K
	 i8RzjBNsj6qap4v1mlzxTkTRfPhQ/KHqIIwh4EH1I5YYJVDy0OCj+HaMBkOJNduLYkuvU
	 Tvxt1GdqC2mm/9b4Ofk1ookn8l2OtRiyZSD7b9gQqYIxGJeyi69u4+8gRKZ9lmS0Yc7+F
	 CR9UUFChz8KZq7MYNW/1c9IXd6g+u19aVfTKFfa5Hn4OlfeBpu8WSYHnYZGuIxj6S6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796415974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=pGDIlOhGAhk5e9VWYZcFEbpd8sl2ZOcjPoFD9z8e1Lc=;
	b=pA8spIrMA8B05zmXxUgWApxHz8JsPR8vUiSB8KBU2rUIhrpf2C75N/zHUyJU/xqgzJ40
	 8n8vgOSVmMxilthaJYYLaIdEaWLv1ou9qJqGzm5X+pxrjDawpwFDfaCvZqzgDUMQK0hYb
	 g5jA1ErTgdbd99tTagqGKh0cm4B0QIoKGcHDL1run/193qNPrRgOljI0TVluIA4M11uKW
	 ykRaVmvY26cIDOqJoIIjJccGQ845+gVCocE9WYSBG7KbexZXfUqDHYcermXVJXRi/Dw6y
	 c1LgIUBR9noY+wbKS5qdKHZTv9mi+Py4y0d2ZGPe6SUe/lW94mpV60ucIVf1xsZwcPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796415974;
	bh=pGDIlOhGAhk5e9VWYZcFEbpd8sl2ZOcjPoFD9z8e1Lc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XXeJGSv7nzEmkPCxsC6mOIhguKtVcrULiv/3Tr/lNxh99qU4con1fBlYqOBD3WfXf
	 +ol2YI8nrSEXXw4jA9t06jt2yBsXeLeNvxfaAtj0tMPnMjIavZmROGr9+oE0YKzAJS
	 KXEpViR+N1FHiKE/vUAtbtGeHXp7lof5jhf9UcVz8tFj4D4vgCM8SMHJ1OhhVSjcuA
	 IJCgjzUb3/2MysTTwHWwDw4imjzU3xF1Pp+71BspT/4gXyE23+MpUcQyIx/FgzKa0p
	 vTYe72hDCCD3ZKhdYsAG1DoAbiiLmAWOeJ0XdJykUPzV95sDkdkVfCo+EHYp8H5g49
	 bFs2gSSVSzQYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4224240ECD;
	Fri,  4 Dec 2026 20:26:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 436DD158
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:26:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 29BB540107
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sB1O67A8Tvu3 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 20:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7A707400FF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7A707400FF
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:26:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id CDC1919F593;
 Fri,  4 Dec 2026 21:26:07 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 04 Dec 2026 21:26:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 21:26:07 +0100
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
In-Reply-To: <axJi7xGSc1ISquSL@waldemar-brodkorb.de>
References: <axJi7xGSc1ISquSL@waldemar-brodkorb.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <2492ff614ff3b58d47559bcac15c90f1@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] perl-crypt-sysrandom: new package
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

On 04/12/2026 07:51, Waldemar Brodkorb via buildroot wrote:
> https://metacpan.org/pod/Crypt::SysRandom
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
