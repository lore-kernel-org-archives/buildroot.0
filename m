Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759DC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 20:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E3mIyqdN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B3204070E;
	Fri, 25 Dec 2026 20:50:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-taScN_TJ_i; Fri, 25 Dec 2026 20:50:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 70E17406ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798231843;
	b=sziubU/iIgCFobICmO3GDPjQwXkFMgiXSaMb8Y9dCwH9DqG6kuoNsyl2biRnAp1xF2y2
	 Ak1JMy98VUZJpwhgGH5oJJ1eomTjDUbIYL476EoB5V8uN8R08TigFklF5tKjQMxtfxcXA
	 bUziyoulMfFpUictiuCNZM8MLxL90IMnj3cnygw9LvmBeoSpRqaM9EKUxA8pc6q5H1uQ+
	 EPBxppfwafNxZ/Q53OErXCvv6Jo1bDgbDXL2qx4zprJLoyNj1HEnLZALuK/uSgeEKAdQI
	 +HPqBVy6UJRdo1Emd2s4ampOWrOehp9MRKjgweSHFY4P5vS+vDqZ9vBH4sNrajDyVZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798231843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4Nb4CgSBlB/oxzWmDAjzBcqBnE4mfWwZMdwYVeGs8Zg=;
	b=OrNezENfWSu6DNmITlfMUMbLixW8q6BM4GKndMSoyPKfTM0g2uZrrNuElEU4Cmi+xt9S
	 5lCvoyaaVsfnyLvu7GjZXa6enT0JQZzokj6LObOdb0xUUUWiYanYM0l6ccv0rY69pJGc7
	 m3Z06m2/WTbWJcwZqZ8VNalI64mx8cdNPjmMI8ixpOld6B8qRPbIXBks2w2tu3vUypj1k
	 lAOnOfd4sGb5I83+ND/daC2+y/OuyivPBl/1+qYeAORiVkBTg3DD2qVzTqFJVHDUc/NwC
	 q63NbWdmQisjIq8OdCVa07SDjP531NMt7djB3zyewh1Y2N5jvtrR6rDjbWNa3LlQ5aA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798231843;
	bh=4Nb4CgSBlB/oxzWmDAjzBcqBnE4mfWwZMdwYVeGs8Zg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=E3mIyqdNoBUk3GMAf2SqQIHjW8ZkOCrT7DU0pDawWbiLy/5gW7VqqmZ7XQh13zfKq
	 FdHZqOQ3nHYFXYGIoVLMWDKZ9/2haSdyUKXiVwHiv2XELWOXq0E9T3jhcCFa4QoPGU
	 3U8aeqND+eUQunSGkLCw2LhG5hrS8/mqN1X9fvIcPEb3N6hBOP6feQV/N3qIkbZFWG
	 3f2zgNFZAH8ZIDIHozAqrmJSZZTwdAVyl9ry2j1976nfQExkgoMMCzlTttSacDhyxA
	 M2KZFl4fPQ+CR+HtCQ7+z+ArmKRYW5O9FOtksoPQDCINGSRrgViA7jmmZo89pmPleq
	 sSvJui9lcMuOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70E17406ED;
	Fri, 25 Dec 2026 20:50:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBEC26C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:50:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 74F3360649
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:50:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIQMAxnYwdX2 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 20:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6467B6063E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6467B6063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:50:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E783CC0D63A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:50:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D2AAF602EC;
 Fri, 25 Dec 2026 20:50:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A267911550051; Fri, 25 Dec 2026 21:50:36 +0100 (CET)
Date: Fri, 25 Dec 2026 21:50:35 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay7W-nIJOHUWI7Ct@windsurf>
References: <20260412190039.117660-1-chakrabortyshubham66@gmail.com>
 <20261223063548.990019-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223063548.990019-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/binwalk: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:05:47PM +0530, Shubham Chakraborty wrote:
> diff --git a/package/binwalk/Config.in.host b/package/binwalk/Config.in.host
> new file mode 100644
> index 0000000000..dd17211ca9
> --- /dev/null
> +++ b/package/binwalk/Config.in.host
> @@ -0,0 +1,12 @@
> +config BR2_PACKAGE_HOST_BINWALK
> +	bool "host binwalk"
> +	depends on BR2_PACKAGE_HOST_RUSTC_ARCH_SUPPORTS
> +	depends on BR2_HOSTARCH = "aarch64" || BR2_HOSTARCH = "powerpc64" || \
> +		BR2_HOSTARCH = "powerpc64le" || BR2_HOSTARCH = "riscv64" || \
> +		BR2_HOSTARCH = "s390x" || BR2_HOSTARCH = "x86_64"

I improved this a bit with a BR2_PACKAGE_HOST_BINWALK_ARCH_SUPPORTS
option, and applied. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
