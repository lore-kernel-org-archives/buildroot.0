Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3914A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YYhcZIN9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UjsOuipR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B2BA60B71;
	Wed, 23 Dec 2026 21:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pZu7BaMbcsKD; Wed, 23 Dec 2026 21:26:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF47B60B4B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061188;
	b=iC40H9ys7h0N9Li8n0MpNEIMHPFV0xRDUtCptv6GIYUvK9fkYH0hDmcufgIntGH95y5z
	 9L00WhfA2FeeZ38t2SZ6i+dn9lkUtFv7zURilWHylgQS2rHBUY7ayGcg/974NxTnBaIoz
	 iOICLXWjG4VDsIKY0DKV9sl9t5/i4BOrwMWcVkdCfWUtF3nWZDY2VY5+IqKM1Am9ktYaM
	 ho30Y/ju8f1DihHbrwGPQTHEQXM/Srq4ZdVY2AgdZZw3ZjXca0bkHbRe9wWVL9X7YJU5H
	 JwjEzSslKEUBj0T782l/7LAgBM155eXBK8lWkfbk+JiMmBdzucPddfaE46Y5mldYNBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061188;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=riSxtIxrm7MpawdFGKkSRcgevNxoK0hv1p9PKHgQZXI=;
	b=OaxQ6qET9di5sALcXX4TEFkZfyuPDCB56UIICsLE9vBQ6TyrBdAp4ogwJ+EiYMgNTnHA
	 XwUwIS7XK2LaCrl3pfAMcQQGq01JuyVq5OB1VTd233leWxwcnB6l6YpWJvZTLLsZx5Sb+
	 ic9fCuYvWcodk1QnP7fS8gcSCQX748GNTP68TpGtktG5uaAZqrHMbGrZYWEiqZitMXJIE
	 VR8QwETWzoHpsbbj0YQCNhzRIC509IrIIPg18yEGcVu58NSTg5NZS1nfmhO4hQvIws86f
	 HtWQ30lApvuS2teohX6Pb0JQrJUsSIkc/+D/rkVFi88YssRy04Moi6cv4dAd/fDcsHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061188;
	bh=riSxtIxrm7MpawdFGKkSRcgevNxoK0hv1p9PKHgQZXI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YYhcZIN95xhNW8g4uIwtHOJt++X8kMzbu6G5JKT0TNlyFJdD4QN9nUFXQA1wypnQz
	 KfeVlAOIQivDgXBRsgErv953D/KnI6KtlEu3JsbUBDg4eKnKSJ3hP5TQ02mE+xVbji
	 pd8BXlXSsYjMsFpkj37bEAzgiAoDit4Uf9Ewz1PsdPArYCFe9pefSNwzIpuxZ9aK1b
	 EHToViIvbZ7Yc6t7RXsk9CfBf7NpP8tte7X/i/bbggI5xRPVURCxPHgsVNkEX1ulhu
	 9578qX3HjTLazmmpZJV7RE/VceUYYuEPH/VvNR0/efPY+hwN7j8bpWPeHK7rW2Ije1
	 +EL4ysiN5Q/jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF47B60B4B;
	Wed, 23 Dec 2026 21:26:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 067DA44E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5AEA80F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J-yFCJGhnpBL for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 12C0C8101C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UjsOuipR
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 12C0C8101C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqoxSAbTFSE1gTqpxPhpD; Wed, 23 Dec 2026 22:26:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061183; bh=9DLgFTgo37rCE21IznK8TP46eVzK+yreJ/Ay7QNi7OQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UjsOuipRJhEbRu0NZq7vyb/9U5CDw+n/0+VV8w+iRUtyLg6DaNr7bDdl9yq2g5H0V
 hq2QHsExX/FX2U719jkTvk5a4v/aN17qO/YGT3rLZ/jPQ9HNmkd8Gn9NIiS4D17pDu
 LI8Bn1kM2yqWZy4yHlmefBje1z03axsB59OvS8jX2MkzuFm0tBT8CMjHBWlYsN9Ozc
 jGATjZzBgGWuG9qqBjZzBGFp6+dxwl8KtBQ2dbqUQF6Y7IYodSUh0CouLoSeUpbFe5
 1PWNWUBSbDt3wZd8wGFLifa05ytG2aqde7ZVD2k44Gf01Y4uVxHzyyLGW9fJzD0hO9
 yqi85ObbRqHkg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Titouan Christophe <titouan.christophe@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261011080245.1094313-1-titouan.christophe@mind.be>
References: <20261011080245.1094313-1-titouan.christophe@mind.be>
Message-ID: <179806118372.1039469.17124477368897441591@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKSfWab0Q7ECNUxA7DxtBRWsq1zcrzsTs+LqnQH1W4r2BJdGzM168QrZSCHtG9lP0yWa5M0MOFE88tsqcqv11J1lwX7gSLsto6Zjxwyctjbg30kJItCp
 iXTYkAq/FKqG6CnHMm8XLU0iVcCCGc3xonpcVF8NSt3MN2pl/ZY2vQeWXD5+4SERVOs8Sh5CH8FI7wHdgCCQauOhXb6zagN1pde2MWnCmLsEv9PMdaBoE2Hz
 BT5G1LAAdt9ZCU9Rja+XVAGLBcWaw+h1ksMn9UIeMR4=
Subject: Re: [Buildroot] [PATCH] package/linux-headers: sort options in
 descending order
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Titouan,

> +config BR2_KERNEL_HEADERS_7_2
> +	bool "Linux 7.2.x kernel headers"
> +	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_2

This no longer applies to master. The current choices are 7.4, 7.3,
6.18, 6.12, 6.6 and 6.1 in the proposed order. Could you rebase the sort
on that list? I tried the reorder locally and olddefconfig kept 7.4 as
the default with BR2_KERNEL_HEADERS_LATEST=y.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
