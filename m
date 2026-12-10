Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ABA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mhLT+15l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Tzfe+jd3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE87380D6A;
	Thu, 10 Dec 2026 18:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yf5psU4Fq-n1; Thu, 10 Dec 2026 18:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D65C180D0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796925761;
	b=bWhfnod6rks2hxaS6ZmzWuak5fdlFvfVqTIWDNqa46NLiGS8xkcKlE68AocPGV2eBdXZ
	 MMvGfuAl/jnekAZS4mXU1IqnGh8xboRvkGqgUjGUMUPv2ecDmXUSM979f5i8ynlnXczVa
	 T+0o/yJjFcY+T+6y/BNRVZrbhA0jT3z1vXMBriKM9xzHNWOdBMx1RmppFWEawwciWNB9/
	 HQVl2wtb9b2Ib9RtqOi2Cx0insQYZfret3IjV9UR4ND+m359knamSrrmKsvVRH3/mmic6
	 ABxqj1kLCrzAU1g2Liul7EmmbKifWN10JCPRCQ6mnz/XE9edXLvFe5ZvMhs/uSi6kwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+cdgV/rHVLV/JxX6qXSKJ/wfUGFFaASyZIjcorA2hRI=;
	b=n0mfV2pB51NsThlL4bSA0Cr5Y6i9LizlO/6kv1hE/j1ZrgFIOiBf0zJifvP4DTedw/aF
	 i31I+KqHMMrCXfKw5hOCcSzK0mCtiP/CPzSQhzJVW9uj5w41sjjIPb3AE7B9uJ39v+pu5
	 x400BoTpg7uikHMXV03eKq2vw6z04uwLD1OeSz9ZlPtgHQjOpyyY7jzsvNxcUOjsnMPKY
	 5rAXscxBZEWzTooUw+zyqGdiACz9So9Das7E2n9nkjv2qX2lTMdOLxDjDbMIvSRNhv9UW
	 4vdwMRE9vrNc46lxLyv5XO0415dd51IVJApq+/Ec3adoF+JywT21Ujhpumruloh0OIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Tzfe+jd3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796925760;
	bh=+cdgV/rHVLV/JxX6qXSKJ/wfUGFFaASyZIjcorA2hRI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mhLT+15lZvkg3dZVstnraTsvNgzFrlMiqJ46flxlKfubR95u8me9m0hWlpf4eE5rE
	 jKeOgscQDzKhfqj1+6BCjTo0BqCrZ2nWDfTrgMS4PsPLLvzbt8ZnSHp79Bq7mmO+JV
	 euughVikk2Iqy8VTNdhkujPYGaUrLZUaizko4nbu6H7wM1Xsa/Qz+So9AXNlQusxqj
	 9g8CQxO+OuYcSC7pDnW3fPQxTn9I8WSMCvz1lvTPmS2D3+6OPfDfKIjON7cyckfizT
	 CUkmsb/QbdDN8L78jwnnkRC7h/gXiJhQEc6iy70yE+H7b8A/sJPjrVVfJ57KLNA+uG
	 VrtbB0lTyNu5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D65C180D0F;
	Thu, 10 Dec 2026 18:02:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6049F426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:02:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4649280D0F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xFiWzW7pqtVM for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7561680CEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Tzfe+jd3
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7561680CEC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:02:35 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id biTQxCOiaFYYXbiTQx5TLR; Thu, 10 Dec 2026 19:02:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796925752; bh=VYcZmF8U1HcAXgiXyKpqvCEFyfRGCuzsvPal0C4kVB0=;
 h=From:To:Subject:Date:MIME-Version;
 b=Tzfe+jd3jPADl/a2gz6KTrTzhPDKxuOSD29jHe/kmlsG+2cQ/TrovgXVgOXMpUghi
 pYR8WwCaIwoQn3tOKXTQXxb4CNthZNnCXY86vY2ZIkz9RRqUo7uODJnusMMWVZBb1e
 4camiezLX8mkSJVuAvYXmwR8BHI6DMn4cKI1mZ+w7xpawGytrtyuMqGjnh5UGCO5VC
 eJBrhUfBblI5zfAjSBr5DQ3qRJp2IaN2rfFOTeiVCdv28PmRXqQEzcBCi9FgVUSWTw
 DB09NwKtp3kUEa19U2HSV2beSwtFoPym70RyH5cxC9ELCJsL5O3xIHj6mmFd4IF6cc
 IPhhB0BBIW4MQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Konstantin Menyaev <konstantin.menyaev@gmail.com>
Cc: buildroot@buildroot.org,
	Brandon Maier <brandon.maier@collins.com>
Date: Thu, 10 Dec 2026 19:02:32 +0100
Message-ID: <20261210180232.1846429-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250714092826.314533-1-konstantin.menyaev@gmail.com>
References: <20250714092826.314533-1-konstantin.menyaev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAWyK59IhsLa2+0EP5dd/zZFOuBPkW3K8MsjQa0CiQmz0Yc0/XIM/UXtCZaV6cOrYfj0UacJynMWwbRmsrtziUjI7bp2grWdyirtSUJLEiX9l/SbaPeQ
 DhHo/If+qDN977h9Wz/RenlJdnMtjnh/WbOlg64tv5Wy42sFP6SIgVKavdZ4lbyObpYnSFRFYq7DlHH65oaOSkHyZC2GTX3EvJo5idVuhWB9wdnqlGxs5BnC
 niyBpK5HHoTCsjjRTAvTGcWnede4MjqZ54kguXXoPBB56kg/xKZGPc1/yVyHZZvgtKY18N3SfQjF7fwMQdpB7A==
Subject: Re: [Buildroot] [PATCH 1/1] package/mtd: build package with fPIC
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Konstantin,

This patch was sent twice: on 2025-06-04 with your salutedevices.com
SoB, and again on 2025-07-14 with your gmail SoB. Both are still
pending on patchwork. Please mark the older one as superseded, and
next time use a "RESEND" or v2 prefix.

On 14/07/25, konstantin.menyaev@gmail.com wrote:
> mtd-utils provides static libmtd && libubi libraries,
> which can be used as shared library dependency,

Which package links libmtd.a/libubi.a into a shared object? In-tree,
the only user is swupdate, which links them into its executable, so
please mention the package (or say it is an external one).

I've build-tested it on current master in the Buildroot CI docker
image, ARM Cortex-A9 Thumb-2 glibc (Bootlin), by linking libmtd.a and
libubi.a (--whole-archive) into a small shared library:

- with the default BR2_PIC_PIE=y (forced by the default
  BR2_RELRO_FULL), master already links fine: the toolchain wrapper
  adds -fPIE, which is enough
- with BR2_RELRO_NONE and BR2_PIC_PIE disabled, master fails exactly
  as in your commit log:

    libmtd.a(libmtd.o): relocation R_ARM_THM_MOVW_ABS_NC against `a
    local symbol' can not be used when making a shared object;
    recompile with -fPIC

  and with your patch it links

So the commit log should say this only happens with BR2_PIC_PIE
disabled.

> +MTD_CFLAGS = $(TARGET_CFLAGS) -fPIC

This builds all of mtd-utils with -fPIC, while only the two static
libraries need it. That is acceptable, but please say so in the commit
log.

The patch no longer applies to current master (MTD_DEPENDENCIES =
host-pkgconf was added next to MTD_INSTALL_STAGING), so please rebase.
With that and the commit log updated:

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
