Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9CB606A696
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 11:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KugD7bdR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6236680EBE;
	Tue,  1 Dec 2026 11:12:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NS9qdxhHij6W; Tue,  1 Dec 2026 11:12:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0808D80E87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796123564;
	b=m5iUHf5CSxedNDvlfyCJhb7Y6sQM1bBjYG+2abN4u4gS+MotikJrS2eJUaXUjsVsaF+q
	 rHQX10FV9MncforvjWww+kpSIy1qsCEBQ5VlKSzO+jCcPfekYn3x1xmvI7eXLzL4zqsk5
	 vfLLfHyaj5hZnMYmoD3O7A4YOrk36M7JtXcBh/SMjqPg/k1+BZNM7D0FIgo9Ye6zpVOKA
	 /CFqjK0q6+OE/FGVjfHbJWAdlc5AcsZaXTNpDXu4Ik9mmhMLths/VVwGYjo2+nlxSS3kj
	 Lj1PVhhNcWsAJpTfo08n1o+c4kZRKBgMTI84BglhSeD9/3fzc4EyGcHPMhk1APV8TBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796123564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Pjrzfo3T+jULHEsFzIwjXgDI4RTnj56NaOg7AAuGnSE=;
	b=dJSoyUNEAtY+06oGBtMFqkBVCwtaF4xS4tGSY+PK9PV5OEJAHechwLaPCy9zZHurZjBv
	 VflaivWRtVn9gXeQmFyRDTq/sqDi+lSQ1tdDya7t8OkKhSsk+f6qN9ZQqw1s/cuYOjG7D
	 NYB2VV3OgORUpbXGRa+CGmvsG/CSSRV6ykK/g+jZZQuhHQSuNVyIj/DT9Xf0GWtMy9lp8
	 Y6lELhxwknU8KcmHzlQk8Nj4IXL7LZPP+WUlkWG6udeWOKghzf1/LrN/E/Sf81bb4k4pp
	 KBXKix7Jnp5/ns2hO7HvZduFLDsVCOCUyBzV00uFa8tr0I0wimParymOYLvzrAy5f7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796123564;
	bh=Pjrzfo3T+jULHEsFzIwjXgDI4RTnj56NaOg7AAuGnSE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KugD7bdRU1mauCKcH2/i+VWTl3L1Un5+/MV/xDl6C3orf18Z3PvxCLICi37rrKtki
	 8S0ZIlHAN0XXRcboQZCcvtAboy5xsNASHihjlNLFMDWajA5AJumO7uEjK6Yd5p9nnW
	 r0ZJteBCBT0F8BX6rgvLa74n/+RpITAGNMwlhSbiMr2z6eHXPmtTDjXfx6k0OxNpGj
	 6Mu9A2zYBrrazIO1CLqZimdqTFm+vk7jBUV/1bxrEb4uVR5s/dZyiXkj/bgRISznhz
	 GMMge+qjGpWpxYHf0TDf1N0LyxIleXAz74B+wlnHuBTGj6CP5qX4PRU5tPD3znotRv
	 cX/u52OfqZVTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0808D80E87;
	Tue,  1 Dec 2026 11:12:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 938F6A0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:12:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7C6874071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pOSi-bybqt2K for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 11:12:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3746D4070F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3746D4070F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:12:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id DCCE5780383;
 Tue,  1 Dec 2026 12:12:36 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 12:12:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 12:12:36 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201074354.17845-1-bernd@kuhls.net>
References: <20261201074354.17845-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <0cb845a99c0f9f70df0298eefb9ed4e0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 5.15.x,
 5.10.x series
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

On 01/12/2026 08:43, Bernd Kuhls wrote:
> Update the latest kernel releases to:
>  - 5.15.226 -> 5.15.227
>  - 5.10.275 -> 5.10.276
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
