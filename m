Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9541606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 21:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hLqe7+qo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A79181EB5;
	Tue,  1 Dec 2026 21:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KwrFVH8ip9PV; Tue,  1 Dec 2026 21:46:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D09E81EB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796161592;
	b=D5yjdtz10vSkwYlI/ZGi/Z3Z2FwA837QMIkABLWzNJEXHFqdNdAJC3MfvSh4fYl5gK4W
	 bWDQgvxE3oHMWKiHJeuR1O5NyEc3eyqHrh978aotdU0WmfxbNhCwpjyVUaBaz+JllbpyC
	 BgHMacWZ7rz+abXyZa9lrnBZx1l1p8c5zPeiGEIU9Qe3eRBwWYbrge4eP6cmWpYp8Xser
	 U/l6EUvpQirPFv8GgZ4Nlur0c02AAJwCcza99D28L6kuIx+mR/z8RTxbTNlFG6voKudNI
	 /a6Y3kWNkeFE4YMsmynl1/dPYNpK49NBESDtqRL+APpl7u5z9vTr2JdC83ZiG1Xfi+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796161592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=uhTx5DEWFQqMFCiMTbpfecAUk+xV329wCMW8FW0Sb+k=;
	b=hfWcQIC1KvxQzjHo3yZ/TYxhAb2nKlH+nAnbN3QTWGEk6rTuUnprhp9PJSgpcwCV4oGf
	 F+QHa/qErEwxvWLT2kIIXItr8RekeVw6pMrDSr9QJiLww8Hj4jRNK5EJYbN8AIiZ4gpyN
	 axmCWH9byIo+0kIFeC0GwdTgx9ZgF1FFv7/4k0MjadmcosTwcbkzciRITbRP4HAMRVzkf
	 ywJzXbB+x7Ucz/GjpdxttDFEbmJJx7e5X2isOpDppvevhuv6y6SBLg4diue/qH3G/9A9K
	 +a7gtJTzHtmTmuVZX1sJjkNhztFWgm3/Q2If1hhYWuWfifg2dA/ARUb/wUopDT5cxtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796161592;
	bh=uhTx5DEWFQqMFCiMTbpfecAUk+xV329wCMW8FW0Sb+k=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hLqe7+qoUvhv/4MfEDyVTQIgPfa48i2PDRdBUaok5q0t6e6r51cvlTJ21PjCU14Fd
	 ujeYoAyCA2CAjqIXJUJ76vxBKPTvHQEESvsE4ckSvdiUZsxq9ErAO6HSE+x4TcPpSm
	 u0YB0WgRfxjdGGnYcgUniI2nQswdope46x0hN8TFRhbrHmqM8IqvzmfJK+xl10fcOI
	 rxWqgGVGq1g9TomMZfUOaz92cFiRaBQIJstNN3xovB0jOXb61YVY3lLamSlvUtBmjL
	 T0hk7N763YQD3tVDdpunOH3nj1VYK36VCVOQqt2zdXA6YluKlrluEOmgCyfMiQ42aK
	 Zwr4kLa327ycw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D09E81EB0;
	Tue,  1 Dec 2026 21:46:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A3145325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:46:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 88F1D81EB0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g_gd1FGnkz_F for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 21:46:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6433181E7A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6433181E7A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:46:27 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id C5CAF2003C3;
 Tue,  1 Dec 2026 22:46:22 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 22:46:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 22:46:22 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
In-Reply-To: <20261201182326.104053-1-bernd@kuhls.net>
References: <20261201182326.104053-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <d27ebd062f8109b8fa8831b21eb450bd@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.3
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

On 01/12/2026 19:23, Bernd Kuhls wrote:
> https://lists.exim.org/lurker/message/20261201.121301.5e115441.en.html
> 
> Fixes GCVE-25-2026-11-82-1.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
