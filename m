Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CD5606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zr0aOLj3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 652DC605D2;
	Tue, 29 Dec 2026 10:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pyViCk7EcS-t; Tue, 29 Dec 2026 10:35:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8BDB6606C0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540512;
	b=UXpZGNNOVfp5JbK5hhTKbLZPMXg9ihdE79CjuvInZbAcO3BRmZmwLSFh6RQTg0eBPYcq
	 /c8nsrx/dui2QsMrK7eZB11z3haY88n3Vcjr7CFcY5uvlaq79d1fjufhhrPuIKba46Cp2
	 iVHt3tgEZh1IAdxZeNRVHFowIcUTis0L3B3oI4pWwscRtQMoTnX0ihKWTYf0c3VTdB0oj
	 KTLELj0j+jWcF+97lwUCkhp1oEMiR7mNs5dGv3isq4CQ+4N3JRXhFoISBQyRSgKI3HqWa
	 AUFVGNyQM9OijyS8l7YN8EAjHuoNsVjwGk6MQxFF8Bw4M33xXpQz8uQNp9h6KbLDGkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kSBRdiJQII/3XCr0hqO4RVJhFOfqgSvcBUO0iqgf6TE=;
	b=U0sap9DwQpVCyrWGy54Dje+bL9n7hsDnJqzxjY1RvxVFDOci7vKtzMI06Tm3+sXapsZR
	 82dC1iY90VZV2vHIZr+7DSNiplBrQozNXgOz17EFKIXoMEiQW/mDbgF6yapHayp6aKsVU
	 6Q+DgIZrro9UI1wVdDtpZo7hxs/qB+FcJYp1tK1QiX9mu7ikfxZ9gECIX9vuHjPRyoSEg
	 upWQfdc3GRfKSRkMhCvSqwRUu6UZQf7WhHCWdDhFggktMGLCe/46U7b54m5qysLJ9sP8V
	 xM8aUyMODRjqUTeLlKkwSSaVGCs3EXgGW6xA7qEvRKzP6Fg6XCtsXWnVaW/R/x3knAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540512;
	bh=kSBRdiJQII/3XCr0hqO4RVJhFOfqgSvcBUO0iqgf6TE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Zr0aOLj3Ktx8YJ9lKZosJ2K7jGXUsIwIMf9mGX8cCwnFQD16MQAm/1Tzu8M9Dc1bx
	 e+oosCV/SoDEjwGPFs2C8wUBSwgh4dNYbv++CqVT6bA9p4Rgix+sra8tyEA48MJqi5
	 g1IEtthc01iiUrJYeVSPhDBUuyzg+K76K4JnlvMw06vzZqjJGIP+rXUVWtWCKsEZUd
	 tdCjIKjHrUdiDVr3HchI+4EXrxXsWAN+npbsuPXUpdwKQ1pXyEkt1EPLMSwOXXiX9n
	 fCl1nW8GubcFBlxceR5WI0bKQgSPvSgn8WEUoISf5GVicoLRTG0gAXqu3r3Z6GxV9L
	 X9DB2mJ0xJ9jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BDB6606C0;
	Tue, 29 Dec 2026 10:35:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A30E49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5BFC9606BF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D1t1RK2soAvl for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:35:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 79709605D2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 79709605D2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A77C2C17B7B
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 31D8160772;
 Tue, 29 Dec 2026 10:35:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1DC4B11550051; Tue, 29 Dec 2026 11:35:06 +0100 (CET)
Date: Tue, 29 Dec 2026 11:35:05 +0100
To: yann.morin@orange.com
Cc: buildroot@buildroot.org
Message-ID: <azOMx0iOLZoBXs4_@windsurf>
References: <cover.1798535763.git.yann.morin@orange.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1798535763.git.yann.morin@orange.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/2] package: two security bumps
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:16:07AM +0100, yann.morin@orange.com wrote:

> Yann E. MORIN (2):
>       package/distribution-registry: security bump to version 3.1.5
>       package/docker-credential-gcr: security bump to 2.2.4

Both applied, thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
