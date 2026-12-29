Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA8D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TyT/19Fa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCBCA60681;
	Tue, 29 Dec 2026 21:23:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DC-2Zuv2DA_j; Tue, 29 Dec 2026 21:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB96460687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579414;
	b=i2SeTc9XTWbcoOjDlehBhwhNlie0jEWkCMYlsjGYRyGlpkYkWEHtV+xQkINze5Vuhuat
	 JN63qUUP2yIfVSeYkxOFdUnXmFbuRx3uBpHi5AAnqxduORLHxMrFnDxNwer8rhh3OM1S6
	 eK45NBBqcmkhdXVA7xVcKJXqG46C5V1qx9PMNWGcXZip556m3EvkwE0BQM9l62T0srI/f
	 4yYvLEc5s0FjUsIHWMwdWCe+k747kX8jjkv4vPHyCI/8dc1YMXVS/xN56F6vooH8kDQeG
	 KmvY7wB4fqUjPIFvaKRWHt8bpybjoLfytWoDxnjUtg035Eaac9jJ4bNqxxhI8eVo+IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8aJFJH/2UCrdPOkmPGkcXeIWR/PXI2qAObioX05WK3k=;
	b=e04dvEjRWeq4XAWfZyUBxG8k/snbSD2D7PwOQSxr9kDh/3Bfwf9VoDfftnEmZb8l4ebv
	 to8VX68c8PQE4h/ZkwxshBxaA9Z0JMcMyZh3BsZ3AbEKBDjJTo5FIMooLb6HHI9MM+fOo
	 KZjcqjUVxAktX1v6bRh8DdH9tyO6qrI5b9jTXqZm/aawDe4PhdB4hcIDmkx2dsdfuVL+7
	 4+jry32aJ2XjILxZ/Nme2sGPNGk/H5T7GbSKyGFFuYUvcmhLVS7D6RHx5cZXX+btE1DLV
	 ju7BKK1eyr4kHbbYPvk+e/oVHIYsHLL5BzgF0Kuhj4HcCS72VBzbpDfFmQG6Rw2ng6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798579414;
	bh=8aJFJH/2UCrdPOkmPGkcXeIWR/PXI2qAObioX05WK3k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TyT/19FaWnMBHwH5mwMS29qRuuC6S2tYsk+VT7QTEEEJfkxLZRigh+1roffBTLrAe
	 LP+UlBVfJxnC0vfwHvB+I5DQNjpoDMXcPpN3YKk4Ny05xKmZNMFw66KWtUl4yOGzjR
	 QizzVg4ciEbnF1L+4tESNFgLRf+i9lvUfEHrTqtXuysyLdRfX1x4+0vchrAFfZ/3rw
	 lGm1stMWTFp1XmQdLy1/m08CjG4Ja46/yGxdWmrNn5lH9o7OkRIK03Gdy/i+t08cc9
	 RxA6Pv/wyNP4umNp8ssKJajHQVdXVJ0thBmVh4QE8rZO0RwYvOfgnMl0uGFjWtO1QW
	 bZFg9Uwg/5Vdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB96460687;
	Tue, 29 Dec 2026 21:23:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D70543
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8F737808C6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q038JHHQqNjE for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9FA7780795
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FA7780795
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:23:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 75C3D4E41B32
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:23:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2CC37604CB;
 Tue, 29 Dec 2026 21:23:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 11C1611550051; Tue, 29 Dec 2026 22:23:23 +0100 (CET)
Date: Tue, 29 Dec 2026 22:23:23 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, Thomas Devoogdt <thomas.devoogdt@barco.com>
Message-ID: <azQkNVAU_7obi-vn@windsurf>
References: <20251223221440.61806-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251223221440.61806-1-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/gnu-efi: add host selection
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

On Tue, Dec 23, 2025 at 11:14:39PM +0100, Thomas Devoogdt wrote:
> From: Thomas Devoogdt <thomas.devoogdt@barco.com>
> 
> Will be needed by host-efitools, which needs gnu-efi version
> 3.0q or later.
> 
> Inspired by https://lists.buildroot.org/pipermail/buildroot/2018-July/213212.html.
> 
> Signed-off-by: Thomas Devoogdt <thomas.devoogdt@barco.com>

Patch itself looks mostly good, but please send the next iteration in
a series together with efitools and sbsigntools, so that it is clear
that they are part of the same "thing".

> +HOST_GNU_EFI_CONFIGURE_OPTS = \
> +	$(HOST_CONFIGURE_OPTS) \
> +	LDFLAGS="-rpath=$(HOST_DIR)/lib"

This LDFLAGS override is strange, we already have:

  HOST_LDFLAGS  += -L$(HOST_DIR)/lib -Wl,-rpath,$(HOST_DIR)/lib

So perhaps the problem is that the build system here uses ld as the
linker instead of invoking gcc at the link stage?

> +HOST_GNU_EFI_MAKE_OPTS = \
> +	PREFIX=/usr

The prefix should be $(HOST_DIR), and INSTALLROOT should be empty.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
