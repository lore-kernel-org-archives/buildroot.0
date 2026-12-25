Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F41606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Azozd0Rz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A7AD40A76;
	Fri, 25 Dec 2026 15:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H1ylE0oyjPQU; Fri, 25 Dec 2026 15:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B3F4040A37
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211842;
	b=XNC+hM0SNbgJ4bgLy98kUOhyvRaWKILqfeSUYHb0QdeC4332WiEvgYPJjwzk9Qe0oJRA
	 cBy1OT94P+Ps2LluCT6gC7AvbwBUdsyIQwPAMZqrGS1fxqB4aUZNSqWdBkRnktQbrTZ4H
	 Mxa79eDJ7lJgYVUZVIqMwI75OECf4oMHaAa+WJhjx/TJ9hsrLPiVMccenxFBHZYj7Rkr8
	 cklRvoab8ysgvhBUUIJuPgl+n+p02AYOOzDzBe8PtHtWJSFsyvSNdErBhLd7HhSEbHApm
	 RzC2VEaAAziHL4esSBGqL1h39rOoLfY8WIYoz/b8W7DZFU5EBv2r2/pvTDZeITEx79Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211842;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OuewTkQlRsz/8j7z110AFTCfo36c2jc2+xU5dTgNXqY=;
	b=qtN8SSPTtSseQpss3fsUOwKrcJakadXnHxyGSfAvs0LwffCqUC3lQ6tbCJ6vVEgVdLeW
	 uAZV2C+BE95CJYGxvixbGG0r4B00GYMP4nZoos9mBUEbX08v1BYCXwV8drWgYwvsmZwGH
	 v3Bo/D95QzwsMY/CvrBiLlUz5JlGonz3Ocxc9Wwuy1iDeJih/r3nv8HOi6ZWvZd389u/f
	 G+BWITVduMUG/q8QU6SWKAdg2jAFPjamuRiulSGK7Vx9hi92i2irJn9p5Igae3BW5ZJhr
	 DAFAHasmpeJIVA1nYD6q18zMEcob66W4zPKbzhoIIR6dG2Lo3O4s/oUrhm1jKkilXBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211842;
	bh=OuewTkQlRsz/8j7z110AFTCfo36c2jc2+xU5dTgNXqY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Azozd0RzVlVCggUlVFQp+F1waquQrvqfRweeI6etpmWfIkjWY1x3L9FMF3z+VAL2v
	 P5JWCat1X7iq1HJfzY2T7grnX+hoOjx1sOkTAE4BYMKtfBKkhP/ggu423mksxNVZr8
	 /AXYD7nCo73jg2tHknP4SogxgLGzfmRMb76vzAdgKWUxw9mdg8yUcXuNSZNV8Cn/oO
	 xjTg2XYtKsDW7+radOdVjzD+03ahvwq2a6G+gEpJaZjuqpO5kJH1DhDqKSthKG4h7C
	 Hx7teH7XXo8a+/VBdIFTg+R6vXCSxHfil4OSM5EcRO5gXJ3dmkGn+1Mbe6ZYwaHJp7
	 haAGF9jF8ZLzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3F4040A37;
	Fri, 25 Dec 2026 15:17:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 72B856C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:17:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 58FF540A37
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FULIUHlcLE63 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7706040902
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7706040902
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:17:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9A89C1A1C0B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:17:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 67FAB602EC;
 Fri, 25 Dec 2026 15:17:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1F81411550051; Fri, 25 Dec 2026 16:17:16 +0100 (CET)
Date: Fri, 25 Dec 2026 16:17:16 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Adrian Perez de Castro <aperez@igalia.com>
Message-ID: <ay6I5g_ptyZsMl6Y@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-6-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-6-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 06/10] package/libwpe: use the dynamic
 loader in shared and static builds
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

On Fri, Dec 25, 2026 at 11:20:40AM +0100, Giulio Benetti wrote:
> When default_library is set to both, libwpe uses loader-static.c even
> for the shared object. This leaves _wpe_loader_interface undefined at
> link time.
> 
> Build only the shared library, as before the Meson infrastructure
> started requesting both variants. Buildroot uses the dynamically loaded
> backend and already excludes static-only configurations.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a325c8437e9d16acc1c98935107719fa1d4fa669
> 
> Fixes: f40757781ffc ("package/pkg-meson: support building both libraries")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I'm not fully sure to grasp the implication here, but isn't this a bug
in libwpe's build system?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
