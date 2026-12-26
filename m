Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B19F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JGNja0S+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1D474058A;
	Sat, 26 Dec 2026 15:36:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id as4vgs9wUbFi; Sat, 26 Dec 2026 15:36:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EEAC140595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299384;
	b=fNvEagMdoEGab7JQBlllSBJ3D9tTuZJa9IkddEtKJi8Vw8ZLzs+3MZ4GaHzMUlWHDB62
	 5/n7gji16wWHwHxRcr+qBlTXQ5+xdeGj77spthg1pOxk5uQOL1v0TpOGoUvGjDYbUg/Py
	 y8eNO+lhPFjmX/CnQ1qVxabT+oARx2e3BPoAKAxPkjN1crMnMHGF/q5J13ohWSPPlO1sO
	 Gvts0jUCVf5rYf2bYkO7M8Csos498ecx0F7pbhXVRkq8MqGXfSegBpBBd/1s6SEo+S4yz
	 N0eBmr+57RapK0WzDlFKnqtyb4H8X5SPrN5iqG9U/3hyZ67tWYEqrqlk/SbpmnCplvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ap2rLFl4aJabO2iaYd+CYDXtOZFefc+uJhnqXlSIzVY=;
	b=DPUahgRjdEOSd8Qw2lzt7cRncms+NcPfVxicnuXe0hqd9HNGuz2GKzvrui7WDD0wXgoK
	 ojnW+6safUz85ceTFmEPu76ddbNrAQxyOXxaygfS0s6lY14ObAwULQMILtSb5sKMzNVUO
	 /7O47X86VURm1954TBo93vzb5Tln8CMEqgAOspjHXbthQIsigV1+I+o7q4I7SJmMqvArB
	 IjE6bo6tm9T3Epf+XM8H0hq14dQ7r0blZUME5lxOrNP9H/kPqdWT3LSQNVEetvZWVkdFv
	 B4K9yBbgGKzvnNZ7Ht6MPNTUV+4AD3kAJLo6m44buwGU2tXLE8U99MfJKSE9qLp6g4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299384;
	bh=ap2rLFl4aJabO2iaYd+CYDXtOZFefc+uJhnqXlSIzVY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JGNja0S+3jCSOthA0i2hztf5U0J4EOo3RKsazPOHYsEAiEFXZR2MYGV3nPNGo6sc+
	 yIoh69rivYdOwfc0BWqWhYYR1KZRFWaH6bx7IJ0H0aazTj1dlvPQVCvdEgBIMOzELL
	 sImQlGt4/R9ZnQeaQ3/8KJPT767/aRPdf1Oc8EIvno6l+anXpgX3v7uwsGScWYZ4/5
	 fj+IFKVBKx1ZYnuhbiQmTL+bBxzIowdtLLPOSc98QJqQVvM4mBtg4121q7tS0VIvw7
	 4H8qHBfyRh27/gfHeXZGhGFj7mwCof3wIqcEbsztUzSZRL8aUCffZfp6lw4GsNqiSp
	 UKMG4LN0gNKmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEAC140595;
	Sat, 26 Dec 2026 15:36:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4ABA22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:36:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A4FC0605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IPY7RXiYArWW for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:36:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC6D6605D1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC6D6605D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:36:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 912704E41AD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:36:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 539A7608A6;
 Sat, 26 Dec 2026 15:36:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1B38511550051; Sat, 26 Dec 2026 16:36:17 +0100 (CET)
Date: Sat, 26 Dec 2026 16:36:16 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay_ezqtqQOBPFKmn@windsurf>
References: <20261125114750.611805-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125114750.611805-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/chawan: fix build with uClibc-ng
 without fenv.h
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

On Wed, Nov 25, 2026 at 12:47:50PM +0100, Yegor Yefremov via buildroot wrote:
> The bundled QuickJS includes <fenv.h>, which uClibc-ng only provides
> with UCLIBC_HAS_FENV. Buildroot enables it for hard-float targets only,
> so the build fails with soft-float uClibc-ng toolchains:
> 
>   lib/quickjs/quickjs.c:33:10: fatal error: fenv.h: No such file or directory
> 
> Nothing in quickjs.c uses fenv.h, so add a patch dropping the include.
> 
> This issue has been present since commit 9ec34dc363d7 ("package/chawan:
> new package"), as chawan 0.4.4 already included fenv.h in its bundled
> QuickJS. It therefore affects 2026.11-rc1 and later; no maintenance
> branch is affected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/2d0823849c690c6471249c066f20b9dc8460f25b
> 
> Fixes: 9ec34dc363d7db8d5bc460d2607b1facf2103961 ("package/chawan: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

I've applied, but replaced your patch by the one that was merged
upstream, so that it's clearer it can be dropped in later bump.

Thanks a lot!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
