Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7882606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AKnBk/4g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A22DB80AA9;
	Fri,  1 Jan 2027 17:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WNkgrgaDrYO; Fri,  1 Jan 2027 17:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C9497808C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826267;
	b=i8SDJzKtwb8qi+4zB4KlAlo/x8porj4ZxxqLqMnnHXicEoSaiHQNO8GoG5mrWOpkUa2U
	 O+2a9zLS+KOdKPGg/a+5byVsU/hK4uyF5MJSfZB3zTdSGb+CVfmDhO9sZmQAUIsFbjzYo
	 GiGiLZr15IqeuJsV73otz8B00FjGEyMOrjp9qmAm0g/u8P0TeTYmDGMGHvCPvEV6WBnNL
	 ST4usttlFk3iHX2D7/tLL2AVDwo9/Ztkm9Fh4ZuFrZe8s6GRU/VWDrL0RzkGbls6IGbuE
	 CzSSHZiks6RYNEDX6OsANDcbH3+z79O2+9nZPVgE1KxonM8qdIHHz75bnMjAfw6A3NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CffsSW0ef1DcUmo+1NZvdSTjKcwCdOyRWyyXrHp/BmA=;
	b=FpcgMoTtlsxlxDbg31cFnwH9QL8A8C0YgzajBLwDUrx/J7Bm0QQdxNjOrdFoqpwjstkC
	 NVWR46F+SdGEz9rYdGBgHMiGYOCUL2Xeck0rmEHFrHclgYJ9m4dAXYPClIKIHhsMSK8gu
	 m/jGpGjr6o3B5374d7fUP3a/+ViUCkhBCExH8SuPBmZloTq+0//tp4DWGwbtAkeHA0U4e
	 9jkW+DccdYZ2IC5AvERm8OSs0tMMpzCQXJkCe3liSa6gpOOnrRjKtOeTomy680RDxGVxB
	 q/saZVaVUmZRxVOVOf6qqFzH07rbs7eAvRSw2b66kySJQMO+DA9CL5sBEeApreLAp2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826267;
	bh=CffsSW0ef1DcUmo+1NZvdSTjKcwCdOyRWyyXrHp/BmA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AKnBk/4g6v/49o7CdRjDBR46hyTvbf/9G/bUv5R/JN0Qz5Sn2v+LnsES5PFDgWf16
	 ELDk15F2KwWJ1wgMOu+r1tFmMYo8nk3w8z0KZ0Jjqm7DqHNBPsvfM1eRCA3eFaLh79
	 s6+Alnjxcn4L2FGezDXFGP5Al44Dt29KIhp7G3sJ1g6kXzlElCXQBazyAw3MLV8CZ9
	 8sFvQBtI1zAxOR3LhFQXuukHOK/OmIrWndNv0Sm9z+XBRwecQlU0/81mxYQkk3BGQF
	 XmN7qZQsYgFWFDQDUh56hbBL+ZYiyBKTJUXZVJh5s3XExKUvYmRdkn3klfSp6X+Knr
	 Mbn0C3HbkqLSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9497808C6;
	Fri,  1 Jan 2027 17:57:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ED0A106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:57:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 34723808C6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uzse3XMBAhac for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:57:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C444808AE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C444808AE
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:57:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 65BAD1A03C9;
 Fri,  1 Jan 2027 17:57:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 351E0608D0;
 Fri,  1 Jan 2027 17:57:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 745A111550051; Fri, 01 Jan 2027 18:57:40 +0100 (CET)
Date: Fri, 1 Jan 2027 18:57:40 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azfpDBjHsiTw1yhM@windsurf>
References: <20270101135302.2342263-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101135302.2342263-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/file: replace seccomp patches
 with the upstream commit
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 02:53:02PM +0100, Yegor Yefremov via buildroot wrote:
> Upstream merged both seccomp build fixes as a single commit, so replace
> patches 0002 and 0003 with a backport of it.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
