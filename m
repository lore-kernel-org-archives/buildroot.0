Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D4C606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AxrfGK2J;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=dN358Vyh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00D8940DB9;
	Fri,  4 Dec 2026 08:22:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6uInpFwf18K; Fri,  4 Dec 2026 08:22:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B56340DB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372527;
	b=H4BPt2dNKUsMPZifAiz2g50EVTBhFWTPEiQ52TxMbk0yVb4hHcyc183mnICRKzb8ictQ
	 OHYxOO6QPtYn3aCAS4F1toAMn9xeVxcGq6qE1A3FyZ/13Jk/9+ohHeWgOkUIkCxUIbYXK
	 M6uVtSmmKWUB4a7Jz22tlj55SuJVhOAoQR6MNNXHrVG6QaCul2U/NEe4ityL7T9qjVOPB
	 XcKG5WJM5T6H2QOvRoKeXU+gMtydpLDQiZXFTcHAVhSQs9Ny+eWtV9o0yWetqXHxJG8ZX
	 drhlz2oYGGhpsy5FUmO9Q9C00/1kaV/sgMV17VTnNWWOrpLC5CQEfTW1qIjIDFqSB8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lkB7nyTLY4ZchB0Zmae/h8WSdl5y2J//aNuCeFoYjtY=;
	b=OrE+sw3VwiulvmZWscKfz7Mcygpg+XUXMycuz4H7M5ZGmxVDaSNHoYdLfgSz8WMtsqSp
	 5MpvYh9d6Ecu/JJGvlVW3fFmoXBMk61hPuxwnRgKxGcIH7xRtE2ZU54i04ldu94e72LO4
	 I16CBWyoIC+6aZHA0p5VIjLgym3TtiO1hGdPT8mxC/BSCEPn4M1ATrNaCPfD0MDmHDcJ+
	 X/S+W13COLjPeB02gcC1Kv2nnHnzoWVNMq3nhIsOejG7bYz0suzt3H/nHUUMKJqYIpkPn
	 TPOO+3bvpcKvXuJBFDUcU4BzdSV77lL49I7tK+ZD8jqQfux7AAo/XBhYBo4kQbBkVZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796372527;
	bh=lkB7nyTLY4ZchB0Zmae/h8WSdl5y2J//aNuCeFoYjtY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AxrfGK2J/z6/YUENYpxMV8i7r3CtqBwxYT9efeXHJDY39BuT44VVbtASa1qj4ClF9
	 Th+IsHt//1eqayckeQo0RUc8EPKKpzlH8JdqXvxNBbRJoUVED0MGXF4DlfVsXidX/9
	 Rz8ojPLGmPXKjGZrI0x4t0wylhfuSNTJIFjp68otomF9gcWJ7z24Pfr6+Ro+Csv+9e
	 1BGv369+T4bpmfosLXANB4zHTqNkG8RtoQ4EiDcaFKAkEd+hDjWcfQYDyZIUoozuEo
	 RY/C0WIOQL4FzFFrcgTkmXmS598m/d08FRPo5mMW1GMHzjKAR+nUrK0GP/pUMIi9I/
	 lhr5+aUJVBVUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B56340DB1;
	Fri,  4 Dec 2026 08:22:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4996FE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:22:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2FFF785415
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I_BkUFr6nUHE for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36D7485414
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=dN358Vyh
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36D7485414
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:22:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=dN358Vyh0PIfnoLjxm6T8k1XKFIUWi+tClBG8NWmTtL/Ekp7Ja8sYgnKGTC3e2pvK6qURt60SXAPkxTd0x/l1iCFfZouTXALi5YwDOVvkPsmnuZZiqJdLLrqJalerbG+27u7GvM7w9GD4Q6zkttl01FEmFzHLamoMO1WwcKMUKctrVD1X/ZNXfhhM5TgsJKX7mXujpgiHjjwY4xuD3XfkER5mqLfxfPwxGfdjVxUFcFEAILH7kShOoxx3oT+bn+Yst+l8WDlCWuNDrVAUQDfTH1vzw1QiEfAdMmfS7WvH1h1CKK/NWb/r9JRVfUS/8xe9jx4cROf8v9oQ9hZ+i1o9g==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=H0UZuh4Scbyw0893hPFzivDy3BYcEyuatqw6zCHIzO4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -360300129; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:21:56 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOYF-000000091jT-14yv;
 Fri, 04 Dec 2026 09:21:55 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org,  Moritz Bitsch <moritz@h6t.eu>
In-Reply-To: <SY8P300MB0041A542AD065ACC6A038A90B54C2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
 (Fengwei Tan's message of "Wed, 2 Dec 2026 19:22:35 +0800")
References: <SY8P300MB0041A542AD065ACC6A038A90B54C2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
Date: Fri, 04 Dec 2026 09:21:55 +0100
Message-ID: <87tskto3q4.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] Revert "package/pkg-cargo.mk: fix building
 cargo packages on 32bit arm"
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Fengwei" == Fengwei Tan <tfx2001@outlook.com> writes:

 > This reverts commit f439f7c60b3734d3920c32aee027c2cb73621682.
 > The workaround was added because Rust compiler-builtins defined the ARM
 > __sync_* intrinsics with strong linkage, causing multiple definition
 > errors against libgcc's linux-atomic.o when linking 32-bit ARM cargo
 > packages.

 > Upstream fixed this by marking all intrinsics with weak linkage [1],
 > which landed in Rust 1.82.0. Since Buildroot now uses Rust 1.99.1,
 > this workaround is no longer needed.

 > [1] https://github.com/rust-lang/compiler-builtins/commit/ab63499685c2c0122a75291afe8316f67b9349c2

 > Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
