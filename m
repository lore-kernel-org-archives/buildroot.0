Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E41F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hKXujWo7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DCC760ACC;
	Wed, 23 Dec 2026 18:17:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BiPqElltYKVN; Wed, 23 Dec 2026 18:17:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2643960B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049832;
	b=JIfgtWRFSeOiNdGEk6a49tVaRkn08Nj7G9mV0J2N3F3aHLJ9fQAbgw6B8+GIB15i8i40
	 t46lQtt8MjZkAam6UOdGc8PgvYwBUupI6MRheWRbZlngz8qmVip2k/o1QDcslLTQ3Sd+P
	 uvAr9LRHaLOlGYwz9sa7Bo9b03Chal5vt9e/DXlAHk/9CN4iq9lS4OUvBnPckArq4aTuK
	 zEzbTLmqglFNwK7bjJlZIeKZ2mwGZjv6/nRGndDZ6tZBRfAhfNBkxV/YgPTiQCIhVatMT
	 AgYRr1SyIXl/qgdqjSCNvJY1j3KpdmAGnCQ6hv4QrhEVSD3+VQXJgo/EMBjvOOESEZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=VOO1WgeE4fKSmlOhdGOmvP8WRBZxNtpcbUtatBwDq3Q=;
	b=AYH2CD9jwiNiAxzgTlL/+/eA9/YO2DRl032WDPX/0LVGF6yjWHRpwrbTbmzZqKXMK4Ir
	 5f58cc5Xv+zEnFBNx5V3e9hOPQChF/kMJKwgKZzQu7zI6TNDi6Icry7TNHipDlBf6uvLd
	 LVCYabXeALizr49snVIo4A2g84KGrc4joNYz8f05QchHR3U6ZB/Oq3p7XyoQoWE10KLNR
	 5JNE23QcXCZB5nOt2wnz76uBQb349dizv8uD4VbgUhLoIh/iLilnJPk5S/1teo2rjJH0G
	 dAfiDPKT3Yki2h4uvH1CrnQ2CGW8/e3T2oQgp4ywHdXYSEth+CTwCTK8OQmlz0P0AyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798049832;
	bh=VOO1WgeE4fKSmlOhdGOmvP8WRBZxNtpcbUtatBwDq3Q=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hKXujWo7u4WmXExYs67stLXoiDSVBbsIFk4j941b6NOe6shDgAcXM99MHIr71q3C+
	 HH39gaVBws90oAckIXWhqP26VZ7welYMVCAaCHStJ+AzM18m5x3dzKjH21s2GHSbil
	 IIzMMUWZQYEo7MkBlepS3l6lvgn0el9WhUNv34a8i6qtW7m5MvO/jO2tr1sAqRfyR9
	 aAFbVa2HPK2B9IDzixF05wjbW+bNUIOF/9ViF+tvT3OZNJDUzvxWI9LhVr9SJQ//3V
	 dEFzkPK17+0QA45mTnlWUnoPl8OoRV5z3SgVv+JYp+H1R8PezAzAB7KjxhL4w9aFOG
	 OjiE1au/ikpjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2643960B02;
	Wed, 23 Dec 2026 18:17:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E9D06105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E734C60ACC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ba5xsoqs1fgu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:17:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AB82260B02
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AB82260B02
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:09 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id AC17460136;
 Wed, 23 Dec 2026 19:17:05 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 19:17:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:17:05 +0100
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261111173143.6336-1-shirokovalexs@gmail.com>
References: <20261111173143.6336-1-shirokovalexs@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <62e9495fb50aa3ee89fd6d8525e8b9c3@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/zellij: drop explicit
 architecture dependencies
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/11/2026 18:30, Alexander Shirokov wrote:
> The strict architecture limitation was caused by the cranelift code
> generator, which is part of wasmtime.
> 
> Zellij 0.44.0 migrated from wasmtime to wasmi [1], so cranelift is no
> longer used. This allows relaxing the architecture dependencies and
> building the package on more architectures.
> 
> However, zellij unconditionally uses AtomicU64, so add a dependency on
> BR2_PACKAGE_HOST_RUSTC_TARGET_HAS_ATOMIC_U64.
> 
> Tested with test-pkg, which shows that the package can now be built for
> more targets:
> 
> Before:
>   32 builds, 26 skipped, 0 build failed, 0 legal-info failed, 0 
> show-info failed
> 
> After:
>   32 builds, 20 skipped, 0 build failed, 0 legal-info failed, 0 
> show-info failed
> 
> [1] https://github.com/zellij-org/zellij/pull/4449
> 
> Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
