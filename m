Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0648D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d4MBT7PP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nn7HXDl+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACBBB80DA8;
	Sat, 26 Dec 2026 14:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d6uCejSHKHwn; Sat, 26 Dec 2026 14:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED4EF80DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293860;
	b=ZE+bIuL71kH9O9C5zpjVwYFa2Cxpx/xVS3j2RjjVJYM/j6L5jQB8G5BUtzOK1eqNZLgt
	 3Jv6eOBp3nfTSLRpqYGPE0GkuWqthJbTwahr/5iXpcekzeMuOkqdIdFUVAVczHIclvY61
	 vZa9ufuLYVcZseyl4iMGPY+l/irlhgk4+6ripqiytNq/qtdPGJX2N41iyKvGnsz7M6e0t
	 9mB2u5JqsidVeVo9CXNQM65ga0maZ9oCV78qzf+KG7xyoQrF8O7HO6FB6rWOhiVR/7vMN
	 L7+lkTufzKjN2FupHFJAcsuR9KGeuYHbqf8StSUFjJ+/pQeHKBycubE0v6H2L6WiZsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ayU63toBKQWM6R1/uTL6iPjq7OyDZUnvJycEZIUsf+A=;
	b=EC88pZ0Tsd22diWz24cqPyUoaNn/SXA9KwHzaYxq2WXUGOTFrfHetqFLFDNj/EVop9fU
	 qDv9lSLBPvbhLgfVE97nyu9alb3Z3bWreyi7dKlUTvYcHPUkn0sAznu0TA58GVfMDtqOG
	 4QpcBRatPK2gfGwU4OHhwjnlwrk7PAm5GMZV2MrNIEmJOkE2+uM/sYh3OUZLhzu/hxHBO
	 eHZaNrVcFTbdZBW9UnVvFoFTpTBa+D2DjwuQidXaGjfcM/UayGMjB/JefLxrb4s+Xcdj5
	 3RhRXyJ+bhmEc9AA/K98umeUdtTTmxapwzODZ8Tnr0qzly2EFCjkHf9RKJssTrPOPYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nn7HXDl+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293860;
	bh=ayU63toBKQWM6R1/uTL6iPjq7OyDZUnvJycEZIUsf+A=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d4MBT7PPUnbp1KgWl87vW2Wtvb/kh5F06nk69dfpo3CRrYPeObFi8MWmIctujy8wg
	 VcGW5RlqGKNYGvn9W5NefpGfKaBDtEW8pUWxS0K9j7nhHhOIXsDZw4ON5f17nJRGwn
	 0+CtQeG1ePqllvKVAZhizltT0UD3yzw6Br6NOWE8DDcJ0ePbACfUqaS2M+kPIx1TpO
	 t5TkS+xfVhC/vDMsup9wKgOLw5TxT5SrOBAd4PWelNI902UjHuY3LswMo7YIGi0Flq
	 TPZxN+BBvMr1JwYWX5+bV3x89FzhjgsbmOOGlZiE2oQvveh6z2Gs7Jk1rOP0ejaUjS
	 S6/2abhEZrZbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED4EF80DCA;
	Sat, 26 Dec 2026 14:04:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 631AAD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 54F6C80C4D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PToKfwYjAM_h for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B33A80BDD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=nn7HXDl+
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7B33A80BDD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNSxFUJXbYILhSNVxh29q; Sat, 26 Dec 2026 15:04:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293849; bh=R87zn3CbtL0k7aPTN4OeAwqnv9NKKBqcQiv0JKrDAxM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=nn7HXDl+wspYwhOKokWghwyOTxyhDptlhSbZ84egl4llCoRk1V4TdfP+JleU58aOT
 b/SKedcSneIV5D+nA8PvGcRnIpdg+MqwjA1c757r2fvoJFvF1VJtKzItqwD3X0+PEj
 HPxe5fDxQ9xdG9lU4imvCdb6FtuRdrlvDEulg/WHCvgGt5tR5HGwEXVReI5PZ7bGJe
 YHSfdNYmvnapMXXEB22IhlEpp3hRgLnwsa1TWigA+JxYQCk98ymoSVAIpbgW5jXRxg
 YPkPUYzoUvVmzgXY79SOMUnZb4cGLLXokGZHL8L/flToF+p1V3GQ+TlGpdDzTJYypU
 mD3upZVGQqV+g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106152052.3856860-2-yegorslists@googlemail.com>
References: <20261106152052.3856860-1-yegorslists@googlemail.com>
 <20261106152052.3856860-2-yegorslists@googlemail.com>
Message-ID: <179829384946.2885404.14974292834721276421@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP2Rx5QS7u8fk/8jS7PDWYbXRGYn3kQ0bp2ANyUrnxT8B+blm++3/g4ZTiLYBkfj0NIKe+PU7TDvS3v/q74qsMMDOUZh1vKZgUt+7IhS9kgs7/YXHsT+
 Fn9UNINKJHG/zdu8uVaarPtIX72JQS5vAhlERVlhyaXwJn5GPZkCSpcJ1u8s4+tlNZfcvFUbHtzkSwwUe58auzfSyWeAcPdg4IZNn3RKbtx3fJn8vnwuwIMZ
 X9mgwXQOpnLv/GCrsJwZcBwF4JeG4Av7rVS9bikZnSI=
Subject: Re: [Buildroot] [PATCH 2/2] package/xz: work around GCC bug 127142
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +XZ_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -O0"

On HPPA with 1/2 applied, I get -O2 -g0 -D_FORTIFY_SOURCE=1 -O0
in XZ_CONF_ENV with GCC 16.2. GCC 15.3 keeps the original flags.

This also turns off optimization for liblzma, although the ICE
is in the xz command's coder.c. Does -O1 still trigger the ICE with
the same non-PIE configuration? If it works, it would also keep
glibc's fortified checks active. I only checked the expanded flags.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
