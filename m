Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7306B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OUZyL5+S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49F854052E;
	Thu, 24 Dec 2026 17:03:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aa68FFXqxD3R; Thu, 24 Dec 2026 17:03:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A3984055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798131818;
	b=fZzAnZcuEk+J6RX9wmFOaxTTLhTqCOqSsj9lZ9j7QX2lXb4SEKDWKpPaGrVKfPhgF4Nw
	 MqgiZ7+YfO5KxtbBtdAiEJXaZVyeC79ne+lZHzZzchzxrWTJU4RJGEDWvNrvapeGSO941
	 QKY3tFTla9dmR8g9kT1BLvYk+s/drX/ZNL0mvDazJFhvEWXp+A3K5exNKJaUg+MKu3Tg7
	 E8z6fRqLeqNIQ2S8kQAN/2PksEahbhi5mfPQVHyFbOgTCdWSGMmcwgv1TzI3uEedkFQto
	 Y9AnTdQudAUfi/WCuPmvS9upuG81CSPMKkx5qFUreoe4BiJUZ4aMGoGoyajCBYbkFLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798131818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IGBaUpQfJZQoEEPhVj5p3Adae5OXKngxGAG1Hva8tHE=;
	b=M98N/pfgu6GnWv2N2mXPWglmx0Vz1eQLN7uCSJoQWWuRwMGCMdewsxnYIHwa2M/WJU3n
	 Bhr0/sk/ywhTJLBbXl3K7h7PIZS4jjv3JWNF4cFb/Y2ywONbuzgWoyfeVrpO/iC/NNpRi
	 Ze6YrAkE5k7NkjHmTpfNNyIEJSMf9vcxjgHgC6s/jpTPI/aJzoefjE5FdL/PpJf//mYLd
	 VBGh0y5qK7Q7UArUmDNqZMM1nBlblTaVi7VrmfR03JbR6/XtppMbVrae2S+4TBrLzaB6I
	 7ho0VRr9QuYuwN10akZbh/3JYxxMo77ezREfHsdAcvsIPQB00e3nFA1OdUUeOEoCq7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798131818;
	bh=IGBaUpQfJZQoEEPhVj5p3Adae5OXKngxGAG1Hva8tHE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OUZyL5+SSKI7xpVWnBF/USEfyUhnUCyZQs5rwT/41K/ge8t1VET61kgwmXlZYsy9X
	 zx1XMP89iq8CYcXN72Oq9VHByA0zVMAbRkxN/AxLuCs+R6QKsXnKxQve0VwXMDcZ8t
	 zG/q9K4nARUE7cCg6XAZ1EJcuyki/FyCbP3w5xBZTseZHu9WfvbaxB/3XGnFmOLRdJ
	 Jr813SDb8BKljAnV+Er04PfW9JcozLobbXVEdVXa5CreYVMQpJz/gNIPkQeoGgyuEf
	 KfRTtiVE/v4kaMygRTTgixeopRkIAJDz8BqCqKPqRUHyz1+RTxz+Mn2x1MhWhMYu/V
	 4xpAPTCmWbscg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A3984055C;
	Thu, 24 Dec 2026 17:03:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 81BF175
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:03:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 73C844019E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:03:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WizLYdi_QgKG for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 949794019B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 949794019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:03:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D88E34E41A93
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:03:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A594A608A0;
 Thu, 24 Dec 2026 17:03:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7AD6711550119; Thu, 24 Dec 2026 18:03:27 +0100 (CET)
Date: Thu, 24 Dec 2026 18:03:25 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay1QF5YDNPxx0yKk@windsurf>
References: <20260530170343.19119-2-chakrabortyshubham66@gmail.com>
 <20261223100035.2310429-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223100035.2310429-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/libzlib: fix build failure with
 musl on s390x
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 03:30:29PM +0530, Shubham Chakraborty wrote:

> +Upstream: https://github.com/madler/zlib/pull/1253

Upstream is not really happy with your patch, so I provided additional
feedback.

> +Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> +---
> + contrib/crc32vx/crc32_vx.c | 4 ++++
> + 1 file changed, 4 insertions(+)
> +
> +diff --git a/contrib/crc32vx/crc32_vx.c b/contrib/crc32vx/crc32_vx.c
> +index e718e34..d749c79 100644
> +--- a/contrib/crc32vx/crc32_vx.c
> ++++ b/contrib/crc32vx/crc32_vx.c
> +@@ -20,6 +20,10 @@
> + #include <vecintrin.h>
> + #include <sys/auxv.h>
> + 
> ++#if !defined(HWCAP_S390_VX) && defined(HWCAP_S390_VXRS)
> ++#  define HWCAP_S390_VX HWCAP_S390_VXRS
> ++#endif

According to my analysis, the existence of HWCAP_S390_VX is wrong, and
it should have never existed in glibc (see my comments in the above
zlib pull request). So I would suggest instead to change the zlib code
to use only HWCAP_S390_VXRS.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
